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
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp14 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp17 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp18 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp20 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp23 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp27 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp28 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp30 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp33 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp36 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp38 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp39 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp42 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp45 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp48 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp50 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp55 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp56 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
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
  propLogic33 _ _ Shared01.fact804 («conditional_rule.open-extension-t-d» (X := (ℚ)))
private theorem fact1 : TopologyByExample.TDSpace (sp34) :=
  propLogic72 _ _ _ Shared02.fact451 fact0 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact2 : ¬(T1Space (sp34)) :=
  propLogic48 _ _ _ Shared03.fact518 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact508 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact4 : ¬(T2Space (sp34)) :=
  propLogic48 _ _ _ Shared03.fact520 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact5 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact496 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact6 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact507 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact514 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact8 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic34 _ _ Shared01.fact777 («conditional_rule.open-extension-alexandrov» (X := (ℚ)))
private theorem fact9 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic42 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact498 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic34 _ _ Shared01.fact779 («conditional_rule.open-extension-b-space» (X := (ℚ)))
private theorem fact12 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic42 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact13 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic34 _ _ Shared01.fact778 («conditional_rule.open-extension-c-space» (X := (ℚ)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic42 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic34 _ _ Shared01.fact798 («conditional_rule.open-extension-core-compact» (X := (ℚ)))
private theorem fact16 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic42 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact17 : CompactSpace (sp63) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (ℚ)))
private theorem fact18 : CompactSpace (sp34) :=
  propLogic72 _ _ _ Shared03.fact483 fact17 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact19 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic34 _ _ Shared02.fact569 («conditional_rule.open-extension-locally-compact» (X := (ℚ)))
private theorem fact20 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic42 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact21 : ¬(PrespectralSpace (sp63)) :=
  propLogic34 _ _ Shared01.fact790 («conditional_rule.open-extension-compact-open-basis» (X := (ℚ)))
private theorem fact22 : ¬(PrespectralSpace (sp34)) :=
  propLogic42 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact23 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic33 _ _ Shared01.fact788 («conditional_rule.open-extension-coherent» (X := (ℚ)))
private theorem fact24 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic72 _ _ _ Shared01.fact131 fact23 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic34 _ _ Shared01.fact803 («conditional_rule.open-extension-noetherian» (X := (ℚ)))
private theorem fact26 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic42 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact27 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic48 _ _ _ Shared03.fact528 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact28 : ¬(Finite (sp34)) :=
  propLogic48 _ _ _ Shared03.fact499 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact29 : ¬(Countable (sp34)) :=
  propLogic48 _ _ _ Shared03.fact494 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact30 : FirstCountableTopology (sp63) :=
  propLogic33 _ _ Shared01.fact802 («conditional_rule.open-extension-first-countable» (X := (ℚ)))
private theorem fact31 : FirstCountableTopology (sp34) :=
  propLogic72 _ _ _ Shared03.fact501 fact30 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact32 : ¬(SecondCountableTopology (sp34)) :=
  propLogic48 _ _ _ Shared03.fact512 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact33 : ¬(BaireSpace (sp63)) :=
  propLogic34 _ _ Shared02.fact570 («conditional_rule.open-extension-baire» (X := (ℚ)))
private theorem fact34 : ¬(BaireSpace (sp34)) :=
  propLogic42 _ _ _ fact33 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact35 : T0Space (sp63) :=
  propLogic33 _ _ Shared02.fact598 («conditional_rule.open-extension-t0» (X := (ℚ)))
private theorem fact36 : T0Space (sp34) :=
  propLogic72 _ _ _ Shared03.fact506 fact35 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (sp63)))
private theorem fact37 : TopologyByExample.TDSpace (sp65) :=
  propLogic84 _ _ _ Shared01.fact804 Shared03.fact126 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact38 : T1Space (sp65) :=
  propLogic84 _ _ _ Shared02.fact584 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact39 : T2Space (sp65) :=
  propLogic84 _ _ _ Shared02.fact567 Shared03.fact106 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact40 : TopologyByExample.KCSpace (sp65) :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (sp65)))
private theorem fact41 : TopologyByExample.DSpace (sp65) :=
  propLogic84 _ _ _ Shared01.fact800 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact42 : TopologyByExample.SoberSpace (sp65) :=
  propLogic84 _ _ _ Shared01.fact797 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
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
  propLogic83 _ _ _ Shared01.fact777 («conditional_rule.product-alexandrov» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact47 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  have _h98 : Nonempty ℚ := condition44
  have _h99 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic126 _ _ _ _ _ Shared01.fact805 («conditional_rule.product-scott-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp65)) :=
  have _h102 : Nonempty ℚ := condition44
  have _h103 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic83 _ _ _ Shared01.fact779 («conditional_rule.product-b-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact49 : ¬(TopologyByExample.CSpace (sp65)) :=
  have _h106 : Nonempty ℚ := condition44
  have _h107 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic83 _ _ _ Shared01.fact778 («conditional_rule.product-c-space» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  have _h110 : Nonempty ℚ := condition44
  have _h111 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic83 _ _ _ Shared01.fact798 («conditional_rule.product-core-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact51 : ¬(CompactSpace (sp65)) :=
  have _h114 : Nonempty ℚ := condition44
  have _h115 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic127 _ _ _ Shared03.fact110 («conditional_rule.product-compact» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact52 : ¬(LocallyCompactSpace (sp65)) :=
  have _h118 : Nonempty ℚ := condition44
  have _h119 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic128 _ _ _ Shared02.fact569 («conditional_rule.product-locally-compact-factors» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact53 : ¬(PrespectralSpace (sp65)) :=
  have _h122 : Nonempty ℚ := condition44
  have _h123 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic83 _ _ _ Shared01.fact790 («conditional_rule.product-compact-open-basis» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact54 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp65)))
private theorem fact55 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  have _h128 : Nonempty ℚ := condition44
  have _h129 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic127 _ _ _ Shared03.fact120 («conditional_rule.product-noetherian» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact56 : ZeroDimensionalSpace (sp65) :=
  propLogic84 _ _ _ Shared01.fact809 Shared03.fact99 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact57 : ¬(Finite (sp65)) :=
  have _h134 : Nonempty ℚ := condition44
  have _h135 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic127 _ _ _ Shared03.fact109 («conditional_rule.product-finite» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact58 : ¬(Countable (sp65)) :=
  have _h138 : Nonempty ℚ := condition44
  have _h139 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic127 _ _ _ Shared03.fact116 («conditional_rule.product-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact59 : FirstCountableTopology (sp65) :=
  propLogic84 _ _ _ Shared01.fact802 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact60 : ¬(SecondCountableTopology (sp65)) :=
  have _h144 : Nonempty ℚ := condition44
  propLogic93 _ _ Shared03.fact123 («conditional_rule.product-second-countable-second-factor» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact61 : ¬(BaireSpace (sp65)) :=
  have _h147 : Nonempty ℚ := condition44
  have _h148 : Nonempty (WithDiscreteTopology ℝ) := condition45
  propLogic129 _ _ _ _ _ _ _ Shared02.fact570 («conditional_rule.product-baire-transfers» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact62 : T0Space (sp65) :=
  propLogic84 _ _ _ Shared02.fact598 Shared03.fact125 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℚ)) (Y := (WithDiscreteTopology ℝ)))
private theorem fact63 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact667 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(T1Space (sp36)) :=
  propLogic74 _ _ _ Shared01.fact670 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact657 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(T2Space (sp36)) :=
  propLogic74 _ _ _ Shared01.fact671 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact652 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact672 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact665 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic74 _ _ _ Shared01.fact636 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact660 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact637 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact73 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact640 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact74 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact75 : ¬(CompactSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact643 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact76 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact77 : ¬(PrespectralSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact645 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact641 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact79 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact659 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact80 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact673 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact81 : ¬(Finite (sp36)) :=
  propLogic74 _ _ _ Shared01.fact653 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact82 : ¬(Countable (sp36)) :=
  propLogic74 _ _ _ Shared01.fact650 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact83 : FirstCountableTopology (sp36) :=
  propLogic73 _ _ _ Shared01.fact802 Shared01.fact656 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact84 : SecondCountableTopology (sp36) :=
  propLogic73 _ _ _ Shared01.fact806 Shared01.fact661 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact85 : ¬(BaireSpace (sp36)) :=
  propLogic74 _ _ _ Shared01.fact639 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact86 : T0Space (sp36) :=
  propLogic73 _ _ _ Shared02.fact598 Shared01.fact668 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact87 : TopologyByExample.TDSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact804 Shared00.fact370 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact88 : ¬(T1Space (sp27)) :=
  propLogic64 _ _ _ Shared00.fact375 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact89 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact354 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact90 : ¬(T2Space (sp27)) :=
  propLogic64 _ _ _ Shared00.fact376 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact91 : TopologyByExample.DSpace (sp27) :=
  propLogic76 _ _ _ Shared01.fact800 Shared00.fact343 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact92 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact378 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact93 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact366 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact94 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic64 _ _ _ Shared00.fact320 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact95 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact360 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact96 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact324 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact97 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact333 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact98 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact99 : ¬(CompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact100 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact101 : ¬(PrespectralSpace (sp27)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact336 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact357 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact104 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact379 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact105 : ¬(Finite (sp27)) :=
  propLogic64 _ _ _ Shared00.fact346 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact106 : ¬(Countable (sp27)) :=
  propLogic64 _ _ _ Shared00.fact339 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact107 : FirstCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared01.fact802 Shared00.fact352 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact108 : SecondCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared01.fact806 Shared00.fact362 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact109 : ¬(BaireSpace (sp27)) :=
  propLogic64 _ _ _ Shared00.fact331 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact110 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared02.fact598 Shared00.fact374 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact111 : TopologyByExample.TDSpace (sp48) :=
  propLogic73 _ _ _ Shared01.fact804 Shared03.fact609 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact112 : T1Space (sp48) :=
  propLogic73 _ _ _ Shared02.fact584 Shared03.fact612 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact113 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact114 : ¬(T2Space (sp48)) :=
  propLogic74 _ _ _ Shared03.fact614 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact115 : TopologyByExample.DSpace (sp48) :=
  propLogic73 _ _ _ Shared01.fact800 Shared03.fact593 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic74 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact605 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact570 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact576 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(CompactSpace (sp48)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(PrespectralSpace (sp48)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact578 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact603 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact616 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : ¬(Finite (sp48)) :=
  propLogic74 _ _ _ Shared03.fact595 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : ¬(Countable (sp48)) :=
  propLogic74 _ _ _ Shared03.fact591 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : FirstCountableTopology (sp48) :=
  propLogic73 _ _ _ Shared01.fact802 Shared03.fact598 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : SecondCountableTopology (sp48) :=
  propLogic73 _ _ _ Shared01.fact806 Shared03.fact606 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(BaireSpace (sp48)) :=
  propLogic74 _ _ _ Shared03.fact575 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : T0Space (sp48) :=
  propLogic73 _ _ _ Shared02.fact598 Shared03.fact611 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic39 _ _ fact63 («conditional_rule.open-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty (sp36) := by
  have h300 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h300
  have h299 : Nonempty (sp36) := inferInstance
  exact h299
private theorem fact137 : ¬(T1Space (sp19)) :=
  have _h301 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp36)))
private theorem fact138 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h304 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp36)))
private theorem fact139 : ¬(T2Space (sp19)) :=
  have _h307 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp36)))
private theorem fact140 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic39 _ _ fact67 («conditional_rule.open-extension-d-space» (X := (sp36)))
private theorem fact141 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic39 _ _ fact68 («conditional_rule.open-extension-well-filtered» (X := (sp36)))
private theorem fact142 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic39 _ _ fact69 («conditional_rule.open-extension-sober» (X := (sp36)))
private theorem fact143 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic39 _ _ fact70 («conditional_rule.open-extension-alexandrov» (X := (sp36)))
private theorem fact144 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic39 _ _ fact71 («conditional_rule.open-extension-scott» (X := (sp36)))
private theorem fact145 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic39 _ _ fact72 («conditional_rule.open-extension-b-space» (X := (sp36)))
private theorem fact146 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic39 _ _ fact73 («conditional_rule.open-extension-c-space» (X := (sp36)))
private theorem fact147 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic39 _ _ fact74 («conditional_rule.open-extension-core-compact» (X := (sp36)))
private theorem fact148 : CompactSpace (sp19) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp36)))
private theorem fact149 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic39 _ _ fact76 («conditional_rule.open-extension-locally-compact» (X := (sp36)))
private theorem fact150 : ¬(PrespectralSpace (sp19)) :=
  propLogic39 _ _ fact77 («conditional_rule.open-extension-compact-open-basis» (X := (sp36)))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic39 _ _ fact78 («conditional_rule.open-extension-coherent» (X := (sp36)))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic39 _ _ fact79 («conditional_rule.open-extension-noetherian» (X := (sp36)))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h336 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact154 : ¬(Finite (sp19)) :=
  propLogic39 _ _ fact81 («conditional_rule.open-extension-finite» (X := (sp36)))
private theorem fact155 : ¬(Countable (sp19)) :=
  propLogic39 _ _ fact82 («conditional_rule.open-extension-countable» (X := (sp36)))
private theorem fact156 : FirstCountableTopology (sp19) :=
  propLogic40 _ _ fact83 («conditional_rule.open-extension-first-countable» (X := (sp36)))
private theorem fact157 : SecondCountableTopology (sp19) :=
  propLogic40 _ _ fact84 («conditional_rule.open-extension-second-countable» (X := (sp36)))
private theorem fact158 : ¬(BaireSpace (sp19)) :=
  propLogic39 _ _ fact85 («conditional_rule.open-extension-baire» (X := (sp36)))
private theorem fact159 : T0Space (sp19) :=
  propLogic40 _ _ fact86 («conditional_rule.open-extension-t0» (X := (sp36)))
private theorem fact160 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1049 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact161 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic42 _ _ _ fact160 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact162 : ¬(T1Space (sp1)) :=
  propLogic48 _ _ _ Shared02.fact856 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact163 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact837 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact164 : ¬(T2Space (sp1)) :=
  propLogic48 _ _ _ Shared02.fact861 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact165 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact827 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact166 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact862 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact167 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact848 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact168 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1015 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact169 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic42 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact170 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact1041 Shared01.fact1042 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact171 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic72 _ _ _ Shared02.fact844 fact170 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic75 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic42 _ _ _ fact172 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic75 _ _ _ Shared03.fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact175 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic42 _ _ _ fact174 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact176 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact550 Shared01.fact1027 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact177 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared02.fact826 fact176 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact178 : ¬(CompactSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact819 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact179 : LocallyCompactSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact540 Shared01.fact1036 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact180 : LocallyCompactSpace (sp1) :=
  propLogic72 _ _ _ Shared02.fact838 fact179 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact181 : PrespectralSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact539 Shared01.fact1025 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact182 : PrespectralSpace (sp1) :=
  propLogic72 _ _ _ Shared02.fact823 fact181 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact183 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1019 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact184 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic42 _ _ _ fact183 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact185 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact840 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact863 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact187 : ¬(Finite (sp1)) :=
  propLogic48 _ _ _ Shared02.fact829 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact188 : ¬(Countable (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1029 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact189 : ¬(Countable (sp1)) :=
  propLogic42 _ _ _ fact188 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact190 : FirstCountableTopology (sp18) :=
  propLogic73 _ _ _ Shared03.fact554 Shared01.fact1033 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact191 : FirstCountableTopology (sp1) :=
  propLogic72 _ _ _ Shared02.fact831 fact190 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact192 : SecondCountableTopology (sp18) :=
  propLogic73 _ _ _ Shared03.fact553 Shared01.fact1046 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact193 : SecondCountableTopology (sp1) :=
  propLogic72 _ _ _ Shared02.fact847 fact192 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact194 : ¬(BaireSpace (sp1)) :=
  propLogic48 _ _ _ Shared02.fact815 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact195 : T0Space (sp18) :=
  propLogic73 _ _ _ Shared03.fact530 Shared01.fact1051 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact196 : T0Space (sp1) :=
  propLogic72 _ _ _ Shared02.fact851 fact195 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp18)))
private theorem fact197 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic64 _ _ _ fact160 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact198 : ¬(T1Space (sp7)) :=
  propLogic61 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact199 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic61 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact200 : ¬(T2Space (sp7)) :=
  propLogic61 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact201 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact202 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact203 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact204 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic64 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact205 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact977 fact170 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact206 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic64 _ _ _ fact172 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact207 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic64 _ _ _ fact174 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact208 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact631 fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact209 : CompactSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact547 Shared01.fact1023 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact210 : CompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact625 fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact211 : LocallyCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact630 fact179 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact212 : PrespectralSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact627 fact181 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic64 _ _ _ fact183 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic74 _ _ _ Shared01.fact1038 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact215 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic64 _ _ _ fact214 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact216 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic61 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact217 : ¬(Finite (sp7)) :=
  propLogic61 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact218 : ¬(Countable (sp7)) :=
  propLogic64 _ _ _ fact188 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact219 : FirstCountableTopology (sp7) :=
  propLogic76 _ _ _ Shared03.fact637 fact190 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact220 : SecondCountableTopology (sp7) :=
  propLogic76 _ _ _ Shared03.fact641 fact192 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact221 : ¬(BaireSpace (sp7)) :=
  propLogic61 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact222 : T0Space (sp7) :=
  propLogic76 _ _ _ Shared03.fact644 fact195 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp18)))
private theorem fact223 : ¬(T1Space (sp23)) :=
  propLogic61 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact224 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic61 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact225 : ¬(T2Space (sp23)) :=
  propLogic61 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact226 : CompactSpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact625 Shared01.fact1023 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic64 _ _ _ Shared01.fact1038 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic61 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact229 : ¬(Finite (sp23)) :=
  propLogic61 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp45)))
private theorem fact230 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact753 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact231 : ¬(T1Space (sp58)) :=
  propLogic64 _ _ _ Shared02.fact754 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact232 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact233 : ¬(T2Space (sp58)) :=
  propLogic64 _ _ _ Shared02.fact755 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact234 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact745 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact748 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact236 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact752 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact237 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic61 _ _ _ Shared01.fact777 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact238 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact239 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact240 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact241 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact242 : ¬(CompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact243 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact244 : ¬(PrespectralSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact245 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact788 Shared02.fact741 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact246 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic61 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact247 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic64 _ _ _ Shared02.fact756 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact248 : ¬(Finite (sp58)) :=
  propLogic61 _ _ _ Shared01.fact801 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact249 : ¬(Countable (sp58)) :=
  propLogic64 _ _ _ Shared02.fact735 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact250 : FirstCountableTopology (sp58) :=
  propLogic76 _ _ _ Shared01.fact802 Shared02.fact747 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : SecondCountableTopology (sp58) :=
  propLogic76 _ _ _ Shared01.fact806 Shared02.fact734 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(BaireSpace (sp58)) :=
  propLogic61 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : T0Space (sp58) :=
  propLogic76 _ _ _ Shared02.fact598 Shared02.fact733 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(TopologyByExample.TDSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact255 : ¬(T1Space (sp56)) :=
  propLogic64 _ _ _ Shared03.fact452 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact256 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact257 : ¬(T2Space (sp56)) :=
  propLogic64 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact258 : TopologyByExample.DSpace (sp56) :=
  propLogic76 _ _ _ Shared01.fact800 Shared03.fact441 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact259 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic76 _ _ _ Shared01.fact808 Shared03.fact443 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact260 : TopologyByExample.SoberSpace (sp56) :=
  propLogic76 _ _ _ Shared01.fact797 Shared03.fact442 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact261 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic64 _ _ _ Shared03.fact437 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact262 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact265 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact266 : ¬(CompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact267 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact268 : ¬(PrespectralSpace (sp56)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact269 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic76 _ _ _ Shared01.fact788 Shared03.fact445 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact455 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic64 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact272 : ¬(Finite (sp56)) :=
  propLogic64 _ _ _ Shared03.fact449 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact273 : ¬(Countable (sp56)) :=
  propLogic64 _ _ _ Shared03.fact436 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact274 : FirstCountableTopology (sp56) :=
  propLogic76 _ _ _ Shared01.fact802 Shared03.fact450 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact275 : SecondCountableTopology (sp56) :=
  propLogic76 _ _ _ Shared01.fact806 Shared03.fact435 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact276 : ¬(BaireSpace (sp56)) :=
  propLogic61 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact277 : T0Space (sp56) :=
  propLogic76 _ _ _ Shared02.fact598 Shared03.fact434 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact278 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic39 _ _ fact230 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition279 : Nonempty (sp58) := by
  have h590 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h590
  have h589 : Nonempty (sp58) := inferInstance
  exact h589
private theorem fact280 : ¬(T1Space (sp46)) :=
  have _h591 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact281 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h594 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact282 : ¬(T2Space (sp46)) :=
  have _h597 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact283 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic39 _ _ fact234 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact284 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic39 _ _ fact235 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact285 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic39 _ _ fact236 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact286 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic39 _ _ fact237 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic39 _ _ fact238 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact288 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic39 _ _ fact239 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact289 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic39 _ _ fact240 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact290 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic39 _ _ fact241 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact291 : CompactSpace (sp46) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact292 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic39 _ _ fact243 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact293 : ¬(PrespectralSpace (sp46)) :=
  propLogic39 _ _ fact244 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact294 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic40 _ _ fact245 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact295 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic39 _ _ fact246 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact296 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h626 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact297 : ¬(Finite (sp46)) :=
  propLogic39 _ _ fact248 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact298 : ¬(Countable (sp46)) :=
  propLogic39 _ _ fact249 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact299 : FirstCountableTopology (sp46) :=
  propLogic40 _ _ fact250 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact300 : SecondCountableTopology (sp46) :=
  propLogic40 _ _ fact251 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact301 : ¬(BaireSpace (sp46)) :=
  propLogic39 _ _ fact252 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact302 : T0Space (sp46) :=
  propLogic40 _ _ fact253 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact303 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic39 _ _ fact254 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition304 : Nonempty (sp56) := by
  have h644 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h644
  have h643 : Nonempty (sp56) := inferInstance
  exact h643
private theorem fact305 : ¬(T1Space (sp41)) :=
  have _h645 : Nonempty (sp56) := condition304
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact306 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h648 : Nonempty (sp56) := condition304
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact307 : ¬(T2Space (sp41)) :=
  have _h651 : Nonempty (sp56) := condition304
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact308 : TopologyByExample.DSpace (sp41) :=
  propLogic40 _ _ fact258 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact309 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic40 _ _ fact259 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact310 : TopologyByExample.SoberSpace (sp41) :=
  propLogic40 _ _ fact260 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact311 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic39 _ _ fact261 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact312 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic39 _ _ fact262 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic39 _ _ fact263 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic39 _ _ fact264 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact315 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic39 _ _ fact265 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact316 : CompactSpace (sp41) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact317 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic39 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact318 : ¬(PrespectralSpace (sp41)) :=
  propLogic39 _ _ fact268 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact319 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic40 _ _ fact269 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact320 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic39 _ _ fact270 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h680 : Nonempty (sp56) := condition304
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact322 : ¬(Finite (sp41)) :=
  propLogic39 _ _ fact272 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact323 : ¬(Countable (sp41)) :=
  propLogic39 _ _ fact273 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact324 : FirstCountableTopology (sp41) :=
  propLogic40 _ _ fact274 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact325 : SecondCountableTopology (sp41) :=
  propLogic40 _ _ fact275 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact326 : ¬(BaireSpace (sp41)) :=
  propLogic39 _ _ fact276 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact327 : T0Space (sp41) :=
  propLogic40 _ _ fact277 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact328 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic48 _ _ _ Shared01.fact933 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact329 : ¬(T1Space (sp5)) :=
  propLogic48 _ _ _ Shared01.fact935 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact330 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic48 _ _ _ Shared01.fact925 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact331 : ¬(T2Space (sp5)) :=
  propLogic48 _ _ _ Shared01.fact936 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact332 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1068 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact333 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1081 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact334 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1078 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact335 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic48 _ _ _ Shared01.fact902 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact336 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact930 Shared01.fact1072 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1058 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1060 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact339 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact920 Shared01.fact1067 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact340 : ¬(CompactSpace (sp5)) :=
  propLogic48 _ _ _ Shared01.fact916 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact341 : LocallyCompactSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact926 Shared01.fact1070 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact342 : PrespectralSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact918 Shared01.fact1066 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact343 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic72 _ _ _ Shared01.fact915 Shared01.fact1063 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact344 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic48 _ _ _ Shared01.fact927 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic48 _ _ _ Shared01.fact937 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact346 : ¬(Finite (sp5)) :=
  propLogic48 _ _ _ Shared01.fact922 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact347 : ¬(Countable (sp5)) :=
  propLogic48 _ _ _ Shared01.fact921 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact348 : FirstCountableTopology (sp5) :=
  propLogic72 _ _ _ Shared01.fact924 Shared01.fact1069 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact349 : SecondCountableTopology (sp5) :=
  propLogic72 _ _ _ Shared01.fact931 Shared01.fact1075 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact350 : ¬(BaireSpace (sp5)) :=
  propLogic42 _ _ _ Shared01.fact1059 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact351 : T0Space (sp5) :=
  propLogic72 _ _ _ Shared01.fact934 Shared01.fact1080 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact352 : ¬(T1Space (sp31)) :=
  propLogic75 _ _ _ Shared03.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact354 : ¬(T2Space (sp31)) :=
  propLogic75 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact355 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact356 : ¬(BaireSpace (sp31)) :=
  propLogic74 _ _ _ Shared03.fact620 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact357 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic75 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact358 : ¬(T1Space (sp17)) :=
  propLogic75 _ _ _ Shared03.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact359 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic75 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact360 : ¬(T2Space (sp17)) :=
  propLogic75 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact361 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1068 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact362 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1081 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1078 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact364 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic75 _ _ _ Shared03.fact437 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact365 : TopologyByExample.ScottTopologySpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact456 Shared01.fact1072 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact366 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1058 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact367 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1060 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact368 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact448 Shared01.fact1067 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact369 : CompactSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact446 Shared01.fact1065 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact370 : LocallyCompactSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact440 Shared01.fact1070 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact371 : PrespectralSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact447 Shared01.fact1066 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact372 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic73 _ _ _ Shared03.fact445 Shared01.fact1063 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact373 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic75 _ _ _ Shared03.fact455 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact374 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic75 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact375 : ¬(Finite (sp17)) :=
  propLogic75 _ _ _ Shared03.fact449 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact376 : ¬(Countable (sp17)) :=
  propLogic75 _ _ _ Shared03.fact436 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact377 : FirstCountableTopology (sp17) :=
  propLogic73 _ _ _ Shared03.fact450 Shared01.fact1069 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact378 : SecondCountableTopology (sp17) :=
  propLogic73 _ _ _ Shared03.fact435 Shared01.fact1075 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact379 : ¬(BaireSpace (sp17)) :=
  propLogic74 _ _ _ Shared01.fact1059 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact380 : T0Space (sp17) :=
  propLogic73 _ _ _ Shared03.fact434 Shared01.fact1080 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact381 : T1Space (ℕ → ℚ) :=
  propLogic33 _ _ Shared02.fact584 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact382 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact383 : T2Space (ℕ → ℚ) :=
  propLogic33 _ _ Shared02.fact567 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact384 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact385 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact386 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic2 _ _ fact384 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact387 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact388 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact389 : ¬(Subsingleton ℚ) :=
  have _h819 : Nonempty ℚ := condition44
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact390 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic6 _ _ _ Shared02.fact564 fact389 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact391 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic11 _ _ _ Shared02.fact567 fact390 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact392 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic37 _ _ _ fact391 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact393 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact392 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic11 _ _ _ fact382 fact393 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact395 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared01.fact789 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact396 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact395 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact397 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact398 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact399 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact387 fact396 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact400 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic34 _ _ Shared01.fact789 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact401 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact402 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact403 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact404 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic33 _ _ Shared01.fact809 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact405 : ¬(Finite (ℕ → ℚ)) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact406 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic99 _ _ Shared01.fact789 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact407 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact406 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact408 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic33 _ _ Shared01.fact802 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact409 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic33 _ _ Shared01.fact806 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact410 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic43 _ _ _ _ Shared02.fact564 Shared02.fact584 fact388 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact411 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic36 _ _ fact410 («conditional_rule.countable-power-second-category» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition412 : Nonempty (ℕ → ℚ) := by
  have h862 : Nonempty (ℕ → ℚ) := inferInstance
  exact h862
private theorem fact413 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h863 : Nonempty (ℕ → ℚ) := condition412
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact414 : T0Space (ℕ → ℚ) :=
  propLogic33 _ _ Shared02.fact598 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact415 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact941 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact416 : ¬(T1Space (sp20)) :=
  propLogic74 _ _ _ Shared02.fact946 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact417 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact929 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact418 : ¬(T2Space (sp20)) :=
  propLogic74 _ _ _ Shared02.fact947 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact419 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact925 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact948 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact421 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact939 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact422 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic75 _ _ _ Shared01.fact777 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact423 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact426 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact427 : ¬(CompactSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact428 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact429 : ¬(PrespectralSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact430 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact911 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic75 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic74 _ _ _ Shared02.fact949 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact433 : ¬(Finite (sp20)) :=
  propLogic75 _ _ _ Shared01.fact801 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact434 : Countable (sp20) :=
  propLogic73 _ _ _ Shared02.fact564 Shared02.fact924 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact435 : FirstCountableTopology (sp20) :=
  propLogic73 _ _ _ Shared01.fact802 Shared02.fact928 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact436 : SecondCountableTopology (sp20) :=
  propLogic73 _ _ _ Shared01.fact806 Shared02.fact938 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact437 : ¬(BaireSpace (sp20)) :=
  propLogic75 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact438 : T0Space (sp20) :=
  propLogic73 _ _ _ Shared02.fact598 Shared02.fact945 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact439 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(T1Space (sp28)) :=
  propLogic64 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : ¬(T2Space (sp28)) :=
  propLogic64 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : TopologyByExample.DSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact717 Shared01.fact800 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact444 : TopologyByExample.DSpace (sp28) :=
  propLogic76 _ _ _ fact443 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic64 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition451 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h941 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h941
private theorem fact452 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h942 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h943 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact798 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact453 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic61 _ _ _ fact452 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(CompactSpace (sp59)) :=
  have _h948 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h949 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact789 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact455 : ¬(CompactSpace (sp28)) :=
  propLogic61 _ _ _ fact454 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : ¬(LocallyCompactSpace (sp59)) :=
  have _h954 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h955 : Nonempty ℚ := condition44
  propLogic55 _ _ _ Shared02.fact569 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact457 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic61 _ _ _ fact456 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(PrespectralSpace (sp59)) :=
  have _h960 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h961 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact790 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact459 : ¬(PrespectralSpace (sp28)) :=
  propLogic61 _ _ _ fact458 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h966 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h967 : Nonempty ℚ := condition44
  propLogic68 _ _ _ _ _ Shared03.fact705 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact461 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic61 _ _ _ fact460 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h972 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h973 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared03.fact803 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic61 _ _ _ fact462 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(Finite (sp28)) :=
  propLogic64 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : Countable (sp59) :=
  propLogic46 _ _ _ Shared03.fact738 Shared02.fact564 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact467 : Countable (sp28) :=
  propLogic76 _ _ _ fact466 Shared01.fact496 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : FirstCountableTopology (sp59) :=
  propLogic46 _ _ _ Shared03.fact767 Shared01.fact802 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact469 : FirstCountableTopology (sp28) :=
  propLogic76 _ _ _ fact468 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact470 : SecondCountableTopology (sp59) :=
  propLogic46 _ _ _ Shared03.fact806 Shared01.fact806 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact471 : SecondCountableTopology (sp28) :=
  propLogic76 _ _ _ fact470 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(BaireSpace (sp28)) :=
  propLogic64 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : T0Space (sp59) :=
  propLogic46 _ _ _ Shared03.fact732 Shared02.fact598 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact474 : T0Space (sp28) :=
  propLogic76 _ _ _ fact473 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : TopologyByExample.TDSpace (sp42) :=
  propLogic73 _ _ _ Shared01.fact804 Shared02.fact486 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact476 : ¬(T1Space (sp42)) :=
  propLogic74 _ _ _ Shared02.fact488 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact477 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact480 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact478 : ¬(T2Space (sp42)) :=
  propLogic74 _ _ _ Shared02.fact490 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact479 : TopologyByExample.DSpace (sp42) :=
  propLogic73 _ _ _ Shared01.fact800 Shared02.fact476 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact491 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact485 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact482 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic74 _ _ _ Shared02.fact466 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact483 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact467 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact485 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact469 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact487 : ¬(CompactSpace (sp42)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact488 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact489 : ¬(PrespectralSpace (sp42)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact470 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact482 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact494 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(Finite (sp42)) :=
  propLogic74 _ _ _ Shared02.fact477 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : Countable (sp42) :=
  propLogic73 _ _ _ Shared02.fact564 Shared02.fact475 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : FirstCountableTopology (sp42) :=
  propLogic73 _ _ _ Shared01.fact802 Shared02.fact478 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : SecondCountableTopology (sp42) :=
  propLogic73 _ _ _ Shared01.fact806 Shared02.fact484 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : ¬(BaireSpace (sp42)) :=
  propLogic74 _ _ _ Shared02.fact468 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : T0Space (sp42) :=
  propLogic73 _ _ _ Shared02.fact598 Shared02.fact487 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic74 _ _ _ Shared03.fact809 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : ¬(T1Space (sp40)) :=
  propLogic74 _ _ _ Shared03.fact812 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact501 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic74 _ _ _ Shared03.fact801 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(T2Space (sp40)) :=
  propLogic74 _ _ _ Shared03.fact814 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : TopologyByExample.DSpace (sp40) :=
  propLogic73 _ _ _ Shared01.fact800 Shared03.fact796 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact504 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic73 _ _ _ Shared01.fact808 Shared03.fact815 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : TopologyByExample.SoberSpace (sp40) :=
  propLogic73 _ _ _ Shared01.fact797 Shared03.fact808 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact506 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic74 _ _ _ Shared03.fact786 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact508 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact510 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : ¬(CompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact512 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact513 : ¬(PrespectralSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact514 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic74 _ _ _ Shared03.fact790 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic74 _ _ _ Shared03.fact804 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic74 _ _ _ Shared03.fact818 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(Finite (sp40)) :=
  propLogic74 _ _ _ Shared03.fact798 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : Countable (sp40) :=
  propLogic73 _ _ _ Shared02.fact564 Shared03.fact795 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : FirstCountableTopology (sp40) :=
  propLogic73 _ _ _ Shared01.fact802 Shared03.fact799 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : SecondCountableTopology (sp40) :=
  propLogic73 _ _ _ Shared01.fact806 Shared03.fact807 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(BaireSpace (sp40)) :=
  propLogic75 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : T0Space (sp40) :=
  propLogic73 _ _ _ Shared02.fact598 Shared03.fact810 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : TopologyByExample.TDSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact733 Shared01.fact804 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact524 : ¬(T1Space (sp59)) :=
  have _h1097 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1098 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared03.fact742 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact525 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h1101 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1102 : Nonempty ℚ := condition44
  propLogic56 _ _ _ Shared03.fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact526 : ¬(T2Space (sp59)) :=
  have _h1105 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1106 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared03.fact779 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact527 : TopologyByExample.SoberSpace (sp59) :=
  propLogic46 _ _ _ Shared03.fact775 Shared01.fact797 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact528 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic2 _ _ fact527 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact529 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h1113 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1114 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact777 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact530 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h1117 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1118 : Nonempty ℚ := condition44
  propLogic47 _ _ _ _ _ Shared01.fact805 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact531 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h1121 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1122 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact779 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact532 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h1125 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1126 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact778 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h1129 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1130 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared03.fact784 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact534 : ¬(Finite (sp59)) :=
  have _h1133 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1134 : Nonempty ℚ := condition44
  propLogic48 _ _ _ Shared01.fact376 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact535 : ¬(BaireSpace (sp59)) :=
  have _h1137 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h1138 : Nonempty ℚ := condition44
  propLogic69 _ _ _ _ _ _ _ Shared02.fact570 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact536 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic39 _ _ fact415 («conditional_rule.open-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition537 : Nonempty (sp20) := by
  have h1144 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1144
  have h1143 : Nonempty (sp20) := inferInstance
  exact h1143
private theorem fact538 : ¬(T1Space (sp9)) :=
  have _h1145 : Nonempty (sp20) := condition537
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp20)))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1148 : Nonempty (sp20) := condition537
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp20)))
private theorem fact540 : ¬(T2Space (sp9)) :=
  have _h1151 : Nonempty (sp20) := condition537
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp20)))
private theorem fact541 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic39 _ _ fact419 («conditional_rule.open-extension-d-space» (X := (sp20)))
private theorem fact542 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic39 _ _ fact420 («conditional_rule.open-extension-well-filtered» (X := (sp20)))
private theorem fact543 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic39 _ _ fact421 («conditional_rule.open-extension-sober» (X := (sp20)))
private theorem fact544 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic39 _ _ fact422 («conditional_rule.open-extension-alexandrov» (X := (sp20)))
private theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic39 _ _ fact423 («conditional_rule.open-extension-scott» (X := (sp20)))
private theorem fact546 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic39 _ _ fact424 («conditional_rule.open-extension-b-space» (X := (sp20)))
private theorem fact547 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic39 _ _ fact425 («conditional_rule.open-extension-c-space» (X := (sp20)))
private theorem fact548 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic39 _ _ fact426 («conditional_rule.open-extension-core-compact» (X := (sp20)))
private theorem fact549 : CompactSpace (sp9) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp20)))
private theorem fact550 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic39 _ _ fact428 («conditional_rule.open-extension-locally-compact» (X := (sp20)))
private theorem fact551 : ¬(PrespectralSpace (sp9)) :=
  propLogic39 _ _ fact429 («conditional_rule.open-extension-compact-open-basis» (X := (sp20)))
private theorem fact552 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic39 _ _ fact430 («conditional_rule.open-extension-coherent» (X := (sp20)))
private theorem fact553 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic39 _ _ fact431 («conditional_rule.open-extension-noetherian» (X := (sp20)))
private theorem fact554 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1180 : Nonempty (sp20) := condition537
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact555 : ¬(Finite (sp9)) :=
  propLogic39 _ _ fact433 («conditional_rule.open-extension-finite» (X := (sp20)))
private theorem fact556 : Countable (sp9) :=
  propLogic40 _ _ fact434 («conditional_rule.open-extension-countable» (X := (sp20)))
private theorem fact557 : FirstCountableTopology (sp9) :=
  propLogic40 _ _ fact435 («conditional_rule.open-extension-first-countable» (X := (sp20)))
private theorem fact558 : SecondCountableTopology (sp9) :=
  propLogic40 _ _ fact436 («conditional_rule.open-extension-second-countable» (X := (sp20)))
private theorem fact559 : ¬(BaireSpace (sp9)) :=
  propLogic39 _ _ fact437 («conditional_rule.open-extension-baire» (X := (sp20)))
private theorem fact560 : T0Space (sp9) :=
  propLogic40 _ _ fact438 («conditional_rule.open-extension-t0» (X := (sp20)))
private theorem fact561 : TopologyByExample.TDSpace (sp47) :=
  propLogic40 _ _ fact523 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact562 : TopologyByExample.TDSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact645 fact561 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact563 : ¬(T1Space (sp24)) :=
  propLogic48 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact565 : ¬(T2Space (sp24)) :=
  propLogic48 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact566 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic48 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact567 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic48 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic48 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact569 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic39 _ _ fact529 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact570 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic42 _ _ _ fact569 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact571 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic39 _ _ fact530 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic42 _ _ _ fact571 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic39 _ _ fact531 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact574 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic42 _ _ _ fact573 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact575 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic39 _ _ fact532 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact576 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic42 _ _ _ fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact577 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic39 _ _ fact452 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic42 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact579 : CompactSpace (sp47) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact580 : CompactSpace (sp24) :=
  propLogic72 _ _ _ Shared03.fact625 fact579 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact581 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic39 _ _ fact456 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact582 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic42 _ _ _ fact581 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact583 : ¬(PrespectralSpace (sp47)) :=
  propLogic39 _ _ fact458 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact584 : ¬(PrespectralSpace (sp24)) :=
  propLogic42 _ _ _ fact583 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact585 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic39 _ _ fact460 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact586 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic42 _ _ _ fact585 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact587 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic39 _ _ fact462 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact588 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic42 _ _ _ fact587 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic48 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact590 : ¬(Finite (sp24)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact591 : Countable (sp47) :=
  propLogic40 _ _ fact466 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact592 : Countable (sp24) :=
  propLogic72 _ _ _ Shared03.fact633 fact591 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact593 : FirstCountableTopology (sp47) :=
  propLogic40 _ _ fact468 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact594 : FirstCountableTopology (sp24) :=
  propLogic72 _ _ _ Shared03.fact637 fact593 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact595 : SecondCountableTopology (sp47) :=
  propLogic40 _ _ fact470 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact596 : SecondCountableTopology (sp24) :=
  propLogic72 _ _ _ Shared03.fact641 fact595 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact597 : ¬(BaireSpace (sp24)) :=
  propLogic48 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact598 : T0Space (sp47) :=
  propLogic40 _ _ fact473 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact599 : T0Space (sp24) :=
  propLogic72 _ _ _ Shared03.fact644 fact598 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp47)))
private theorem fact600 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic39 _ _ fact439 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition601 : Nonempty (sp59) := by
  have h1277 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  let : Nonempty TopologyByExample.PosetTwoZeros := h1277
  have h1278 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1278
  have h1276 : Nonempty (sp59) := inferInstance
  exact h1276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition602 : Nonempty (sp28) := by
  have h1279 : Nonempty (sp59) := condition601
  let : Nonempty (sp59) := h1279
  have h1275 : Nonempty (sp28) := inferInstance
  exact h1275
private theorem fact603 : ¬(T1Space (sp11)) :=
  have _h1280 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact604 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h1283 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact605 : ¬(T2Space (sp11)) :=
  have _h1286 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact606 : TopologyByExample.DSpace (sp11) :=
  propLogic40 _ _ fact444 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic39 _ _ fact445 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact608 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic39 _ _ fact446 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact609 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic39 _ _ fact447 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact610 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic39 _ _ fact448 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact611 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic39 _ _ fact449 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact612 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic39 _ _ fact450 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact613 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic39 _ _ fact453 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact614 : CompactSpace (sp11) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact615 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic39 _ _ fact457 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact616 : ¬(PrespectralSpace (sp11)) :=
  propLogic39 _ _ fact459 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact617 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic39 _ _ fact461 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic39 _ _ fact463 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h1315 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact620 : ¬(Finite (sp11)) :=
  propLogic39 _ _ fact465 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact621 : Countable (sp11) :=
  propLogic40 _ _ fact467 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact622 : FirstCountableTopology (sp11) :=
  propLogic40 _ _ fact469 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact623 : SecondCountableTopology (sp11) :=
  propLogic40 _ _ fact471 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact624 : ¬(BaireSpace (sp11)) :=
  propLogic39 _ _ fact472 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact625 : T0Space (sp11) :=
  propLogic40 _ _ fact474 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact626 : TopologyByExample.TDSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact414 fact561 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact627 : ¬(T1Space (sp47)) :=
  have _h1333 : Nonempty (sp59) := condition601
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact628 : ¬(T1Space (sp32)) :=
  propLogic42 _ _ _ fact627 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic48 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact630 : ¬(T2Space (sp32)) :=
  propLogic48 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact631 : TopologyByExample.DSpace (sp47) :=
  propLogic40 _ _ fact443 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact632 : TopologyByExample.DSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact360 fact631 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact633 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact634 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact635 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic48 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact636 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact639 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic42 _ _ _ fact577 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact640 : CompactSpace (sp32) :=
  propLogic72 _ _ _ Shared03.fact579 fact579 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact641 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic42 _ _ _ fact581 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact642 : ¬(PrespectralSpace (sp32)) :=
  propLogic42 _ _ _ fact583 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact643 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic42 _ _ _ fact585 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact644 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic42 _ _ _ fact587 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact645 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic48 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact646 : ¬(Finite (sp32)) :=
  propLogic48 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact647 : Countable (sp32) :=
  propLogic72 _ _ _ Shared03.fact571 fact591 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact648 : FirstCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact403 fact593 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact649 : SecondCountableTopology (sp32) :=
  propLogic72 _ _ _ Shared03.fact402 fact595 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact650 : ¬(BaireSpace (sp32)) :=
  propLogic48 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact651 : T0Space (sp32) :=
  propLogic72 _ _ _ Shared03.fact426 fact598 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact652 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic39 _ _ fact499 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition653 : Nonempty (sp40) := by
  have h1386 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h1386
  have h1385 : Nonempty (sp40) := inferInstance
  exact h1385
private theorem fact654 : ¬(T1Space (sp21)) :=
  have _h1387 : Nonempty (sp40) := condition653
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact655 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1390 : Nonempty (sp40) := condition653
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact656 : ¬(T2Space (sp21)) :=
  have _h1393 : Nonempty (sp40) := condition653
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact657 : TopologyByExample.DSpace (sp21) :=
  propLogic40 _ _ fact503 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact658 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic40 _ _ fact504 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact659 : TopologyByExample.SoberSpace (sp21) :=
  propLogic40 _ _ fact505 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact660 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic39 _ _ fact506 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact661 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic39 _ _ fact507 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact662 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic39 _ _ fact508 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact663 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic39 _ _ fact509 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact664 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic39 _ _ fact510 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact665 : CompactSpace (sp21) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact666 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic39 _ _ fact512 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact667 : ¬(PrespectralSpace (sp21)) :=
  propLogic39 _ _ fact513 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact668 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic39 _ _ fact514 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact669 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic39 _ _ fact515 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact670 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1422 : Nonempty (sp40) := condition653
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact671 : ¬(Finite (sp21)) :=
  propLogic39 _ _ fact517 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact672 : Countable (sp21) :=
  propLogic40 _ _ fact518 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact673 : FirstCountableTopology (sp21) :=
  propLogic40 _ _ fact519 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact674 : SecondCountableTopology (sp21) :=
  propLogic40 _ _ fact520 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact675 : ¬(BaireSpace (sp21)) :=
  propLogic39 _ _ fact521 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact676 : T0Space (sp21) :=
  propLogic40 _ _ fact522 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1437 : Nonempty (sp59) := condition601
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact678 : ¬(T2Space (sp47)) :=
  have _h1440 : Nonempty (sp59) := condition601
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact679 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic40 _ _ fact528 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact680 : TopologyByExample.SoberSpace (sp47) :=
  propLogic40 _ _ fact527 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact681 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1447 : Nonempty (sp59) := condition601
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact682 : ¬(Finite (sp47)) :=
  propLogic39 _ _ fact534 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact683 : ¬(BaireSpace (sp47)) :=
  propLogic39 _ _ fact535 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact684 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact981 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact685 : ¬(T1Space (sp39)) :=
  propLogic74 _ _ _ Shared03.fact983 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact686 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact974 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact687 : ¬(T2Space (sp39)) :=
  propLogic74 _ _ _ Shared03.fact984 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact688 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact972 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact689 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact985 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact690 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact980 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact691 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic75 _ _ _ Shared01.fact777 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact692 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact693 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact694 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact695 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact696 : ¬(CompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact697 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact698 : ¬(PrespectralSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact699 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic73 _ _ _ Shared01.fact788 Shared03.fact967 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact700 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic75 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact701 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact986 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact702 : ¬(Finite (sp39)) :=
  propLogic75 _ _ _ Shared01.fact801 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact703 : Countable (sp39) :=
  propLogic73 _ _ _ Shared02.fact564 Shared03.fact971 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact704 : FirstCountableTopology (sp39) :=
  propLogic73 _ _ _ Shared01.fact802 Shared03.fact973 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact705 : SecondCountableTopology (sp39) :=
  propLogic73 _ _ _ Shared01.fact806 Shared03.fact979 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact706 : ¬(BaireSpace (sp39)) :=
  propLogic75 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact707 : T0Space (sp39) :=
  propLogic73 _ _ _ Shared02.fact598 Shared03.fact982 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact708 : TopologyByExample.TDSpace (sp60) :=
  propLogic76 _ _ _ Shared01.fact804 Shared03.fact645 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact709 : ¬(T1Space (sp60)) :=
  propLogic64 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact710 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic64 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact711 : ¬(T2Space (sp60)) :=
  propLogic64 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact712 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic64 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact713 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic64 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact714 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic64 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact715 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic61 _ _ _ Shared01.fact777 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact716 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact717 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact718 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact719 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact720 : ¬(CompactSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact721 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact722 : ¬(PrespectralSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact723 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic76 _ _ _ Shared01.fact788 Shared03.fact966 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact724 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic61 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact725 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic64 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : ¬(Finite (sp60)) :=
  propLogic64 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : Countable (sp60) :=
  propLogic76 _ _ _ Shared02.fact564 Shared03.fact633 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact728 : FirstCountableTopology (sp60) :=
  propLogic76 _ _ _ Shared01.fact802 Shared03.fact637 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : SecondCountableTopology (sp60) :=
  propLogic76 _ _ _ Shared01.fact806 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact730 : ¬(BaireSpace (sp60)) :=
  propLogic64 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : T0Space (sp60) :=
  propLogic76 _ _ _ Shared02.fact598 Shared03.fact644 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact732 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact733 : ¬(T1Space (sp50)) :=
  propLogic74 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact734 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact735 : ¬(T2Space (sp50)) :=
  propLogic74 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact736 : TopologyByExample.DSpace (sp50) :=
  propLogic73 _ _ _ Shared01.fact800 Shared01.fact497 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact737 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact738 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact739 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic74 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact740 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact741 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact742 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact743 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic75 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact744 : ¬(CompactSpace (sp50)) :=
  propLogic75 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact745 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic75 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact746 : ¬(PrespectralSpace (sp50)) :=
  propLogic75 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact747 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic73 _ _ _ Shared01.fact788 Shared01.fact492 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact748 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic75 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact749 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact750 : ¬(Finite (sp50)) :=
  propLogic74 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact751 : Countable (sp50) :=
  propLogic73 _ _ _ Shared02.fact564 Shared01.fact496 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact752 : FirstCountableTopology (sp50) :=
  propLogic73 _ _ _ Shared01.fact802 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact753 : SecondCountableTopology (sp50) :=
  propLogic73 _ _ _ Shared01.fact806 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact754 : ¬(BaireSpace (sp50)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact755 : T0Space (sp50) :=
  propLogic73 _ _ _ Shared02.fact598 Shared01.fact506 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact756 : TopologyByExample.TDSpace (sp53) :=
  propLogic76 _ _ _ Shared01.fact804 Shared02.fact284 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact757 : ¬(T1Space (sp53)) :=
  propLogic64 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact758 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact277 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact759 : ¬(T2Space (sp53)) :=
  propLogic64 _ _ _ Shared02.fact288 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact760 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared01.fact800 Shared02.fact269 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact761 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact289 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact762 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact283 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact763 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic64 _ _ _ Shared02.fact245 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact764 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact281 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact765 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact252 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact766 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact259 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact767 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact768 : ¬(CompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact769 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact770 : ¬(PrespectralSpace (sp53)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact771 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic76 _ _ _ Shared01.fact788 Shared02.fact262 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact772 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic61 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact773 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact290 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact774 : ¬(Finite (sp53)) :=
  propLogic64 _ _ _ Shared02.fact273 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact775 : Countable (sp53) :=
  propLogic76 _ _ _ Shared02.fact564 Shared02.fact268 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact776 : FirstCountableTopology (sp53) :=
  propLogic76 _ _ _ Shared01.fact802 Shared02.fact276 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact777 : SecondCountableTopology (sp53) :=
  propLogic76 _ _ _ Shared01.fact806 Shared02.fact282 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact778 : ¬(BaireSpace (sp53)) :=
  propLogic64 _ _ _ Shared02.fact258 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact779 : T0Space (sp53) :=
  propLogic76 _ _ _ Shared02.fact598 Shared02.fact286 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact780 : TopologyByExample.TDSpace (sp64) :=
  propLogic76 _ _ _ Shared01.fact804 Shared03.fact414 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact781 : T1Space (sp64) :=
  propLogic76 _ _ _ Shared02.fact584 Shared03.fact359 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact782 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact783 : ¬(T2Space (sp64)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact784 : TopologyByExample.DSpace (sp64) :=
  propLogic76 _ _ _ Shared01.fact800 Shared03.fact360 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact785 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact786 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact787 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic64 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact788 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact789 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact790 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact791 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact792 : ¬(CompactSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact793 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact794 : ¬(PrespectralSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact795 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic76 _ _ _ Shared01.fact788 Shared03.fact373 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact796 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic61 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact797 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact798 : ¬(Finite (sp64)) :=
  propLogic64 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact799 : Countable (sp64) :=
  propLogic76 _ _ _ Shared02.fact564 Shared03.fact571 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact800 : FirstCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared01.fact802 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact801 : SecondCountableTopology (sp64) :=
  propLogic76 _ _ _ Shared01.fact806 Shared03.fact402 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact802 : ¬(BaireSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact803 : T0Space (sp64) :=
  propLogic76 _ _ _ Shared02.fact598 Shared03.fact426 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact804 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic64 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact805 : ¬(T1Space (sp57)) :=
  propLogic64 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact806 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic64 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact807 : ¬(T2Space (sp57)) :=
  propLogic64 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact808 : TopologyByExample.DSpace (sp57) :=
  propLogic76 _ _ _ Shared01.fact800 Shared03.fact473 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact809 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic76 _ _ _ Shared01.fact808 Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact810 : TopologyByExample.SoberSpace (sp57) :=
  propLogic76 _ _ _ Shared01.fact797 Shared03.fact474 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact811 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic64 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact812 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact805 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact813 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact779 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact814 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact778 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact815 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact798 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact816 : ¬(CompactSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact789 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact817 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic61 _ _ _ Shared02.fact569 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact818 : ¬(PrespectralSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact790 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact819 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic76 _ _ _ Shared01.fact788 Shared03.fact965 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact820 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic61 _ _ _ Shared01.fact803 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact821 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic64 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact822 : ¬(Finite (sp57)) :=
  propLogic64 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact823 : Countable (sp57) :=
  propLogic76 _ _ _ Shared02.fact564 Shared03.fact502 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact824 : FirstCountableTopology (sp57) :=
  propLogic76 _ _ _ Shared01.fact802 Shared03.fact504 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact825 : SecondCountableTopology (sp57) :=
  propLogic76 _ _ _ Shared01.fact806 Shared03.fact503 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact826 : ¬(BaireSpace (sp57)) :=
  propLogic61 _ _ _ Shared02.fact570 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact827 : T0Space (sp57) :=
  propLogic76 _ _ _ Shared02.fact598 Shared03.fact460 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact828 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact829 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact830 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic7 _ _ _ fact828 fact829 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact831 : TopologyByExample.TDSpace (sp61) :=
  propLogic46 _ _ _ fact830 Shared01.fact804 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact832 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact833 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic22 _ _ _ fact832 fact828 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact834 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact835 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact836 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact835 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact837 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic12 _ _ _ fact834 fact836 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact838 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic57 _ _ _ fact833 fact837 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition839 : Nonempty TopologyByExample.Pseudocircle := by
  have h1754 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1754
private theorem fact840 : ¬(T1Space (sp61)) :=
  have _h1755 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1756 : Nonempty ℚ := condition44
  propLogic48 _ _ _ fact838 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact841 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact842 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact841 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact843 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact844 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact843 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact845 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic12 _ _ _ fact834 fact844 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact846 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact842 fact845 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact847 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1769 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1770 : Nonempty ℚ := condition44
  propLogic56 _ _ _ fact846 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact848 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact849 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact850 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic12 _ _ _ fact848 fact849 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact851 : ¬(T2Space (sp61)) :=
  have _h1777 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1778 : Nonempty ℚ := condition44
  propLogic48 _ _ _ fact850 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact852 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic22 _ _ _ fact832 fact828 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact853 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact852 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact854 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic46 _ _ _ fact828 fact853 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact855 : TopologyByExample.DSpace (sp61) :=
  propLogic46 _ _ _ fact854 Shared01.fact800 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact856 : TopologyByExample.WellFilteredSpace (sp61) :=
  have _h1789 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1790 : Nonempty ℚ := condition44
  propLogic130 _ _ _ _ _ fact832 Shared01.fact808 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact857 : TopologyByExample.SoberSpace (sp61) :=
  propLogic46 _ _ _ fact852 Shared01.fact797 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact858 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1795 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1796 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact777 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1799 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1800 : Nonempty ℚ := condition44
  propLogic47 _ _ _ _ _ Shared01.fact805 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1803 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1804 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact779 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1807 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1808 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact778 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact862 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h1811 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1812 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact798 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact863 : ¬(CompactSpace (sp61)) :=
  have _h1815 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1816 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact789 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact864 : ¬(LocallyCompactSpace (sp61)) :=
  have _h1819 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1820 : Nonempty ℚ := condition44
  propLogic55 _ _ _ Shared02.fact569 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact865 : ¬(PrespectralSpace (sp61)) :=
  have _h1823 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1824 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact790 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact866 : TopologyByExample.CoherentSpace (sp61) :=
  have _h1827 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1828 : Nonempty ℚ := condition44
  propLogic131 _ _ _ _ _ fact832 Shared01.fact788 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1831 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1832 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact803 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1835 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1836 : Nonempty ℚ := condition44
  propLogic48 _ _ _ fact845 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact869 : ¬(Finite (sp61)) :=
  have _h1839 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1840 : Nonempty ℚ := condition44
  propLogic42 _ _ _ Shared01.fact801 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact870 : Countable TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact871 : Countable (sp61) :=
  propLogic46 _ _ _ fact870 Shared02.fact564 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact872 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact873 : FirstCountableTopology (sp61) :=
  propLogic46 _ _ _ fact872 Shared01.fact802 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact874 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact875 : SecondCountableTopology (sp61) :=
  propLogic46 _ _ _ fact874 Shared01.fact806 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact876 : ¬(BaireSpace (sp61)) :=
  have _h1855 : Nonempty TopologyByExample.Pseudocircle := condition839
  have _h1856 : Nonempty ℚ := condition44
  propLogic69 _ _ _ _ _ _ _ Shared02.fact570 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact877 : T0Space (sp61) :=
  propLogic46 _ _ _ fact828 Shared02.fact598 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact878 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact879 : ¬(T1Space (sp22)) :=
  propLogic61 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact881 : ¬(T2Space (sp22)) :=
  propLogic61 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact882 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic48 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact883 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic64 _ _ _ fact882 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic48 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact885 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic64 _ _ _ fact884 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact886 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic48 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact887 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic64 _ _ _ fact886 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact888 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic61 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact889 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic34 _ _ Shared01.fact805 («conditional_rule.open-extension-scott» (X := (ℚ)))
private theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic42 _ _ _ fact889 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact891 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic64 _ _ _ fact890 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic42 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic64 _ _ _ fact892 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic42 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact895 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic64 _ _ _ fact894 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact896 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic42 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact897 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic64 _ _ _ fact896 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact898 : CompactSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact625 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact899 : CompactSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact484 fact898 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact900 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic42 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact901 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic64 _ _ _ fact900 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact902 : ¬(PrespectralSpace (sp49)) :=
  propLogic42 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact903 : ¬(PrespectralSpace (sp22)) :=
  propLogic64 _ _ _ fact902 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact904 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact966 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact905 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact965 fact904 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic42 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact907 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic64 _ _ _ fact906 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact908 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact909 : ¬(Finite (sp22)) :=
  propLogic61 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact910 : Countable (sp63) :=
  propLogic33 _ _ Shared02.fact564 («conditional_rule.open-extension-countable» (X := (ℚ)))
private theorem fact911 : Countable (sp49) :=
  propLogic72 _ _ _ Shared03.fact633 fact910 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact912 : Countable (sp22) :=
  propLogic76 _ _ _ Shared03.fact502 fact911 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact913 : FirstCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared03.fact637 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact914 : FirstCountableTopology (sp22) :=
  propLogic76 _ _ _ Shared03.fact504 fact913 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact915 : SecondCountableTopology (sp63) :=
  propLogic33 _ _ Shared01.fact806 («conditional_rule.open-extension-second-countable» (X := (ℚ)))
private theorem fact916 : SecondCountableTopology (sp49) :=
  propLogic72 _ _ _ Shared03.fact641 fact915 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact917 : SecondCountableTopology (sp22) :=
  propLogic76 _ _ _ Shared03.fact503 fact916 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact918 : ¬(BaireSpace (sp49)) :=
  propLogic48 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact919 : ¬(BaireSpace (sp22)) :=
  propLogic64 _ _ _ fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact920 : T0Space (sp49) :=
  propLogic72 _ _ _ Shared03.fact644 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact921 : T0Space (sp22) :=
  propLogic76 _ _ _ Shared03.fact460 fact920 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact922 : TopologyByExample.TDSpace (sp49) :=
  propLogic72 _ _ _ Shared03.fact645 fact0 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact923 : ¬(T1Space (sp49)) :=
  propLogic48 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact924 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic48 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact925 : ¬(T2Space (sp49)) :=
  propLogic48 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic42 _ _ _ fact8 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic48 _ _ _ Shared02.fact153 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact928 : ¬(Finite (sp49)) :=
  propLogic48 _ _ _ Shared02.fact141 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp63)))
private theorem fact929 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact930 : ¬(T1Space (sp30)) :=
  propLogic74 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact931 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact932 : ¬(T2Space (sp30)) :=
  propLogic74 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact933 : TopologyByExample.DSpace (sp63) :=
  propLogic33 _ _ Shared01.fact800 («conditional_rule.open-extension-d-space» (X := (ℚ)))
private theorem fact934 : TopologyByExample.DSpace (sp30) :=
  propLogic73 _ _ _ fact933 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact935 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact936 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact937 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic74 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact938 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact939 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact940 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact941 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic75 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact942 : CompactSpace (sp30) :=
  propLogic73 _ _ _ fact17 Shared01.fact493 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact943 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic75 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact944 : ¬(PrespectralSpace (sp30)) :=
  propLogic75 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact945 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic73 _ _ _ fact23 Shared01.fact492 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact946 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic75 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact947 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact948 : ¬(Finite (sp30)) :=
  propLogic74 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact949 : Countable (sp30) :=
  propLogic73 _ _ _ fact910 Shared01.fact496 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact950 : FirstCountableTopology (sp30) :=
  propLogic73 _ _ _ fact30 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact951 : SecondCountableTopology (sp30) :=
  propLogic73 _ _ _ fact915 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact952 : ¬(BaireSpace (sp30)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact953 : T0Space (sp30) :=
  propLogic73 _ _ _ fact35 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact954 : TopologyByExample.TDSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact414 fact0 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact955 : ¬(T1Space (sp63)) :=
  have _h2016 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
private theorem fact956 : ¬(T1Space (sp54)) :=
  propLogic42 _ _ _ fact955 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact957 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact958 : ¬(T2Space (sp54)) :=
  propLogic48 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact959 : TopologyByExample.DSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact360 fact933 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact961 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact962 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic48 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact966 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic42 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact967 : CompactSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact579 fact17 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact968 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic42 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact969 : ¬(PrespectralSpace (sp54)) :=
  propLogic42 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact970 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic72 _ _ _ Shared03.fact373 fact23 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic42 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic48 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact973 : ¬(Finite (sp54)) :=
  propLogic48 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact974 : Countable (sp54) :=
  propLogic72 _ _ _ Shared03.fact571 fact910 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact975 : FirstCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared03.fact403 fact30 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact976 : SecondCountableTopology (sp54) :=
  propLogic72 _ _ _ Shared03.fact402 fact915 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact977 : ¬(BaireSpace (sp54)) :=
  propLogic48 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact978 : T0Space (sp54) :=
  propLogic72 _ _ _ Shared03.fact426 fact35 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp63)))
private theorem fact979 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic48 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact980 : ¬(T1Space (sp44)) :=
  propLogic48 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic48 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact982 : ¬(T2Space (sp44)) :=
  propLogic48 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact983 : TopologyByExample.DSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact473 fact933 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact984 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic33 _ _ Shared01.fact808 («conditional_rule.open-extension-well-filtered» (X := (ℚ)))
private theorem fact985 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact475 fact984 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact986 : TopologyByExample.SoberSpace (sp63) :=
  propLogic33 _ _ Shared01.fact797 («conditional_rule.open-extension-sober» (X := (ℚ)))
private theorem fact987 : TopologyByExample.SoberSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact474 fact986 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact988 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic48 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact989 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic42 _ _ _ fact889 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact990 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic42 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact991 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic42 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact992 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic42 _ _ _ fact15 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact993 : CompactSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact484 fact17 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact994 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic42 _ _ _ fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact995 : ¬(PrespectralSpace (sp44)) :=
  propLogic42 _ _ _ fact21 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact996 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic72 _ _ _ Shared03.fact965 fact23 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact997 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic42 _ _ _ fact25 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact998 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic48 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact999 : ¬(Finite (sp44)) :=
  propLogic48 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1000 : Countable (sp44) :=
  propLogic72 _ _ _ Shared03.fact502 fact910 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1001 : FirstCountableTopology (sp44) :=
  propLogic72 _ _ _ Shared03.fact504 fact30 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1002 : SecondCountableTopology (sp44) :=
  propLogic72 _ _ _ Shared03.fact503 fact915 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1003 : ¬(BaireSpace (sp44)) :=
  propLogic42 _ _ _ fact33 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1004 : T0Space (sp44) :=
  propLogic72 _ _ _ Shared03.fact460 fact35 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp63)))
private theorem fact1005 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2116 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact1006 : ¬(T2Space (sp63)) :=
  have _h2119 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact1007 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2122 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1008 : ¬(Finite (sp63)) :=
  propLogic34 _ _ Shared01.fact801 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact1009 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact1010 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic64 _ _ _ fact1009 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1011 : ¬(T1Space (sp37)) :=
  propLogic61 _ _ _ Shared01.fact248 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1012 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic61 _ _ _ Shared01.fact232 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1013 : ¬(T2Space (sp37)) :=
  propLogic61 _ _ _ Shared01.fact250 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1014 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact1015 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact1016 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact1017 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic46 _ _ _ fact1014 fact1016 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1018 : TopologyByExample.DSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact223 fact1017 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1019 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact254 fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1020 : TopologyByExample.SoberSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact242 fact1015 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1021 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic10 _ _ _ fact1014 fact1009 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic64 _ _ _ fact1021 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic64 _ _ _ fact1023 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact1026 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1025 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic64 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1028 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic64 _ _ _ fact1025 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1029 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact1030 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact1031 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic2 _ _ fact1030 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1032 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1031 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact1033 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact220 fact1032 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1034 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact1035 : CompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact211 fact1034 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1036 : LocallyCompactSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact233 fact1031 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1037 : PrespectralSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact215 fact1030 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1038 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1029 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact1039 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact209 fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic61 _ _ _ Shared01.fact224 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic61 _ _ _ Shared01.fact261 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1042 : ¬(Finite (sp37)) :=
  propLogic61 _ _ _ Shared01.fact225 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1043 : ¬(Countable (sp37)) :=
  propLogic61 _ _ _ Shared01.fact222 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1044 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact1045 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1044 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact1046 : FirstCountableTopology (sp37) :=
  propLogic76 _ _ _ Shared01.fact227 fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1047 : ¬(SecondCountableTopology (sp37)) :=
  propLogic61 _ _ _ Shared01.fact239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1048 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact1049 : BaireSpace (sp37) :=
  propLogic76 _ _ _ Shared01.fact205 fact1048 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1050 : T0Space (sp37) :=
  propLogic76 _ _ _ Shared01.fact247 fact1014 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1051 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic39 _ _ fact63 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1052 : ¬(T1Space (sp15)) :=
  have _h2195 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1053 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2198 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1054 : ¬(T2Space (sp15)) :=
  have _h2201 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1055 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic39 _ _ fact67 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1056 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic39 _ _ fact68 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1057 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic39 _ _ fact69 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1058 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic93 _ _ fact70 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1059 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact71 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1060 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic39 _ _ fact72 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1061 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic39 _ _ fact73 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1062 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic39 _ _ fact74 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1063 : ¬(CompactSpace (sp15)) :=
  propLogic39 _ _ fact75 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1064 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic39 _ _ fact76 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1065 : ¬(PrespectralSpace (sp15)) :=
  propLogic39 _ _ fact77 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1066 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic39 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic39 _ _ fact79 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1068 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2230 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1069 : ¬(Finite (sp15)) :=
  propLogic39 _ _ fact81 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1070 : ¬(Countable (sp15)) :=
  propLogic39 _ _ fact82 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1071 : FirstCountableTopology (sp15) :=
  propLogic40 _ _ fact83 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1072 : SecondCountableTopology (sp15) :=
  propLogic40 _ _ fact84 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1073 : BaireSpace (sp15) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1074 : T0Space (sp15) :=
  propLogic40 _ _ fact86 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1075 : TopologyByExample.TDSpace (sp26) :=
  propLogic40 _ _ fact111 («conditional_rule.closed-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1076 : Nonempty (sp48) := by
  have h2248 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h2248
  have h2247 : Nonempty (sp48) := inferInstance
  exact h2247
private theorem fact1077 : ¬(T1Space (sp26)) :=
  have _h2249 : Nonempty (sp48) := condition1076
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1078 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2252 : Nonempty (sp48) := condition1076
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1079 : ¬(T2Space (sp26)) :=
  have _h2255 : Nonempty (sp48) := condition1076
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1080 : TopologyByExample.DSpace (sp26) :=
  propLogic40 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1081 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic39 _ _ fact116 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1082 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic39 _ _ fact117 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1083 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ fact118 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1084 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic97 _ _ _ fact119 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1085 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic39 _ _ fact120 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1086 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic39 _ _ fact121 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1087 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic39 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1088 : ¬(CompactSpace (sp26)) :=
  propLogic39 _ _ fact123 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1089 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic39 _ _ fact124 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1090 : ¬(PrespectralSpace (sp26)) :=
  propLogic39 _ _ fact125 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1091 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic39 _ _ fact126 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1092 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic39 _ _ fact127 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1093 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2284 : Nonempty (sp48) := condition1076
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1094 : ¬(Finite (sp26)) :=
  propLogic39 _ _ fact129 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1095 : ¬(Countable (sp26)) :=
  propLogic39 _ _ fact130 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1096 : FirstCountableTopology (sp26) :=
  propLogic40 _ _ fact131 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1097 : SecondCountableTopology (sp26) :=
  propLogic40 _ _ fact132 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1098 : BaireSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1099 : T0Space (sp26) :=
  propLogic40 _ _ fact134 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1100 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic34 _ _ fact135 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1101 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic34 _ _ fact140 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1102 : ¬(T1Space (sp8)) :=
  propLogic3 _ _ fact1101 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp8)))
private theorem fact1103 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic34 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1104 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic3 _ _ fact1103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1105 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact1106 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h2313 : Nonempty (sp36) := condition136
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp36)))
private theorem fact1107 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic36 _ _ fact1106 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact1108 : ¬(T2Space (sp8)) :=
  propLogic20 _ _ _ fact1105 fact1107 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1109 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic34 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1110 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic34 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1111 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic36 _ _ fact143 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1112 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic98 _ _ _ fact144 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1113 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic34 _ _ fact145 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1114 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic34 _ _ fact146 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1115 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic34 _ _ fact147 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1116 : CompactSpace (sp8) :=
  propLogic33 _ _ fact148 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1117 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic34 _ _ fact149 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1118 : ¬(PrespectralSpace (sp8)) :=
  propLogic34 _ _ fact150 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1119 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic34 _ _ fact152 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1120 : PreconnectedSpace (sp8) :=
  propLogic1 _ _ fact1105 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1121 : ¬(IndiscreteTopology (sp8)) :=
  propLogic0 _ _ fact1119 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp8)))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic12 _ _ _ fact1120 fact1121 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1123 : ¬(Finite (sp8)) :=
  propLogic34 _ _ fact154 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1124 : ¬(Countable (sp8)) :=
  propLogic34 _ _ fact155 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1125 : FirstCountableTopology (sp8) :=
  propLogic33 _ _ fact156 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1126 : SecondCountableTopology (sp8) :=
  propLogic33 _ _ fact157 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1127 : BaireSpace (sp8) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1128 : T0Space (sp8) :=
  propLogic33 _ _ fact159 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1129 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact931 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1130 : ¬(T1Space (sp0)) :=
  propLogic48 _ _ _ Shared00.fact938 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact919 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1132 : ¬(T2Space (sp0)) :=
  propLogic48 _ _ _ Shared00.fact943 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1133 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact1031 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1134 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact1055 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1135 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact1048 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1136 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic48 _ _ _ Shared00.fact884 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1137 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact927 Shared01.fact1043 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1138 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact887 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1139 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact892 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1140 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact907 Shared01.fact1028 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1141 : ¬(CompactSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact896 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1142 : LocallyCompactSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact920 Shared01.fact1037 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1143 : PrespectralSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact902 Shared01.fact1026 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1144 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic42 _ _ _ Shared01.fact1020 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1145 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact922 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1146 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic48 _ _ _ Shared00.fact944 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1147 : ¬(Finite (sp0)) :=
  propLogic48 _ _ _ Shared00.fact909 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1148 : ¬(Countable (sp0)) :=
  propLogic42 _ _ _ Shared01.fact1030 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1149 : FirstCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared00.fact913 Shared01.fact1034 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1150 : SecondCountableTopology (sp0) :=
  propLogic72 _ _ _ Shared00.fact930 Shared01.fact1047 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1151 : BaireSpace (sp0) :=
  propLogic72 _ _ _ Shared00.fact891 Shared01.fact1018 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1152 : T0Space (sp0) :=
  propLogic72 _ _ _ Shared00.fact933 Shared01.fact1052 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1153 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic64 _ _ _ fact160 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1154 : ¬(T1Space (sp6)) :=
  propLogic61 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1155 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1156 : ¬(T2Space (sp6)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1157 : TopologyByExample.DSpace (sp18) :=
  propLogic73 _ _ _ Shared00.fact1131 Shared01.fact1041 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1158 : TopologyByExample.DSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact173 fact1157 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1159 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact542 Shared00.fact796 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1160 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact193 fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1161 : TopologyByExample.SoberSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact541 Shared00.fact792 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1162 : TopologyByExample.SoberSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact186 fact1161 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic64 _ _ _ fact168 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1164 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact184 fact170 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic64 _ _ _ fact172 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic64 _ _ _ fact174 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact171 fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1168 : ¬(CompactSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1169 : LocallyCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact170 fact179 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1170 : PrespectralSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact168 fact181 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic64 _ _ _ fact183 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic61 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1174 : ¬(Finite (sp6)) :=
  propLogic61 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1175 : ¬(Countable (sp6)) :=
  propLogic64 _ _ _ fact188 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1176 : FirstCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact175 fact190 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1177 : SecondCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact185 fact192 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1178 : BaireSpace (sp18) :=
  propLogic73 _ _ _ Shared03.fact1028 Shared01.fact1017 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1179 : BaireSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact161 fact1178 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1180 : T0Space (sp6) :=
  propLogic76 _ _ _ Shared03.fact188 fact195 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp18)))
private theorem fact1181 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1050 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1182 : ¬(T1Space (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1053 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1035 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1184 : ¬(T2Space (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1054 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1185 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1031 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1186 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1055 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1187 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1048 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1016 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1189 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact1041 Shared01.fact1043 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic75 _ _ _ Shared03.fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1192 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact550 Shared01.fact1028 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1193 : CompactSpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact547 Shared01.fact1024 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1194 : LocallyCompactSpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact540 Shared01.fact1037 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1195 : PrespectralSpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact539 Shared01.fact1026 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1196 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1020 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1039 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1056 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1199 : ¬(Finite (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1032 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1200 : ¬(Countable (sp4)) :=
  propLogic74 _ _ _ Shared01.fact1030 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1201 : FirstCountableTopology (sp4) :=
  propLogic73 _ _ _ Shared03.fact554 Shared01.fact1034 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1202 : SecondCountableTopology (sp4) :=
  propLogic73 _ _ _ Shared03.fact553 Shared01.fact1047 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1203 : BaireSpace (sp4) :=
  propLogic73 _ _ _ Shared03.fact1028 Shared01.fact1018 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
private theorem fact1204 : T0Space (sp4) :=
  propLogic73 _ _ _ Shared03.fact530 Shared01.fact1052 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ (sp45))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1205 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h2512 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h2512
private theorem fact1206 : ¬(T1Space (sp45)) :=
  have _h2511 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h2513 : Nonempty TopologyByExample.PowerNatScottSpace := condition1205
  propLogic48 _ _ _ Shared03.fact742 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1207 : ¬(T1Space (sp18)) :=
  propLogic74 _ _ _ fact1206 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1208 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2518 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h2519 : Nonempty TopologyByExample.PowerNatScottSpace := condition1205
  propLogic56 _ _ _ Shared03.fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic74 _ _ _ fact1208 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1210 : ¬(T2Space (sp45)) :=
  have _h2524 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h2525 : Nonempty TopologyByExample.PowerNatScottSpace := condition1205
  propLogic48 _ _ _ Shared03.fact779 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1211 : ¬(T2Space (sp18)) :=
  propLogic74 _ _ _ fact1210 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1212 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2530 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h2531 : Nonempty TopologyByExample.PowerNatScottSpace := condition1205
  propLogic48 _ _ _ Shared03.fact784 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic74 _ _ _ fact1212 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1214 : ¬(Finite (sp45)) :=
  have _h2536 : Nonempty TopologyByExample.PosetTwoZeros := condition451
  have _h2537 : Nonempty TopologyByExample.PowerNatScottSpace := condition1205
  propLogic48 _ _ _ Shared01.fact376 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1215 : ¬(Finite (sp18)) :=
  propLogic74 _ _ _ fact1214 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp45)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic39 _ _ fact230 («conditional_rule.closed-extension-t-d» (X := (sp58)))
private theorem fact1217 : ¬(T1Space (sp43)) :=
  have _h2543 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp58)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h2546 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp58)))
private theorem fact1219 : ¬(T2Space (sp43)) :=
  have _h2549 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp58)))
private theorem fact1220 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic39 _ _ fact234 («conditional_rule.closed-extension-d-space» (X := (sp58)))
private theorem fact1221 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic39 _ _ fact235 («conditional_rule.closed-extension-well-filtered» (X := (sp58)))
private theorem fact1222 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic39 _ _ fact236 («conditional_rule.closed-extension-sober» (X := (sp58)))
private theorem fact1223 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic93 _ _ fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp58)))
private theorem fact1224 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic97 _ _ _ fact238 («conditional_rule.closed-extension-scott» (X := (sp58)))
private theorem fact1225 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic39 _ _ fact239 («conditional_rule.closed-extension-b-space» (X := (sp58)))
private theorem fact1226 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic39 _ _ fact240 («conditional_rule.closed-extension-c-space» (X := (sp58)))
private theorem fact1227 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic39 _ _ fact241 («conditional_rule.closed-extension-core-compact» (X := (sp58)))
private theorem fact1228 : ¬(CompactSpace (sp43)) :=
  propLogic39 _ _ fact242 («conditional_rule.closed-extension-compact» (X := (sp58)))
private theorem fact1229 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic39 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (sp58)))
private theorem fact1230 : ¬(PrespectralSpace (sp43)) :=
  propLogic39 _ _ fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (sp58)))
private theorem fact1231 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic40 _ _ fact245 («conditional_rule.closed-extension-coherent» (X := (sp58)))
private theorem fact1232 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ fact246 («conditional_rule.closed-extension-noetherian» (X := (sp58)))
private theorem fact1233 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h2578 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1234 : ¬(Finite (sp43)) :=
  propLogic39 _ _ fact248 («conditional_rule.closed-extension-finite» (X := (sp58)))
private theorem fact1235 : ¬(Countable (sp43)) :=
  propLogic39 _ _ fact249 («conditional_rule.closed-extension-countable» (X := (sp58)))
private theorem fact1236 : FirstCountableTopology (sp43) :=
  propLogic40 _ _ fact250 («conditional_rule.closed-extension-first-countable» (X := (sp58)))
private theorem fact1237 : SecondCountableTopology (sp43) :=
  propLogic40 _ _ fact251 («conditional_rule.closed-extension-second-countable» (X := (sp58)))
private theorem fact1238 : BaireSpace (sp43) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp58)))
private theorem fact1239 : T0Space (sp43) :=
  propLogic40 _ _ fact253 («conditional_rule.closed-extension-t0» (X := (sp58)))
private theorem fact1240 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic34 _ _ fact278 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1241 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic34 _ _ fact283 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1242 : ¬(T1Space (sp25)) :=
  propLogic3 _ _ fact1241 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp25)))
private theorem fact1243 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic34 _ _ fact284 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic0 _ _ fact1243 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp25)))
private theorem fact1245 : TopologyByExample.PathPreconnectedSpace (sp25) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1246 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h2607 : Nonempty (sp58) := condition279
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp58)))
private theorem fact1247 : ¬(TopologyByExample.ArcConnectedSpace (sp25)) :=
  propLogic36 _ _ fact1246 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1248 : ¬(T2Space (sp25)) :=
  propLogic20 _ _ _ fact1245 fact1247 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp25)))
private theorem fact1249 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic34 _ _ fact285 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic36 _ _ fact286 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1251 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic98 _ _ _ fact287 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1252 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic34 _ _ fact288 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1253 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic34 _ _ fact289 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1254 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic34 _ _ fact290 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1255 : CompactSpace (sp25) :=
  propLogic33 _ _ fact291 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1256 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic34 _ _ fact292 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1257 : ¬(PrespectralSpace (sp25)) :=
  propLogic34 _ _ fact293 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1258 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic33 _ _ fact294 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1259 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic34 _ _ fact295 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1260 : PreconnectedSpace (sp25) :=
  propLogic1 _ _ fact1245 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp25)))
private theorem fact1261 : ¬(IndiscreteTopology (sp25)) :=
  propLogic0 _ _ fact1259 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp25)))
private theorem fact1262 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic12 _ _ _ fact1260 fact1261 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp25)))
private theorem fact1263 : ¬(Finite (sp25)) :=
  propLogic34 _ _ fact297 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1264 : ¬(Countable (sp25)) :=
  propLogic34 _ _ fact298 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1265 : FirstCountableTopology (sp25) :=
  propLogic33 _ _ fact299 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1266 : SecondCountableTopology (sp25) :=
  propLogic33 _ _ fact300 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1267 : BaireSpace (sp25) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1268 : T0Space (sp25) :=
  propLogic33 _ _ fact302 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1269 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact933 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1270 : ¬(T1Space (sp3)) :=
  propLogic48 _ _ _ Shared01.fact935 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact925 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1272 : ¬(T2Space (sp3)) :=
  propLogic48 _ _ _ Shared01.fact936 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1273 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact1036 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1275 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact1044 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1276 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic48 _ _ _ Shared01.fact902 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1277 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact930 Shared03.fact1042 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1278 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact1027 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1279 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic42 _ _ _ Shared03.fact1030 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1280 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact920 Shared03.fact1035 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1281 : ¬(CompactSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact916 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1282 : LocallyCompactSpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact926 Shared03.fact1040 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1283 : PrespectralSpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact918 Shared03.fact1034 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1284 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact915 Shared03.fact1032 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1285 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact927 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1286 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic48 _ _ _ Shared01.fact937 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1287 : ¬(Finite (sp3)) :=
  propLogic48 _ _ _ Shared01.fact922 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1288 : ¬(Countable (sp3)) :=
  propLogic48 _ _ _ Shared01.fact921 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1289 : FirstCountableTopology (sp3) :=
  propLogic72 _ _ _ Shared01.fact924 Shared03.fact1038 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1290 : SecondCountableTopology (sp3) :=
  propLogic72 _ _ _ Shared01.fact931 Shared03.fact1043 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1291 : BaireSpace (sp3) :=
  propLogic72 _ _ _ Shared01.fact911 Shared03.fact1029 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1292 : T0Space (sp3) :=
  propLogic72 _ _ _ Shared01.fact934 Shared03.fact1046 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1293 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic48 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1294 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic64 _ _ _ fact1293 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1295 : ¬(T1Space (sp16)) :=
  propLogic61 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1296 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1297 : ¬(T2Space (sp16)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1298 : TopologyByExample.DSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact441 Shared00.fact1131 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1299 : TopologyByExample.DSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact173 fact1298 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1300 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact443 Shared03.fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1301 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact193 fact1300 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1302 : TopologyByExample.SoberSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact442 Shared03.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1303 : TopologyByExample.SoberSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact186 fact1302 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1304 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic48 _ _ _ Shared03.fact437 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1305 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic64 _ _ _ fact1304 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1306 : TopologyByExample.ScottTopologySpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact456 Shared03.fact1041 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1307 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact184 fact1306 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1308 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic42 _ _ _ Shared03.fact536 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1309 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic64 _ _ _ fact1308 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1310 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic42 _ _ _ Shared03.fact535 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1311 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic64 _ _ _ fact1310 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1312 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact448 Shared03.fact550 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1313 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact171 fact1312 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1314 : ¬(CompactSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1315 : LocallyCompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact440 Shared03.fact540 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1316 : LocallyCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact170 fact1315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1317 : PrespectralSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact447 Shared03.fact539 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1318 : PrespectralSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact168 fact1317 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1319 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact445 Shared03.fact1031 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1320 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact164 fact1319 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1321 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1322 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic61 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1323 : ¬(Finite (sp16)) :=
  propLogic61 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1324 : ¬(Countable (sp38)) :=
  propLogic48 _ _ _ Shared03.fact436 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1325 : ¬(Countable (sp16)) :=
  propLogic64 _ _ _ fact1324 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1326 : FirstCountableTopology (sp38) :=
  propLogic72 _ _ _ Shared03.fact450 Shared03.fact554 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1327 : FirstCountableTopology (sp16) :=
  propLogic76 _ _ _ Shared03.fact175 fact1326 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1328 : SecondCountableTopology (sp38) :=
  propLogic72 _ _ _ Shared03.fact435 Shared03.fact553 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1329 : SecondCountableTopology (sp16) :=
  propLogic76 _ _ _ Shared03.fact185 fact1328 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1330 : BaireSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact444 Shared03.fact1028 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1331 : BaireSpace (sp16) :=
  propLogic76 _ _ _ Shared03.fact161 fact1330 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1332 : T0Space (sp38) :=
  propLogic72 _ _ _ Shared03.fact434 Shared03.fact530 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1333 : T0Space (sp16) :=
  propLogic76 _ _ _ Shared03.fact188 fact1332 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp38)))
private theorem fact1334 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact451 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1335 : ¬(T1Space (sp14)) :=
  propLogic61 _ _ _ Shared03.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1337 : ¬(T2Space (sp14)) :=
  propLogic61 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1338 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1036 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1339 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1049 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1340 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1044 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1341 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic61 _ _ _ Shared03.fact437 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1342 : TopologyByExample.ScottTopologySpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact456 Shared03.fact1042 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1343 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1027 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1344 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic64 _ _ _ Shared03.fact1030 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1345 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact448 Shared03.fact1035 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1346 : CompactSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact446 Shared03.fact1033 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1347 : LocallyCompactSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact440 Shared03.fact1040 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1348 : PrespectralSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact447 Shared03.fact1034 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1349 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact445 Shared03.fact1032 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact455 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic61 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1352 : ¬(Finite (sp14)) :=
  propLogic61 _ _ _ Shared03.fact449 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1353 : ¬(Countable (sp14)) :=
  propLogic61 _ _ _ Shared03.fact436 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1354 : FirstCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared03.fact450 Shared03.fact1038 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1355 : SecondCountableTopology (sp14) :=
  propLogic76 _ _ _ Shared03.fact435 Shared03.fact1043 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1356 : BaireSpace (sp14) :=
  propLogic76 _ _ _ Shared03.fact444 Shared03.fact1029 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1357 : T0Space (sp14) :=
  propLogic76 _ _ _ Shared03.fact434 Shared03.fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1358 : ¬(T1Space (sp38)) :=
  propLogic48 _ _ _ Shared03.fact452 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic48 _ _ _ Shared03.fact454 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1360 : ¬(T2Space (sp38)) :=
  propLogic48 _ _ _ Shared03.fact457 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1361 : CompactSpace (sp38) :=
  propLogic72 _ _ _ Shared03.fact446 Shared03.fact547 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1362 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic48 _ _ _ Shared03.fact455 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic48 _ _ _ Shared03.fact459 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1364 : ¬(Finite (sp38)) :=
  propLogic48 _ _ _ Shared03.fact449 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1365 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic39 _ _ fact439 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1366 : ¬(T1Space (sp10)) :=
  have _h2846 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1367 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2849 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1368 : ¬(T2Space (sp10)) :=
  have _h2852 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1369 : TopologyByExample.DSpace (sp10) :=
  propLogic40 _ _ fact444 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1370 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic39 _ _ fact445 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1371 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic39 _ _ fact446 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1372 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic93 _ _ fact447 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1373 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact448 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1374 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic39 _ _ fact449 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1375 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic39 _ _ fact450 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1376 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic39 _ _ fact453 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1377 : ¬(CompactSpace (sp10)) :=
  propLogic39 _ _ fact455 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1378 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic39 _ _ fact457 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1379 : ¬(PrespectralSpace (sp10)) :=
  propLogic39 _ _ fact459 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1380 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic39 _ _ fact461 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1381 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic39 _ _ fact463 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1382 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2881 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1383 : ¬(Finite (sp10)) :=
  propLogic39 _ _ fact465 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1384 : Countable (sp10) :=
  propLogic40 _ _ fact467 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1385 : FirstCountableTopology (sp10) :=
  propLogic40 _ _ fact469 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1386 : SecondCountableTopology (sp10) :=
  propLogic40 _ _ fact471 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1387 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1388 : T0Space (sp10) :=
  propLogic40 _ _ fact474 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1389 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic34 _ _ fact600 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact1390 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1389 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1391 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic34 _ _ fact617 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1392 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic3 _ _ fact1391 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1393 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact1394 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h2908 : Nonempty (sp28) := condition602
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp28)))
private theorem fact1395 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic36 _ _ fact1394 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact1396 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ fact1393 fact1395 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1397 : TopologyByExample.DSpace (sp2) :=
  propLogic33 _ _ fact606 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1398 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic34 _ _ fact607 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1399 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic34 _ _ fact608 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic36 _ _ fact609 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1401 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact610 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic34 _ _ fact611 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic34 _ _ fact612 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1404 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic34 _ _ fact613 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1405 : CompactSpace (sp2) :=
  propLogic33 _ _ fact614 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1406 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic34 _ _ fact615 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1407 : ¬(PrespectralSpace (sp2)) :=
  propLogic34 _ _ fact616 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1408 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic34 _ _ fact618 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1409 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1393 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1410 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1408 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ fact1409 fact1410 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1412 : ¬(Finite (sp2)) :=
  propLogic34 _ _ fact620 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1413 : Countable (sp2) :=
  propLogic33 _ _ fact621 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1414 : FirstCountableTopology (sp2) :=
  propLogic33 _ _ fact622 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1415 : SecondCountableTopology (sp2) :=
  propLogic33 _ _ fact623 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1416 : BaireSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1417 : T0Space (sp2) :=
  propLogic33 _ _ fact625 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1418 : TopologyByExample.TDSpace (sp13) :=
  propLogic40 _ _ fact626 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1419 : Nonempty (CofiniteTopology ℕ) := by
  have h2959 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2959
  have h2958 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2959
    exact (inferInstance))
  exact h2958
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1420 : Nonempty (sp32) := by
  have h2960 : Nonempty (CofiniteTopology ℕ) := condition1419
  let : Nonempty (CofiniteTopology ℕ) := h2960
  have h2957 : Nonempty (sp32) := inferInstance
  exact h2957
private theorem fact1421 : ¬(T1Space (sp13)) :=
  have _h2961 : Nonempty (sp32) := condition1420
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1422 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2964 : Nonempty (sp32) := condition1420
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1423 : ¬(T2Space (sp13)) :=
  have _h2967 : Nonempty (sp32) := condition1420
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1424 : TopologyByExample.DSpace (sp13) :=
  propLogic40 _ _ fact632 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1425 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic39 _ _ fact633 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1426 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic39 _ _ fact634 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1427 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic93 _ _ fact635 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1428 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic97 _ _ _ fact636 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1429 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic39 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1430 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic39 _ _ fact638 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1431 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic39 _ _ fact639 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1432 : CompactSpace (sp13) :=
  propLogic40 _ _ fact640 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1433 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic39 _ _ fact641 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1434 : ¬(PrespectralSpace (sp13)) :=
  propLogic39 _ _ fact642 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1435 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic39 _ _ fact643 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1436 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic39 _ _ fact644 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1437 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2996 : Nonempty (sp32) := condition1420
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1438 : ¬(Finite (sp13)) :=
  propLogic39 _ _ fact646 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1439 : Countable (sp13) :=
  propLogic40 _ _ fact647 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1440 : FirstCountableTopology (sp13) :=
  propLogic40 _ _ fact648 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1441 : SecondCountableTopology (sp13) :=
  propLogic40 _ _ fact649 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1442 : BaireSpace (sp13) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1443 : T0Space (sp13) :=
  propLogic40 _ _ fact651 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1444 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic39 _ _ fact732 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1445 : Nonempty (sp50) := by
  have h3014 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3014
  have h3013 : Nonempty (sp50) := inferInstance
  exact h3013
private theorem fact1446 : ¬(T1Space (sp29)) :=
  have _h3015 : Nonempty (sp50) := condition1445
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1447 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3018 : Nonempty (sp50) := condition1445
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1448 : ¬(T2Space (sp29)) :=
  have _h3021 : Nonempty (sp50) := condition1445
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1449 : TopologyByExample.DSpace (sp29) :=
  propLogic40 _ _ fact736 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1450 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic39 _ _ fact737 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1451 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic39 _ _ fact738 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1452 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic93 _ _ fact739 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic97 _ _ _ fact740 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic39 _ _ fact741 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1455 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic39 _ _ fact742 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1456 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic39 _ _ fact743 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1457 : ¬(CompactSpace (sp29)) :=
  propLogic39 _ _ fact744 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1458 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic39 _ _ fact745 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1459 : ¬(PrespectralSpace (sp29)) :=
  propLogic39 _ _ fact746 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1460 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic40 _ _ fact747 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic39 _ _ fact748 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1462 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3050 : Nonempty (sp50) := condition1445
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1463 : ¬(Finite (sp29)) :=
  propLogic39 _ _ fact750 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1464 : Countable (sp29) :=
  propLogic40 _ _ fact751 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1465 : FirstCountableTopology (sp29) :=
  propLogic40 _ _ fact752 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1466 : SecondCountableTopology (sp29) :=
  propLogic40 _ _ fact753 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1467 : BaireSpace (sp29) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1468 : T0Space (sp29) :=
  propLogic40 _ _ fact755 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1469 : TopologyByExample.TDSpace (sp52) :=
  propLogic40 _ _ fact780 («conditional_rule.closed-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1470 : Nonempty (sp64) := by
  have h3068 : Nonempty ℚ := condition44
  let : Nonempty ℚ := h3068
  have h3067 : Nonempty (sp64) := inferInstance
  exact h3067
private theorem fact1471 : ¬(T1Space (sp52)) :=
  have _h3069 : Nonempty (sp64) := condition1470
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1472 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3072 : Nonempty (sp64) := condition1470
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1473 : ¬(T2Space (sp52)) :=
  have _h3075 : Nonempty (sp64) := condition1470
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1474 : TopologyByExample.DSpace (sp52) :=
  propLogic40 _ _ fact784 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1475 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic39 _ _ fact785 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1476 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic39 _ _ fact786 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1477 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic93 _ _ fact787 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1478 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic97 _ _ _ fact788 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1479 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic39 _ _ fact789 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1480 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic39 _ _ fact790 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1481 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic39 _ _ fact791 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1482 : ¬(CompactSpace (sp52)) :=
  propLogic39 _ _ fact792 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1483 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic39 _ _ fact793 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1484 : ¬(PrespectralSpace (sp52)) :=
  propLogic39 _ _ fact794 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1485 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic40 _ _ fact795 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1486 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic39 _ _ fact796 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1487 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3104 : Nonempty (sp64) := condition1470
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1488 : ¬(Finite (sp52)) :=
  propLogic39 _ _ fact798 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1489 : Countable (sp52) :=
  propLogic40 _ _ fact799 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1490 : FirstCountableTopology (sp52) :=
  propLogic40 _ _ fact800 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1491 : SecondCountableTopology (sp52) :=
  propLogic40 _ _ fact801 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1492 : BaireSpace (sp52) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1493 : T0Space (sp52) :=
  propLogic40 _ _ fact803 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1494 : TopologyByExample.TDSpace (sp62) :=
  propLogic33 _ _ Shared01.fact804 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1495 : ¬(T1Space (sp62)) :=
  have _h3121 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3124 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1497 : ¬(T2Space (sp62)) :=
  have _h3127 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1498 : TopologyByExample.DSpace (sp62) :=
  propLogic33 _ _ Shared01.fact800 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1499 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic33 _ _ Shared01.fact808 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1500 : TopologyByExample.SoberSpace (sp62) :=
  propLogic33 _ _ Shared01.fact797 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic36 _ _ Shared01.fact777 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1502 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic98 _ _ _ Shared01.fact805 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1503 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact779 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1504 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact778 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1505 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact798 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1506 : ¬(CompactSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact789 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1507 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic34 _ _ Shared02.fact569 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1508 : ¬(PrespectralSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact790 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic33 _ _ Shared01.fact788 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic34 _ _ Shared01.fact803 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3156 : Nonempty ℚ := condition44
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1512 : ¬(Finite (sp62)) :=
  propLogic34 _ _ Shared01.fact801 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1513 : Countable (sp62) :=
  propLogic33 _ _ Shared02.fact564 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1514 : FirstCountableTopology (sp62) :=
  propLogic33 _ _ Shared01.fact802 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1515 : SecondCountableTopology (sp62) :=
  propLogic33 _ _ Shared01.fact806 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1516 : BaireSpace (sp62) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1517 : T0Space (sp62) :=
  propLogic33 _ _ Shared02.fact598 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1518 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic39 _ _ fact929 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1519 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h3176 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h3176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1520 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3175 : Nonempty (CofiniteTopology ℕ) := condition1419
  let : Nonempty (CofiniteTopology ℕ) := h3175
  have h3177 : Nonempty TopologyByExample.NatTopScottSpace := condition1519
  let : Nonempty TopologyByExample.NatTopScottSpace := h3177
  have h3174 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1521 : Nonempty (sp30) := by
  have h3178 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1520
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3178
  have h3173 : Nonempty (sp30) := inferInstance
  exact h3173
private theorem fact1522 : ¬(T1Space (sp12)) :=
  have _h3179 : Nonempty (sp30) := condition1521
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3182 : Nonempty (sp30) := condition1521
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1524 : ¬(T2Space (sp12)) :=
  have _h3185 : Nonempty (sp30) := condition1521
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1525 : TopologyByExample.DSpace (sp12) :=
  propLogic40 _ _ fact934 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic39 _ _ fact935 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic39 _ _ fact936 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact937 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1529 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact938 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic39 _ _ fact939 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic39 _ _ fact940 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1532 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic39 _ _ fact941 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1533 : CompactSpace (sp12) :=
  propLogic40 _ _ fact942 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1534 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic39 _ _ fact943 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1535 : ¬(PrespectralSpace (sp12)) :=
  propLogic39 _ _ fact944 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic40 _ _ fact945 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic39 _ _ fact946 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3214 : Nonempty (sp30) := condition1521
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1539 : ¬(Finite (sp12)) :=
  propLogic39 _ _ fact948 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1540 : Countable (sp12) :=
  propLogic40 _ _ fact949 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1541 : FirstCountableTopology (sp12) :=
  propLogic40 _ _ fact950 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1542 : SecondCountableTopology (sp12) :=
  propLogic40 _ _ fact951 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1543 : BaireSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1544 : T0Space (sp12) :=
  propLogic40 _ _ fact953 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1545 : TopologyByExample.TDSpace (sp33) :=
  propLogic40 _ _ fact954 («conditional_rule.closed-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1546 : Nonempty (sp54) := by
  have h3232 : Nonempty (CofiniteTopology ℕ) := condition1419
  let : Nonempty (CofiniteTopology ℕ) := h3232
  have h3231 : Nonempty (sp54) := inferInstance
  exact h3231
private theorem fact1547 : ¬(T1Space (sp33)) :=
  have _h3233 : Nonempty (sp54) := condition1546
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp54)))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3236 : Nonempty (sp54) := condition1546
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp54)))
private theorem fact1549 : ¬(T2Space (sp33)) :=
  have _h3239 : Nonempty (sp54) := condition1546
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp54)))
private theorem fact1550 : TopologyByExample.DSpace (sp33) :=
  propLogic40 _ _ fact959 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1551 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic39 _ _ fact960 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1552 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic39 _ _ fact961 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic93 _ _ fact962 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic97 _ _ _ fact963 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic39 _ _ fact964 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic39 _ _ fact965 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1557 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic39 _ _ fact966 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1558 : CompactSpace (sp33) :=
  propLogic40 _ _ fact967 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1559 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic39 _ _ fact968 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1560 : ¬(PrespectralSpace (sp33)) :=
  propLogic39 _ _ fact969 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic40 _ _ fact970 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1562 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic39 _ _ fact971 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3268 : Nonempty (sp54) := condition1546
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1564 : ¬(Finite (sp33)) :=
  propLogic39 _ _ fact973 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1565 : Countable (sp33) :=
  propLogic40 _ _ fact974 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1566 : FirstCountableTopology (sp33) :=
  propLogic40 _ _ fact975 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1567 : SecondCountableTopology (sp33) :=
  propLogic40 _ _ fact976 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1568 : BaireSpace (sp33) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1569 : T0Space (sp33) :=
  propLogic40 _ _ fact978 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp55)) :=
  propLogic64 _ _ _ fact1009 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1571 : ¬(T1Space (sp55)) :=
  propLogic61 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1573 : ¬(T2Space (sp55)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1574 : TopologyByExample.DSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact173 fact1017 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1575 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact193 fact1016 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1576 : TopologyByExample.SoberSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact186 fact1015 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic64 _ _ _ fact1021 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1578 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic64 _ _ _ fact1023 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic64 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic64 _ _ _ fact1025 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1581 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact171 fact1032 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1582 : ¬(CompactSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1583 : LocallyCompactSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact170 fact1031 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1584 : PrespectralSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact168 fact1030 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1585 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact164 fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic61 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1588 : ¬(Finite (sp55)) :=
  propLogic61 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1589 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1590 : Countable (sp55) :=
  propLogic76 _ _ _ Shared03.fact172 fact1589 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1591 : FirstCountableTopology (sp55) :=
  propLogic76 _ _ _ Shared03.fact175 fact1045 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1592 : SecondCountableTopology (sp55) :=
  propLogic76 _ _ _ Shared03.fact185 fact1044 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1593 : BaireSpace (sp55) :=
  propLogic76 _ _ _ Shared03.fact161 fact1048 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1594 : T0Space (sp55) :=
  propLogic76 _ _ _ Shared03.fact188 fact1014 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1595 : ¬(TopologyByExample.TDSpace (sp51)) :=
  propLogic48 _ _ _ fact1009 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1596 : ¬(T1Space (sp51)) :=
  propLogic42 _ _ _ Shared02.fact399 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1597 : ¬(TopologyByExample.KCSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact391 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1598 : ¬(T2Space (sp51)) :=
  propLogic42 _ _ _ Shared02.fact401 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1599 : ¬(TopologyByExample.DSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact386 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact390 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1601 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact394 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic48 _ _ _ fact1021 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic42 _ _ _ Shared00.fact79 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic48 _ _ _ fact1026 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic48 _ _ _ fact1025 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic72 _ _ _ fact1032 Shared00.fact69 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : CompactSpace (sp51) :=
  propLogic72 _ _ _ fact1034 Shared02.fact379 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : LocallyCompactSpace (sp51) :=
  propLogic72 _ _ _ fact1031 Shared00.fact68 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : PrespectralSpace (sp51) :=
  propLogic72 _ _ _ fact1030 Shared00.fact61 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic72 _ _ _ fact1038 Shared00.fact59 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact406 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : ¬(ZeroDimensionalSpace (sp51)) :=
  propLogic42 _ _ _ Shared02.fact410 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(Finite (sp51)) :=
  propLogic42 _ _ _ Shared00.fact75 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : Countable (sp51) :=
  propLogic72 _ _ _ fact1589 Shared02.fact384 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : FirstCountableTopology (sp51) :=
  propLogic72 _ _ _ fact1045 Shared02.fact388 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : SecondCountableTopology (sp51) :=
  propLogic72 _ _ _ fact1044 Shared02.fact383 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : BaireSpace (sp51) :=
  propLogic72 _ _ _ fact1048 Shared02.fact374 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : T0Space (sp51) :=
  propLogic72 _ _ _ fact1014 Shared02.fact381 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic39 _ _ fact1570 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1620 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3382 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1621 : Nonempty (sp55) := by
  have h3383 : Nonempty TopologyByExample.KhalimskyLine := condition1620
  let : Nonempty TopologyByExample.KhalimskyLine := h3383
  have h3381 : Nonempty (sp55) := inferInstance
  exact h3381
private theorem fact1622 : ¬(T1Space (sp35)) :=
  have _h3384 : Nonempty (sp55) := condition1621
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1623 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3387 : Nonempty (sp55) := condition1621
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1624 : ¬(T2Space (sp35)) :=
  have _h3390 : Nonempty (sp55) := condition1621
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1625 : TopologyByExample.DSpace (sp35) :=
  propLogic40 _ _ fact1574 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1626 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic40 _ _ fact1575 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1627 : TopologyByExample.SoberSpace (sp35) :=
  propLogic40 _ _ fact1576 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1628 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic39 _ _ fact1577 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1629 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic39 _ _ fact1578 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1630 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic39 _ _ fact1579 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1631 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic39 _ _ fact1580 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1632 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic40 _ _ fact1581 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1633 : CompactSpace (sp35) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1634 : LocallyCompactSpace (sp35) :=
  propLogic40 _ _ fact1583 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1635 : PrespectralSpace (sp35) :=
  propLogic40 _ _ fact1584 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1636 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic40 _ _ fact1585 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1637 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic39 _ _ fact1586 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1638 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3419 : Nonempty (sp55) := condition1621
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1639 : ¬(Finite (sp35)) :=
  propLogic39 _ _ fact1588 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1640 : Countable (sp35) :=
  propLogic40 _ _ fact1590 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1641 : FirstCountableTopology (sp35) :=
  propLogic40 _ _ fact1591 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1642 : SecondCountableTopology (sp35) :=
  propLogic40 _ _ fact1592 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1643 : BaireSpace (sp35) :=
  propLogic40 _ _ fact1593 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1644 : T0Space (sp35) :=
  propLogic40 _ _ fact1594 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1645 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1646 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic3 _ _ fact1645 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1647 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1023 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1648 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact1029 fact1647 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1649 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1650 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic12 _ _ _ fact1034 fact1649 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1651 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1652 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic1 _ _ fact1651 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1653 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1645 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1654 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic12 _ _ _ fact1652 fact1653 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1655 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1656 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact841 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1657 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1658 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1657 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1659 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1660 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact1659 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1661 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic1 _ _ fact833 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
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
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_true fact83) (dec_true fact84) (dec_false fact85)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact86, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_false fact109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact110, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114) (dec_true fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_false fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_true fact132) (dec_false fact133)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact134, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact135, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact135) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_true fact156) (dec_true fact157) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact159, realises332⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact169, fact171, fact173, fact175, fact177, fact178, fact180, fact182, fact184, fact185, fact186, fact187, fact189, fact191, fact193, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_true fact171) (dec_false fact173) (dec_false fact175) (dec_true fact177) (dec_false fact178) (dec_true fact180) (dec_true fact182) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact189) (dec_true fact191) (dec_true fact193) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact196, realises360⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact210, fact211, fact212, fact213, fact215, fact216, fact217, fact218, fact219, fact220, fact221⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_true fact210) (dec_true fact211) (dec_true fact212) (dec_false fact213) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact222, realises368⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨Shared00.fact1038, fact223, fact224, fact225, Shared00.fact1028, Shared00.fact1040, Shared00.fact1037, Shared00.fact1018, Shared00.fact1033, Shared00.fact1020, Shared00.fact1023, Shared00.fact1026, fact226, Shared00.fact1031, Shared00.fact1025, Shared00.fact1024, fact227, fact228, fact229, Shared00.fact1027, Shared00.fact1030, Shared00.fact1036, Shared00.fact1021⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false Shared00.fact1038) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false Shared00.fact1028) (dec_false Shared00.fact1040) (dec_false Shared00.fact1037) (dec_false Shared00.fact1018) (dec_true Shared00.fact1033) (dec_true Shared00.fact1020) (dec_true Shared00.fact1023) (dec_true Shared00.fact1026) (dec_true fact226) (dec_true Shared00.fact1031) (dec_true Shared00.fact1025) (dec_false Shared00.fact1024) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false Shared00.fact1027) (dec_true Shared00.fact1030) (dec_true Shared00.fact1036) (dec_false Shared00.fact1021)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, Shared00.fact1039, realises370⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact253, realises371⟩
-- 00001110000000010000110: sum(rationals, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness376 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) := ⟨fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises376 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  Core.mk_realises 3178608 (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_true fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_true fact275) (dec_false fact276)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, fact277, realises376⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact278) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_true fact300) (dec_false fact301)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact302, realises380⟩
-- 00001110000010010000110: open-extension(sum(rationals, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness384 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) := ⟨fact303, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises384 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  Core.mk_realises 3182704 (dec_false fact303) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_true fact308) (dec_true fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_true fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_true fact325) (dec_false fact326)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))), inferInstance, fact327, realises384⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact335) (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_true fact339) (dec_false fact340) (dec_true fact341) (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_true fact349) (dec_false fact350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact351, realises408⟩
-- 00000000000111110000110: sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness411 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact1023, fact352, fact353, fact354, Shared03.fact1015, Shared03.fact1025, Shared03.fact1022, Shared03.fact1007, Shared03.fact1020, Shared03.fact1008, Shared03.fact1009, Shared03.fact1013, Shared03.fact1011, Shared03.fact1018, Shared03.fact1012, Shared03.fact1010, Shared03.fact1019, fact355, Shared03.fact1016, Shared03.fact1014, Shared03.fact1017, Shared03.fact1021, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises411 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  Core.mk_realises 3209216 (dec_false Shared03.fact1023) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false Shared03.fact1015) (dec_false Shared03.fact1025) (dec_false Shared03.fact1022) (dec_false Shared03.fact1007) (dec_false Shared03.fact1020) (dec_false Shared03.fact1008) (dec_false Shared03.fact1009) (dec_true Shared03.fact1013) (dec_true Shared03.fact1011) (dec_true Shared03.fact1018) (dec_true Shared03.fact1012) (dec_true Shared03.fact1010) (dec_false Shared03.fact1019) (dec_false fact355) (dec_false Shared03.fact1016) (dec_false Shared03.fact1014) (dec_true Shared03.fact1017) (dec_true Shared03.fact1021) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1024, realises411⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_true fact370) (dec_true fact371) (dec_true fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact380, realises416⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact382, fact381, fact384, fact383, fact385, fact386, fact387, fact393, fact394, fact398, fact397, fact399, fact400, fact396, fact401, fact402, fact403, fact404, fact405, fact407, fact408, fact409, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact382) (dec_true fact381) (dec_true fact384) (dec_true fact383) (dec_true fact385) (dec_true fact386) (dec_true fact387) (dec_false fact393) (dec_false fact394) (dec_false fact398) (dec_false fact397) (dec_false fact399) (dec_false fact400) (dec_false fact396) (dec_false fact401) (dec_true fact402) (dec_false fact403) (dec_true fact404) (dec_false fact405) (dec_false fact407) (dec_true fact408) (dec_true fact409) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact414, realises419⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact438, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact439, fact440, fact441, fact442, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact453, fact455, fact457, fact459, fact461, fact463, fact464, fact465, fact467, fact469, fact471, fact472⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact453) (dec_false fact455) (dec_false fact457) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact467) (dec_true fact469) (dec_true fact471) (dec_false fact472)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact474, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_true fact495) (dec_true fact496) (dec_false fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact498, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_true fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_true fact519) (dec_true fact520) (dec_false fact521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact522, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact523, fact524, fact525, fact526, fact443, fact528, fact527, fact529, fact530, fact531, fact532, fact452, fact454, fact456, fact458, fact460, fact462, fact533, fact534, fact466, fact468, fact470, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact443) (dec_true fact528) (dec_true fact527) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact452) (dec_false fact454) (dec_false fact456) (dec_false fact458) (dec_false fact460) (dec_false fact462) (dec_false fact533) (dec_false fact534) (dec_true fact466) (dec_true fact468) (dec_true fact470) (dec_false fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact473, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact536, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact536) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact556) (dec_true fact557) (dec_true fact558) (dec_false fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact560, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact570, fact572, fact574, fact576, fact578, fact580, fact582, fact584, fact586, fact588, fact589, fact590, fact592, fact594, fact596, fact597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact576) (dec_false fact578) (dec_true fact580) (dec_false fact582) (dec_false fact584) (dec_false fact586) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact592) (dec_true fact594) (dec_true fact596) (dec_false fact597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact599, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact600, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact600) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_true fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_false fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact621) (dec_true fact622) (dec_true fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact625, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact626, fact628, fact629, fact630, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact626) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_true fact647) (dec_true fact648) (dec_true fact649) (dec_false fact650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact651, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact652, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact652) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_true fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_true fact672) (dec_true fact673) (dec_true fact674) (dec_false fact675)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact676, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact561, fact627, fact677, fact678, fact631, fact679, fact680, fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact583, fact585, fact587, fact681, fact682, fact591, fact593, fact595, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact561) (dec_false fact627) (dec_false fact677) (dec_false fact678) (dec_true fact631) (dec_true fact679) (dec_true fact680) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_false fact575) (dec_false fact577) (dec_true fact579) (dec_false fact581) (dec_false fact583) (dec_false fact585) (dec_false fact587) (dec_false fact681) (dec_false fact682) (dec_true fact591) (dec_true fact593) (dec_true fact595) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact598, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_true fact703) (dec_true fact704) (dec_true fact705) (dec_false fact706)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact707, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_true fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_true fact728) (dec_true fact729) (dec_false fact730)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact731, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact755, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_true fact775) (dec_true fact776) (dec_true fact777) (dec_false fact778)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact779, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_true fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799) (dec_true fact800) (dec_true fact801) (dec_false fact802)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact803, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact827, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact831, fact840, fact847, fact851, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact871, fact873, fact875, fact876⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact831) (dec_false fact840) (dec_false fact847) (dec_false fact851) (dec_true fact855) (dec_true fact856) (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_true fact871) (dec_true fact873) (dec_true fact875) (dec_false fact876)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact877, realises460⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact878, fact879, fact880, fact881, fact883, fact885, fact887, fact888, fact891, fact893, fact895, fact897, fact899, fact901, fact903, fact905, fact907, fact908, fact909, fact912, fact914, fact917, fact919⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact883) (dec_false fact885) (dec_false fact887) (dec_false fact888) (dec_false fact891) (dec_false fact893) (dec_false fact895) (dec_false fact897) (dec_true fact899) (dec_false fact901) (dec_false fact903) (dec_true fact905) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact912) (dec_true fact914) (dec_true fact917) (dec_false fact919)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact921, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact922, fact923, fact924, fact925, fact882, fact884, fact886, fact926, fact890, fact892, fact894, fact896, fact898, fact900, fact902, fact904, fact906, fact927, fact928, fact911, fact913, fact916, fact918⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact882) (dec_false fact884) (dec_false fact886) (dec_false fact926) (dec_false fact890) (dec_false fact892) (dec_false fact894) (dec_false fact896) (dec_true fact898) (dec_false fact900) (dec_false fact902) (dec_true fact904) (dec_false fact906) (dec_false fact927) (dec_false fact928) (dec_true fact911) (dec_true fact913) (dec_true fact916) (dec_false fact918)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact920, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact929, fact930, fact931, fact932, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_true fact949) (dec_true fact950) (dec_true fact951) (dec_false fact952)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact953, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact954, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact954) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_true fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_true fact975) (dec_true fact976) (dec_false fact977)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact978, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact979, fact980, fact981, fact982, fact983, fact985, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_true fact985) (dec_true fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_true fact1000) (dec_true fact1001) (dec_true fact1002) (dec_false fact1003)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1004, realises466⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨fact0, fact955, fact1005, fact1006, fact933, fact984, fact986, fact8, fact889, fact11, fact13, fact15, fact17, fact19, fact21, fact23, fact25, fact1007, fact1008, fact910, fact30, fact915, fact33⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true fact0) (dec_false fact955) (dec_false fact1005) (dec_false fact1006) (dec_true fact933) (dec_true fact984) (dec_true fact986) (dec_false fact8) (dec_false fact889) (dec_false fact11) (dec_false fact13) (dec_false fact15) (dec_true fact17) (dec_false fact19) (dec_false fact21) (dec_true fact23) (dec_false fact25) (dec_false fact1007) (dec_false fact1008) (dec_true fact910) (dec_true fact30) (dec_true fact915) (dec_false fact33)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, fact35, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared01.fact804, Shared02.fact584, Shared01.fact787, Shared02.fact567, Shared01.fact800, Shared01.fact808, Shared01.fact797, Shared01.fact777, Shared01.fact805, Shared01.fact779, Shared01.fact778, Shared01.fact798, Shared01.fact789, Shared02.fact569, Shared01.fact790, Shared01.fact788, Shared01.fact803, Shared01.fact809, Shared01.fact801, Shared02.fact564, Shared01.fact802, Shared01.fact806, Shared02.fact570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared01.fact804) (dec_true Shared02.fact584) (dec_true Shared01.fact787) (dec_true Shared02.fact567) (dec_true Shared01.fact800) (dec_true Shared01.fact808) (dec_true Shared01.fact797) (dec_false Shared01.fact777) (dec_false Shared01.fact805) (dec_false Shared01.fact779) (dec_false Shared01.fact778) (dec_false Shared01.fact798) (dec_false Shared01.fact789) (dec_false Shared02.fact569) (dec_false Shared01.fact790) (dec_true Shared01.fact788) (dec_false Shared01.fact803) (dec_true Shared01.fact809) (dec_false Shared01.fact801) (dec_true Shared02.fact564) (dec_true Shared01.fact802) (dec_true Shared01.fact806) (dec_false Shared02.fact570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact598, realises498⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1010, fact1011, fact1012, fact1013, fact1018, fact1019, fact1020, fact1022, fact1024, fact1027, fact1028, fact1033, fact1035, fact1036, fact1037, fact1039, fact1040, fact1041, fact1042, fact1043, fact1046, fact1047, fact1049⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_true fact1018) (dec_true fact1019) (dec_true fact1020) (dec_false fact1022) (dec_false fact1024) (dec_false fact1027) (dec_false fact1028) (dec_true fact1033) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1046) (dec_false fact1047) (dec_true fact1049)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1050, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_true fact1072) (dec_true fact1073)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1074, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1075, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact1075) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_true fact1097) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1099, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1100, fact1102, fact1104, fact1108, fact1101, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1103, fact1119, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1100) (dec_false fact1102) (dec_false fact1104) (dec_false fact1108) (dec_false fact1101) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1103) (dec_false fact1119) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1128, realises896⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_true fact1140) (dec_false fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1152, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1153, fact1154, fact1155, fact1156, fact1158, fact1160, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1158) (dec_true fact1160) (dec_true fact1162) (dec_false fact1163) (dec_true fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1180, realises935⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1204, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact160, fact1207, fact1209, fact1211, fact1157, fact1159, fact1161, fact168, fact170, fact172, fact174, fact176, fact209, fact179, fact181, fact183, fact214, fact1213, fact1215, fact188, fact190, fact192, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact160) (dec_false fact1207) (dec_false fact1209) (dec_false fact1211) (dec_true fact1157) (dec_true fact1159) (dec_true fact1161) (dec_false fact168) (dec_true fact170) (dec_false fact172) (dec_false fact174) (dec_true fact176) (dec_true fact209) (dec_true fact179) (dec_true fact181) (dec_false fact183) (dec_false fact214) (dec_false fact1213) (dec_false fact1215) (dec_false fact188) (dec_true fact190) (dec_true fact192) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact195, realises947⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨Shared01.fact1049, fact1206, fact1208, fact1210, Shared01.fact1041, Shared00.fact796, Shared00.fact792, Shared01.fact1015, Shared01.fact1042, Shared00.fact765, Shared01.fact1040, Shared01.fact1027, Shared01.fact1023, Shared01.fact1036, Shared01.fact1025, Shared01.fact1019, Shared01.fact1038, fact1212, fact1214, Shared01.fact1029, Shared01.fact1033, Shared01.fact1046, Shared01.fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false Shared01.fact1049) (dec_false fact1206) (dec_false fact1208) (dec_false fact1210) (dec_true Shared01.fact1041) (dec_true Shared00.fact796) (dec_true Shared00.fact792) (dec_false Shared01.fact1015) (dec_true Shared01.fact1042) (dec_true Shared00.fact765) (dec_true Shared01.fact1040) (dec_true Shared01.fact1027) (dec_true Shared01.fact1023) (dec_true Shared01.fact1036) (dec_true Shared01.fact1025) (dec_false Shared01.fact1019) (dec_false Shared01.fact1038) (dec_false fact1212) (dec_false fact1214) (dec_false Shared01.fact1029) (dec_true Shared01.fact1033) (dec_true Shared01.fact1046) (dec_true Shared01.fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared01.fact1051, realises950⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_false fact1235) (dec_true fact1236) (dec_true fact1237) (dec_true fact1238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1239, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1240, fact1242, fact1244, fact1248, fact1241, fact1243, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1240) (dec_false fact1242) (dec_false fact1244) (dec_false fact1248) (dec_false fact1241) (dec_false fact1243) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_false fact1256) (dec_false fact1257) (dec_true fact1258) (dec_false fact1259) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_true fact1265) (dec_true fact1266) (dec_true fact1267)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1268, realises959⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_true fact1282) (dec_true fact1283) (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_true fact1290) (dec_true fact1291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1292, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1294, fact1295, fact1296, fact1297, fact1299, fact1301, fact1303, fact1305, fact1307, fact1309, fact1311, fact1313, fact1314, fact1316, fact1318, fact1320, fact1321, fact1322, fact1323, fact1325, fact1327, fact1329, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_true fact1299) (dec_true fact1301) (dec_true fact1303) (dec_false fact1305) (dec_true fact1307) (dec_false fact1309) (dec_false fact1311) (dec_true fact1313) (dec_false fact1314) (dec_true fact1316) (dec_true fact1318) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1325) (dec_true fact1327) (dec_true fact1329) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1333, realises997⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1357, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1293, fact1358, fact1359, fact1360, fact1298, fact1300, fact1302, fact1304, fact1306, fact1308, fact1310, fact1312, fact1361, fact1315, fact1317, fact1319, fact1362, fact1363, fact1364, fact1324, fact1326, fact1328, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1293) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1298) (dec_true fact1300) (dec_true fact1302) (dec_false fact1304) (dec_true fact1306) (dec_false fact1308) (dec_false fact1310) (dec_true fact1312) (dec_true fact1361) (dec_true fact1315) (dec_true fact1317) (dec_true fact1319) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1324) (dec_true fact1326) (dec_true fact1328) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1332, realises1008⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1388, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1389, fact1390, fact1392, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1391, fact1408, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1389) (dec_false fact1390) (dec_false fact1392) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1391) (dec_false fact1408) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1417, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1418, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1418) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441) (dec_true fact1442)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1443, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1444, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1444) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_true fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_true fact1465) (dec_true fact1466) (dec_true fact1467)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1468, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1469, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1469) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1493, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1517, realises1063⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1518, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1518) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_true fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1544, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1545, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1545) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_true fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1569, realises1068⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1594, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1618, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1619, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1619) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_false fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1644, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact1009, fact1646, fact1648, fact1650, fact1017, fact1016, fact1015, fact1021, fact1023, fact1026, fact1025, fact1032, fact1034, fact1031, fact1030, fact1038, fact1029, fact1654, fact1647, fact1589, fact1045, fact1044, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact1009) (dec_false fact1646) (dec_false fact1648) (dec_false fact1650) (dec_true fact1017) (dec_true fact1016) (dec_true fact1015) (dec_false fact1021) (dec_false fact1023) (dec_false fact1026) (dec_false fact1025) (dec_true fact1032) (dec_true fact1034) (dec_true fact1031) (dec_true fact1030) (dec_true fact1038) (dec_true fact1029) (dec_false fact1654) (dec_false fact1647) (dec_true fact1589) (dec_true fact1045) (dec_true fact1044) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact1014, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact830, fact838, fact846, fact850, fact854, fact853, fact852, fact829, fact1655, fact841, fact1656, fact1658, fact848, fact1657, fact842, fact1660, fact1659, fact845, fact832, fact870, fact872, fact874, fact1661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact830) (dec_false fact838) (dec_false fact846) (dec_false fact850) (dec_true fact854) (dec_true fact853) (dec_true fact852) (dec_true fact829) (dec_true fact1655) (dec_true fact841) (dec_true fact1656) (dec_true fact1658) (dec_true fact848) (dec_true fact1657) (dec_true fact842) (dec_true fact1660) (dec_true fact1659) (dec_false fact845) (dec_true fact832) (dec_true fact870) (dec_true fact872) (dec_true fact874) (dec_true fact1661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact828, realises1115⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
