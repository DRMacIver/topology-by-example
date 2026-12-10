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
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
private noncomputable abbrev sp8 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))
private noncomputable abbrev sp16 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp19 := (TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))
private noncomputable abbrev sp20 := (TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp23 := (TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp24 := (ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp32 := (ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp33 := ((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp35 := (TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp36 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))
private noncomputable abbrev sp38 := (ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp40 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)
private noncomputable abbrev sp41 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp42 := (ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := (ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))
private noncomputable abbrev sp45 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp48 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp51 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))
private noncomputable abbrev sp52 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp53 := (ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp54 := (PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp56 := (ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)
private noncomputable abbrev sp58 := (ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)
private noncomputable abbrev sp59 := (ℚ) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (ℚ) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.PosetTwoZeros) × (ℚ)
private noncomputable abbrev sp62 := (ℚ) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := (TopologyByExample.Pseudocircle) × (ℚ)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (ℚ)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension ℚ
private noncomputable abbrev sp66 := (ℚ) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact849 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1 : ¬(T1Space (sp38)) :=
  propLogic80 _ _ _ Shared00.fact852 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact839 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact3 : ¬(T2Space (sp38)) :=
  propLogic80 _ _ _ Shared00.fact853 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact4 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact834 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact5 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact854 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact847 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic80 _ _ _ Shared00.fact818 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact842 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact819 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact822 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact12 : ¬(CompactSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact825 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact827 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact823 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact841 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact855 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact18 : ¬(Finite (sp38)) :=
  propLogic80 _ _ _ Shared00.fact835 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact19 : ¬(Countable (sp38)) :=
  propLogic80 _ _ _ Shared00.fact832 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact20 : FirstCountableTopology (sp38) :=
  propLogic81 _ _ _ Shared01.fact659 Shared00.fact838 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact21 : SecondCountableTopology (sp38) :=
  propLogic81 _ _ _ Shared01.fact663 Shared00.fact843 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact22 : ¬(BaireSpace (sp38)) :=
  propLogic80 _ _ _ Shared00.fact821 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact23 : T0Space (sp38) :=
  propLogic81 _ _ _ Shared02.fact807 Shared00.fact850 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp32) :=
  propLogic76 _ _ _ Shared02.fact805 Shared02.fact384 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact25 : ¬(T1Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact389 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact368 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact27 : ¬(T2Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact390 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact28 : TopologyByExample.DSpace (sp32) :=
  propLogic76 _ _ _ Shared02.fact798 Shared02.fact357 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact29 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact392 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact380 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic67 _ _ _ Shared02.fact334 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact374 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact338 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact347 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact36 : ¬(CompactSpace (sp32)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact37 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact38 : ¬(PrespectralSpace (sp32)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact350 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact371 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact393 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact42 : ¬(Finite (sp32)) :=
  propLogic67 _ _ _ Shared02.fact360 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact43 : ¬(Countable (sp32)) :=
  propLogic67 _ _ _ Shared02.fact353 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact44 : FirstCountableTopology (sp32) :=
  propLogic76 _ _ _ Shared01.fact659 Shared02.fact366 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact45 : SecondCountableTopology (sp32) :=
  propLogic76 _ _ _ Shared01.fact663 Shared02.fact376 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact46 : ¬(BaireSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact345 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact47 : T0Space (sp32) :=
  propLogic76 _ _ _ Shared02.fact807 Shared02.fact388 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact48 : TopologyByExample.TDSpace (sp52) :=
  propLogic81 _ _ _ Shared02.fact805 Shared03.fact495 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact49 : T1Space (sp52) :=
  propLogic81 _ _ _ Shared02.fact797 Shared03.fact499 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact483 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact51 : ¬(T2Space (sp52)) :=
  propLogic80 _ _ _ Shared03.fact501 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact52 : TopologyByExample.DSpace (sp52) :=
  propLogic81 _ _ _ Shared02.fact798 Shared03.fact474 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact53 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact502 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact492 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact55 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic80 _ _ _ Shared03.fact445 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact488 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact448 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact455 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact60 : ¬(CompactSpace (sp52)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact61 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact62 : ¬(PrespectralSpace (sp52)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact457 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact486 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact503 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact66 : ¬(Finite (sp52)) :=
  propLogic80 _ _ _ Shared03.fact476 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact67 : ¬(Countable (sp52)) :=
  propLogic80 _ _ _ Shared03.fact471 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact68 : FirstCountableTopology (sp52) :=
  propLogic81 _ _ _ Shared01.fact659 Shared03.fact481 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact69 : SecondCountableTopology (sp52) :=
  propLogic81 _ _ _ Shared01.fact663 Shared03.fact489 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact70 : ¬(BaireSpace (sp52)) :=
  propLogic80 _ _ _ Shared03.fact454 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact71 : T0Space (sp52) :=
  propLogic81 _ _ _ Shared02.fact807 Shared03.fact498 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact72 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic43 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition73 : Nonempty ℚ := by
  have h149 : Nonempty ℚ := inferInstance
  exact h149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty (sp38) := by
  have h150 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h150
  have h148 : Nonempty (sp38) := inferInstance
  exact h148
private theorem fact75 : ¬(T1Space (sp21)) :=
  have _h151 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h154 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact77 : ¬(T2Space (sp21)) :=
  have _h157 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact78 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic43 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact79 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic43 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact80 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic43 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact81 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic43 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact82 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic43 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact83 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic43 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact84 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic43 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact85 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic43 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact86 : CompactSpace (sp21) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact87 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic43 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact88 : ¬(PrespectralSpace (sp21)) :=
  propLogic43 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact89 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic43 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact90 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic43 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact91 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h186 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact92 : ¬(Finite (sp21)) :=
  propLogic43 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact93 : ¬(Countable (sp21)) :=
  propLogic43 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact94 : FirstCountableTopology (sp21) :=
  propLogic45 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact95 : SecondCountableTopology (sp21) :=
  propLogic45 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact96 : ¬(BaireSpace (sp21)) :=
  propLogic43 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact97 : T0Space (sp21) :=
  propLogic45 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition98 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h203 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition99 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h205 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h205
private theorem fact100 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h204 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h206 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic61 _ _ _ Shared00.fact430 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic80 _ _ _ fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact102 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic61 _ _ _ fact101 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact103 : ¬(T1Space (sp1)) :=
  propLogic56 _ _ _ Shared02.fact855 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact104 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact847 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact105 : ¬(T2Space (sp1)) :=
  propLogic56 _ _ _ Shared02.fact856 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact106 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact844 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact107 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact857 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact108 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact853 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact109 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h225 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h226 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic61 _ _ _ Shared00.fact416 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact110 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic80 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact111 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic61 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact112 : TopologyByExample.CSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact371 Shared00.fact418 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact113 : TopologyByExample.DSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact379 Shared00.fact420 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact114 : TopologyByExample.ScottTopologySpace (sp48) :=
  propLogic18 _ _ _ fact112 fact113 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (sp48)))
private theorem fact115 : TopologyByExample.ScottTopologySpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact795 fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact116 : TopologyByExample.ScottTopologySpace (sp1) :=
  propLogic77 _ _ _ Shared02.fact851 fact115 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic79 _ _ _ Shared03.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact118 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic61 _ _ _ fact117 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact119 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic79 _ _ _ Shared03.fact775 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact120 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic61 _ _ _ fact119 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact121 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact377 Shared00.fact427 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact122 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact786 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact123 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic77 _ _ _ Shared02.fact843 fact122 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact124 : ¬(CompactSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact841 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact125 : LocallyCompactSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact376 Shared00.fact419 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact126 : LocallyCompactSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact785 fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact127 : LocallyCompactSpace (sp1) :=
  propLogic77 _ _ _ Shared02.fact848 fact126 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact128 : PrespectralSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact374 Shared00.fact426 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact129 : PrespectralSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact783 fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact130 : PrespectralSpace (sp1) :=
  propLogic77 _ _ _ Shared02.fact842 fact129 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h271 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h272 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic60 _ _ _ _ _ Shared03.fact372 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact132 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic80 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact133 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic61 _ _ _ fact132 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact134 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact849 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact858 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact136 : ¬(Finite (sp1)) :=
  propLogic56 _ _ _ Shared02.fact845 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact137 : ¬(Countable (sp48)) :=
  have _h285 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h286 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic61 _ _ _ Shared00.fact415 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact138 : ¬(Countable (sp20)) :=
  propLogic80 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact139 : ¬(Countable (sp1)) :=
  propLogic61 _ _ _ fact138 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact140 : FirstCountableTopology (sp48) :=
  propLogic26 _ _ _ Shared03.fact381 Shared00.fact429 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact141 : FirstCountableTopology (sp20) :=
  propLogic81 _ _ _ Shared03.fact790 fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact142 : FirstCountableTopology (sp1) :=
  propLogic77 _ _ _ Shared02.fact846 fact141 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact143 : SecondCountableTopology (sp48) :=
  propLogic26 _ _ _ Shared03.fact389 Shared00.fact414 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact144 : SecondCountableTopology (sp20) :=
  propLogic81 _ _ _ Shared03.fact789 fact143 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact145 : SecondCountableTopology (sp1) :=
  propLogic77 _ _ _ Shared02.fact852 fact144 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact146 : ¬(BaireSpace (sp1)) :=
  propLogic56 _ _ _ Shared02.fact840 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact147 : T0Space (sp48) :=
  propLogic26 _ _ _ Shared03.fact391 Shared00.fact413 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact148 : T0Space (sp20) :=
  propLogic81 _ _ _ Shared03.fact771 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact149 : T0Space (sp1) :=
  propLogic77 _ _ _ Shared02.fact854 fact148 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) (Y := (sp20)))
private theorem fact150 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic67 _ _ _ fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact151 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic67 _ _ _ fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact152 : ¬(T1Space (sp11)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact153 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact154 : ¬(T2Space (sp11)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact155 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact156 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic67 _ _ _ fact155 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact157 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact158 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic67 _ _ _ fact157 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact159 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact160 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic67 _ _ _ fact159 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact161 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic67 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic67 _ _ _ fact161 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact163 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic76 _ _ _ Shared02.fact294 fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact164 : TopologyByExample.ScottTopologySpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact98 fact163 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact165 : TopologyByExample.BSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact368 Shared00.fact417 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact166 : TopologyByExample.BSpace (sp28) :=
  propLogic76 _ _ _ Shared02.fact280 fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact167 : TopologyByExample.BSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact73 fact166 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact168 : TopologyByExample.CSpace (sp28) :=
  propLogic76 _ _ _ Shared02.fact282 fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact169 : TopologyByExample.CSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact77 fact168 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact170 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact524 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact171 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact85 fact170 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact172 : ¬(CompactSpace (sp11)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact173 : LocallyCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact523 fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact174 : LocallyCompactSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact84 fact173 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact175 : PrespectralSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact520 fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact176 : PrespectralSpace (sp11) :=
  propLogic76 _ _ _ Shared03.fact82 fact175 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact177 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic67 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact178 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic67 _ _ _ fact177 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact179 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact180 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact181 : ¬(Finite (sp11)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact182 : ¬(Countable (sp28)) :=
  propLogic67 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact183 : ¬(Countable (sp11)) :=
  propLogic67 _ _ _ fact182 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact184 : FirstCountableTopology (sp28) :=
  propLogic76 _ _ _ Shared03.fact530 fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact185 : FirstCountableTopology (sp11) :=
  propLogic76 _ _ _ Shared03.fact89 fact184 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact186 : SecondCountableTopology (sp28) :=
  propLogic76 _ _ _ Shared03.fact535 fact143 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact187 : SecondCountableTopology (sp11) :=
  propLogic76 _ _ _ Shared03.fact99 fact186 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact188 : ¬(BaireSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact189 : ¬(BaireSpace (sp11)) :=
  propLogic67 _ _ _ fact188 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact190 : T0Space (sp28) :=
  propLogic76 _ _ _ Shared03.fact538 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact191 : T0Space (sp11) :=
  propLogic76 _ _ _ Shared03.fact102 fact190 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp28)))
private theorem fact192 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic67 _ _ _ fact101 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact193 : ¬(T1Space (sp7)) :=
  propLogic70 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic70 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact195 : ¬(T2Space (sp7)) :=
  propLogic70 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact196 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic70 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact197 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic70 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic70 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact199 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic67 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact200 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic76 _ _ _ Shared02.fact294 fact115 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact201 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic67 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact202 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic67 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact203 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact524 fact122 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact204 : CompactSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact373 Shared00.fact425 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact205 : CompactSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact992 fact204 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact206 : CompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact518 fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact207 : LocallyCompactSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact523 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact208 : PrespectralSpace (sp7) :=
  propLogic76 _ _ _ Shared03.fact520 fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact209 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic67 _ _ _ fact132 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact210 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h433 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h434 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic56 _ _ _ Shared03.fact385 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic80 _ _ _ fact210 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact212 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic67 _ _ _ fact211 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact213 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic70 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact214 : ¬(Finite (sp7)) :=
  propLogic70 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact215 : ¬(Countable (sp7)) :=
  propLogic67 _ _ _ fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact216 : FirstCountableTopology (sp7) :=
  propLogic76 _ _ _ Shared03.fact530 fact141 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact217 : SecondCountableTopology (sp7) :=
  propLogic76 _ _ _ Shared03.fact535 fact144 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact218 : ¬(BaireSpace (sp7)) :=
  propLogic70 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact219 : T0Space (sp7) :=
  propLogic76 _ _ _ Shared03.fact538 fact148 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp20)))
private theorem fact220 : ¬(T1Space (sp28)) :=
  propLogic70 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact221 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic70 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact222 : ¬(T2Space (sp28)) :=
  propLogic70 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact223 : CompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact518 fact204 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact224 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic67 _ _ _ fact210 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact225 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic70 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact226 : ¬(Finite (sp28)) :=
  propLogic70 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp48)))
private theorem fact227 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic67 _ _ _ Shared03.fact927 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact228 : ¬(T1Space (sp60)) :=
  propLogic67 _ _ _ Shared02.fact837 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact229 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic67 _ _ _ Shared02.fact832 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact230 : ¬(T2Space (sp60)) :=
  propLogic67 _ _ _ Shared02.fact838 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact231 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic67 _ _ _ Shared03.fact917 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact232 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic67 _ _ _ Shared03.fact924 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact233 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic67 _ _ _ Shared03.fact925 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact234 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic70 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact235 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact236 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact237 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact238 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact239 : ¬(CompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact240 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact241 : ¬(PrespectralSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact242 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic76 _ _ _ Shared01.fact645 Shared03.fact907 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic67 _ _ _ Shared02.fact839 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact245 : ¬(Finite (sp60)) :=
  propLogic70 _ _ _ Shared01.fact658 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact246 : ¬(Countable (sp60)) :=
  propLogic67 _ _ _ Shared03.fact898 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact247 : FirstCountableTopology (sp60) :=
  propLogic76 _ _ _ Shared01.fact659 Shared03.fact919 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact248 : SecondCountableTopology (sp60) :=
  propLogic76 _ _ _ Shared01.fact663 Shared03.fact897 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact249 : ¬(BaireSpace (sp60)) :=
  propLogic70 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact250 : T0Space (sp60) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact896 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic67 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact252 : ¬(T1Space (sp58)) :=
  propLogic67 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact253 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic67 _ _ _ Shared00.fact433 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact254 : ¬(T2Space (sp58)) :=
  propLogic67 _ _ _ Shared00.fact436 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact255 : TopologyByExample.DSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact798 Shared00.fact420 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact256 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact665 Shared00.fact422 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact257 : TopologyByExample.SoberSpace (sp58) :=
  propLogic76 _ _ _ Shared02.fact803 Shared00.fact421 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact258 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic67 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact261 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact262 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact263 : ¬(CompactSpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact264 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact265 : ¬(PrespectralSpace (sp58)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact266 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic76 _ _ _ Shared01.fact645 Shared00.fact424 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic67 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic67 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact269 : ¬(Finite (sp58)) :=
  propLogic67 _ _ _ Shared00.fact428 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact270 : ¬(Countable (sp58)) :=
  propLogic67 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact271 : FirstCountableTopology (sp58) :=
  propLogic76 _ _ _ Shared01.fact659 Shared00.fact429 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact272 : SecondCountableTopology (sp58) :=
  propLogic76 _ _ _ Shared01.fact663 Shared00.fact414 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact273 : ¬(BaireSpace (sp58)) :=
  propLogic70 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact274 : T0Space (sp58) :=
  propLogic76 _ _ _ Shared02.fact807 Shared00.fact413 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic43 _ _ fact227 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition276 : Nonempty (sp60) := by
  have h566 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h566
  have h565 : Nonempty (sp60) := inferInstance
  exact h565
private theorem fact277 : ¬(T1Space (sp50)) :=
  have _h567 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact278 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h570 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact279 : ¬(T2Space (sp50)) :=
  have _h573 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact280 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic43 _ _ fact231 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact281 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic43 _ _ fact232 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact282 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic43 _ _ fact233 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact283 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic43 _ _ fact234 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact284 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic43 _ _ fact235 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact285 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic43 _ _ fact236 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact286 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic43 _ _ fact237 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact287 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic43 _ _ fact238 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact288 : CompactSpace (sp50) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact289 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic43 _ _ fact240 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact290 : ¬(PrespectralSpace (sp50)) :=
  propLogic43 _ _ fact241 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact291 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic45 _ _ fact242 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact292 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic43 _ _ fact243 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact293 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h602 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact294 : ¬(Finite (sp50)) :=
  propLogic43 _ _ fact245 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact295 : ¬(Countable (sp50)) :=
  propLogic43 _ _ fact246 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact296 : FirstCountableTopology (sp50) :=
  propLogic45 _ _ fact247 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact297 : SecondCountableTopology (sp50) :=
  propLogic45 _ _ fact248 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact298 : ¬(BaireSpace (sp50)) :=
  propLogic43 _ _ fact249 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact299 : T0Space (sp50) :=
  propLogic45 _ _ fact250 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact300 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic43 _ _ fact251 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty (sp58) := by
  have h620 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h620
  have h619 : Nonempty (sp58) := inferInstance
  exact h619
private theorem fact302 : ¬(T1Space (sp44)) :=
  have _h621 : Nonempty (sp58) := condition301
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact303 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h624 : Nonempty (sp58) := condition301
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact304 : ¬(T2Space (sp44)) :=
  have _h627 : Nonempty (sp58) := condition301
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact305 : TopologyByExample.DSpace (sp44) :=
  propLogic45 _ _ fact255 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact306 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic45 _ _ fact256 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact307 : TopologyByExample.SoberSpace (sp44) :=
  propLogic45 _ _ fact257 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact308 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic43 _ _ fact258 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact309 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic43 _ _ fact259 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact310 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic43 _ _ fact260 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact311 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic43 _ _ fact261 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact312 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic43 _ _ fact262 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact313 : CompactSpace (sp44) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact314 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic43 _ _ fact264 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact315 : ¬(PrespectralSpace (sp44)) :=
  propLogic43 _ _ fact265 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact316 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic45 _ _ fact266 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact317 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic43 _ _ fact267 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact318 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h656 : Nonempty (sp58) := condition301
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact319 : ¬(Finite (sp44)) :=
  propLogic43 _ _ fact269 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact320 : ¬(Countable (sp44)) :=
  propLogic43 _ _ fact270 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact321 : FirstCountableTopology (sp44) :=
  propLogic45 _ _ fact271 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact322 : SecondCountableTopology (sp44) :=
  propLogic45 _ _ fact272 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact323 : ¬(BaireSpace (sp44)) :=
  propLogic43 _ _ fact273 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact324 : T0Space (sp44) :=
  propLogic45 _ _ fact274 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact325 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1029 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact326 : ¬(T1Space (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1037 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact327 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact328 : ¬(T2Space (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1042 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact329 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1019 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact330 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1030 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact331 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1027 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact332 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic56 _ _ _ Shared00.fact995 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact333 : TopologyByExample.ScottTopologySpace (sp47) :=
  propLogic77 _ _ _ Shared03.fact98 Shared00.fact435 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact334 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic77 _ _ _ fact333 Shared02.fact1025 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact335 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1006 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact336 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1008 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact337 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic77 _ _ _ Shared00.fact1011 Shared02.fact1018 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact338 : ¬(CompactSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1006 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact339 : LocallyCompactSpace (sp5) :=
  propLogic77 _ _ _ Shared00.fact1023 Shared02.fact1023 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact340 : PrespectralSpace (sp5) :=
  propLogic77 _ _ _ Shared00.fact1008 Shared02.fact1015 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact341 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic77 _ _ _ Shared00.fact1002 Shared02.fact1011 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1025 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact343 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1043 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact344 : ¬(Finite (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1014 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact345 : ¬(Countable (sp5)) :=
  propLogic56 _ _ _ Shared00.fact1012 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact346 : FirstCountableTopology (sp5) :=
  propLogic77 _ _ _ Shared00.fact1016 Shared02.fact1022 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact347 : SecondCountableTopology (sp5) :=
  propLogic77 _ _ _ Shared00.fact1028 Shared02.fact1026 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact348 : ¬(BaireSpace (sp5)) :=
  propLogic61 _ _ _ Shared02.fact1007 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact349 : T0Space (sp5) :=
  propLogic77 _ _ _ Shared00.fact1032 Shared02.fact1029 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact350 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic70 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic67 _ _ _ fact350 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact352 : ¬(T1Space (sp27)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact353 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact354 : ¬(T2Space (sp27)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact355 : ¬(TopologyByExample.DSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact356 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic67 _ _ _ fact355 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact357 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic67 _ _ _ fact357 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact359 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact360 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic67 _ _ _ fact359 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact361 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic70 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic67 _ _ _ fact361 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact363 : TopologyByExample.ScottTopologySpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact435 Shared02.fact294 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact98 fact363 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact365 : TopologyByExample.BSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact417 Shared02.fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : TopologyByExample.BSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact73 fact365 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact367 : TopologyByExample.CSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact418 Shared02.fact282 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : TopologyByExample.CSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact77 fact367 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact369 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact427 Shared03.fact524 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact85 fact369 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact371 : ¬(CompactSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact372 : LocallyCompactSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact419 Shared03.fact523 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : LocallyCompactSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact84 fact372 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact374 : PrespectralSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact426 Shared03.fact520 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : PrespectralSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact82 fact374 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact376 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact424 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic76 _ _ _ Shared03.fact78 fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact380 : ¬(Finite (sp27)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact381 : ¬(Countable (sp49)) :=
  propLogic70 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : ¬(Countable (sp27)) :=
  propLogic67 _ _ _ fact381 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact383 : FirstCountableTopology (sp49) :=
  propLogic76 _ _ _ Shared00.fact429 Shared03.fact530 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : FirstCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared03.fact89 fact383 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact385 : SecondCountableTopology (sp49) :=
  propLogic76 _ _ _ Shared00.fact414 Shared03.fact535 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : SecondCountableTopology (sp27) :=
  propLogic76 _ _ _ Shared03.fact99 fact385 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact387 : ¬(BaireSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(BaireSpace (sp27)) :=
  propLogic67 _ _ _ fact387 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact389 : T0Space (sp49) :=
  propLogic76 _ _ _ Shared00.fact413 Shared03.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : T0Space (sp27) :=
  propLogic76 _ _ _ Shared03.fact102 fact389 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp49)))
private theorem fact391 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic79 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(T1Space (sp35)) :=
  propLogic79 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact393 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic79 _ _ _ Shared00.fact433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : ¬(T2Space (sp35)) :=
  propLogic79 _ _ _ Shared00.fact436 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact395 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact529 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact542 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact397 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact537 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic79 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact399 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact534 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact512 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact401 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact514 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact402 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic81 _ _ _ Shared00.fact427 Shared03.fact525 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact403 : CompactSpace (sp35) :=
  propLogic81 _ _ _ Shared00.fact425 Shared03.fact519 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : LocallyCompactSpace (sp35) :=
  propLogic81 _ _ _ Shared00.fact419 Shared03.fact532 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact405 : PrespectralSpace (sp35) :=
  propLogic81 _ _ _ Shared00.fact426 Shared03.fact521 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic81 _ _ _ Shared00.fact424 Shared03.fact517 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact407 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic79 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic79 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact409 : ¬(Finite (sp35)) :=
  propLogic79 _ _ _ Shared00.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(Countable (sp35)) :=
  propLogic79 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : FirstCountableTopology (sp35) :=
  propLogic81 _ _ _ Shared00.fact429 Shared03.fact531 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : SecondCountableTopology (sp35) :=
  propLogic81 _ _ _ Shared00.fact414 Shared03.fact536 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(BaireSpace (sp35)) :=
  propLogic80 _ _ _ Shared03.fact513 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : T0Space (sp35) :=
  propLogic81 _ _ _ Shared00.fact413 Shared03.fact541 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact416 : ¬(T1Space (sp19)) :=
  propLogic79 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact417 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact418 : ¬(T2Space (sp19)) :=
  propLogic79 _ _ _ Shared00.fact436 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact419 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1019 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1030 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact421 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1027 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact422 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic79 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact423 : TopologyByExample.ScottTopologySpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact435 Shared02.fact1025 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1006 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1008 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact426 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact427 Shared02.fact1018 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact427 : CompactSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact425 Shared02.fact1013 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact428 : LocallyCompactSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact419 Shared02.fact1023 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact429 : PrespectralSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact426 Shared02.fact1015 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact430 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic81 _ _ _ Shared00.fact424 Shared02.fact1011 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic79 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact433 : ¬(Finite (sp19)) :=
  propLogic79 _ _ _ Shared00.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact434 : ¬(Countable (sp19)) :=
  propLogic79 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact435 : FirstCountableTopology (sp19) :=
  propLogic81 _ _ _ Shared00.fact429 Shared02.fact1022 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact436 : SecondCountableTopology (sp19) :=
  propLogic81 _ _ _ Shared00.fact414 Shared02.fact1026 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact437 : ¬(BaireSpace (sp19)) :=
  propLogic80 _ _ _ Shared02.fact1007 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact438 : T0Space (sp19) :=
  propLogic81 _ _ _ Shared00.fact413 Shared02.fact1029 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
private theorem fact439 : ¬(T1Space (sp49)) :=
  propLogic67 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact441 : ¬(T2Space (sp49)) :=
  propLogic67 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact442 : CompactSpace (sp49) :=
  propLogic76 _ _ _ Shared00.fact425 Shared03.fact518 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact443 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic70 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic67 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact445 : ¬(Finite (sp49)) :=
  propLogic67 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact446 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact993 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact447 : ¬(T1Space (sp24)) :=
  propLogic80 _ _ _ Shared02.fact996 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact448 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact982 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact449 : ¬(T2Space (sp24)) :=
  propLogic80 _ _ _ Shared02.fact997 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact450 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact978 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact998 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact452 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact991 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact453 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic79 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact454 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact455 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact456 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact457 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact458 : ¬(CompactSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact459 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact460 : ¬(PrespectralSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact461 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact966 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic79 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact463 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic80 _ _ _ Shared02.fact999 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact464 : ¬(Finite (sp24)) :=
  propLogic79 _ _ _ Shared01.fact658 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact465 : Countable (sp24) :=
  propLogic81 _ _ _ Shared02.fact785 Shared02.fact977 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact466 : FirstCountableTopology (sp24) :=
  propLogic81 _ _ _ Shared01.fact659 Shared02.fact981 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact467 : SecondCountableTopology (sp24) :=
  propLogic81 _ _ _ Shared01.fact663 Shared02.fact990 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact468 : ¬(BaireSpace (sp24)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact469 : T0Space (sp24) :=
  propLogic81 _ _ _ Shared02.fact807 Shared02.fact995 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))
private theorem fact470 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(T1Space (sp33)) :=
  propLogic67 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact472 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(T2Space (sp33)) :=
  propLogic67 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : TopologyByExample.DSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact379 Shared02.fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact475 : TopologyByExample.DSpace (sp33) :=
  propLogic76 _ _ _ fact474 Shared01.fact413 («conditional_rule.sum-d-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic67 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  have _h986 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h987 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact655 («conditional_rule.product-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact483 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic70 _ _ _ fact482 («conditional_rule.sum-core-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(CompactSpace (sp61)) :=
  have _h992 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h993 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact646 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact485 : ¬(CompactSpace (sp33)) :=
  propLogic70 _ _ _ fact484 («conditional_rule.sum-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(LocallyCompactSpace (sp61)) :=
  have _h998 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h999 : Nonempty ℚ := condition73
  propLogic66 _ _ _ Shared02.fact790 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact487 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic70 _ _ _ fact486 («conditional_rule.sum-locally-compact» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(PrespectralSpace (sp61)) :=
  have _h1004 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1005 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact647 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact489 : ¬(PrespectralSpace (sp33)) :=
  propLogic70 _ _ _ fact488 («conditional_rule.sum-compact-open-basis» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(TopologyByExample.CoherentSpace (sp61)) :=
  have _h1010 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1011 : Nonempty ℚ := condition73
  propLogic60 _ _ _ _ _ Shared03.fact372 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact491 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic70 _ _ _ fact490 («conditional_rule.sum-coherent» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  have _h1016 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1017 : Nonempty ℚ := condition73
  propLogic56 _ _ _ Shared03.fact385 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic70 _ _ _ fact492 («conditional_rule.sum-noetherian» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(Finite (sp33)) :=
  propLogic67 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : Countable (sp61) :=
  propLogic26 _ _ _ Shared03.fact378 Shared02.fact785 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact497 : Countable (sp33) :=
  propLogic76 _ _ _ fact496 Shared01.fact411 («conditional_rule.sum-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : FirstCountableTopology (sp61) :=
  propLogic26 _ _ _ Shared03.fact381 Shared01.fact659 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact499 : FirstCountableTopology (sp33) :=
  propLogic76 _ _ _ fact498 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : SecondCountableTopology (sp61) :=
  propLogic26 _ _ _ Shared03.fact389 Shared01.fact663 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact501 : SecondCountableTopology (sp33) :=
  propLogic76 _ _ _ fact500 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact502 : ¬(BaireSpace (sp33)) :=
  propLogic67 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact503 : T0Space (sp61) :=
  propLogic26 _ _ _ Shared03.fact391 Shared02.fact807 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact504 : T0Space (sp33) :=
  propLogic76 _ _ _ fact503 Shared01.fact424 («conditional_rule.sum-t0» (X := (sp61)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact505 : TopologyByExample.TDSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact805 Shared00.fact682 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(T1Space (sp45)) :=
  propLogic80 _ _ _ Shared00.fact685 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact675 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(T2Space (sp45)) :=
  propLogic80 _ _ _ Shared00.fact687 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : TopologyByExample.DSpace (sp45) :=
  propLogic81 _ _ _ Shared02.fact798 Shared00.fact671 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact688 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact681 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic80 _ _ _ Shared00.fact660 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact678 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact661 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact663 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact517 : ¬(CompactSpace (sp45)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact518 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact519 : ¬(PrespectralSpace (sp45)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact520 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact664 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact521 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact677 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact522 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact691 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact523 : ¬(Finite (sp45)) :=
  propLogic80 _ _ _ Shared00.fact672 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact524 : Countable (sp45) :=
  propLogic81 _ _ _ Shared02.fact785 Shared00.fact670 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact525 : FirstCountableTopology (sp45) :=
  propLogic81 _ _ _ Shared01.fact659 Shared00.fact673 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact526 : SecondCountableTopology (sp45) :=
  propLogic81 _ _ _ Shared01.fact663 Shared00.fact680 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact527 : ¬(BaireSpace (sp45)) :=
  propLogic80 _ _ _ Shared00.fact662 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact528 : T0Space (sp45) :=
  propLogic81 _ _ _ Shared02.fact807 Shared00.fact683 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact529 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic80 _ _ _ Shared02.fact992 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(T1Space (sp43)) :=
  propLogic80 _ _ _ Shared01.fact564 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact553 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(T2Space (sp43)) :=
  propLogic80 _ _ _ Shared01.fact566 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : TopologyByExample.DSpace (sp43) :=
  propLogic81 _ _ _ Shared02.fact798 Shared02.fact985 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic81 _ _ _ Shared01.fact665 Shared01.fact567 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : TopologyByExample.SoberSpace (sp43) :=
  propLogic81 _ _ _ Shared02.fact803 Shared01.fact561 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic80 _ _ _ Shared02.fact958 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact540 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : ¬(CompactSpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact542 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact543 : ¬(PrespectralSpace (sp43)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact544 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic80 _ _ _ Shared02.fact965 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact545 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact556 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic80 _ _ _ Shared01.fact570 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact547 : ¬(Finite (sp43)) :=
  propLogic80 _ _ _ Shared01.fact549 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact548 : Countable (sp43) :=
  propLogic81 _ _ _ Shared02.fact785 Shared02.fact976 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact549 : FirstCountableTopology (sp43) :=
  propLogic81 _ _ _ Shared01.fact659 Shared02.fact980 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact550 : SecondCountableTopology (sp43) :=
  propLogic81 _ _ _ Shared01.fact663 Shared02.fact989 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact551 : ¬(BaireSpace (sp43)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact552 : T0Space (sp43) :=
  propLogic81 _ _ _ Shared02.fact807 Shared02.fact994 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact553 : TopologyByExample.TDSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact392 Shared02.fact805 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact554 : ¬(T1Space (sp61)) :=
  have _h1141 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1142 : Nonempty ℚ := condition73
  propLogic56 _ _ _ Shared03.fact393 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact555 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1145 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1146 : Nonempty ℚ := condition73
  propLogic55 _ _ _ Shared03.fact383 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact556 : ¬(T2Space (sp61)) :=
  have _h1149 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1150 : Nonempty ℚ := condition73
  propLogic56 _ _ _ Shared03.fact394 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact557 : TopologyByExample.SoberSpace (sp61) :=
  propLogic26 _ _ _ Shared03.fact390 Shared02.fact803 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact558 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic4 _ _ fact557 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp61)))
private theorem fact559 : ¬(AlexandrovDiscrete (sp61)) :=
  have _h1157 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1158 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact634 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  have _h1161 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1162 : Nonempty ℚ := condition73
  propLogic63 _ _ _ _ _ Shared01.fact662 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp61)) :=
  have _h1165 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1166 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact636 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact562 : ¬(TopologyByExample.CSpace (sp61)) :=
  have _h1169 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1170 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact635 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact563 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h1173 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1174 : Nonempty ℚ := condition73
  propLogic56 _ _ _ Shared03.fact396 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact564 : ¬(Finite (sp61)) :=
  have _h1177 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1178 : Nonempty ℚ := condition73
  propLogic56 _ _ _ Shared03.fact380 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact565 : ¬(BaireSpace (sp61)) :=
  have _h1181 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h1182 : Nonempty ℚ := condition73
  propLogic62 _ _ _ _ _ _ _ Shared02.fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (ℚ)))
private theorem fact566 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic43 _ _ fact446 («conditional_rule.open-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition567 : Nonempty (sp24) := by
  have h1188 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h1188
  have h1187 : Nonempty (sp24) := inferInstance
  exact h1187
private theorem fact568 : ¬(T1Space (sp10)) :=
  have _h1189 : Nonempty (sp24) := condition567
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp24)))
private theorem fact569 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1192 : Nonempty (sp24) := condition567
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp24)))
private theorem fact570 : ¬(T2Space (sp10)) :=
  have _h1195 : Nonempty (sp24) := condition567
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp24)))
private theorem fact571 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic43 _ _ fact450 («conditional_rule.open-extension-d-space» (X := (sp24)))
private theorem fact572 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic43 _ _ fact451 («conditional_rule.open-extension-well-filtered» (X := (sp24)))
private theorem fact573 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic43 _ _ fact452 («conditional_rule.open-extension-sober» (X := (sp24)))
private theorem fact574 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic43 _ _ fact453 («conditional_rule.open-extension-alexandrov» (X := (sp24)))
private theorem fact575 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic43 _ _ fact454 («conditional_rule.open-extension-scott» (X := (sp24)))
private theorem fact576 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic43 _ _ fact455 («conditional_rule.open-extension-b-space» (X := (sp24)))
private theorem fact577 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic43 _ _ fact456 («conditional_rule.open-extension-c-space» (X := (sp24)))
private theorem fact578 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic43 _ _ fact457 («conditional_rule.open-extension-core-compact» (X := (sp24)))
private theorem fact579 : CompactSpace (sp10) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp24)))
private theorem fact580 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic43 _ _ fact459 («conditional_rule.open-extension-locally-compact» (X := (sp24)))
private theorem fact581 : ¬(PrespectralSpace (sp10)) :=
  propLogic43 _ _ fact460 («conditional_rule.open-extension-compact-open-basis» (X := (sp24)))
private theorem fact582 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic43 _ _ fact461 («conditional_rule.open-extension-coherent» (X := (sp24)))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic43 _ _ fact462 («conditional_rule.open-extension-noetherian» (X := (sp24)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1224 : Nonempty (sp24) := condition567
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact585 : ¬(Finite (sp10)) :=
  propLogic43 _ _ fact464 («conditional_rule.open-extension-finite» (X := (sp24)))
private theorem fact586 : Countable (sp10) :=
  propLogic45 _ _ fact465 («conditional_rule.open-extension-countable» (X := (sp24)))
private theorem fact587 : FirstCountableTopology (sp10) :=
  propLogic45 _ _ fact466 («conditional_rule.open-extension-first-countable» (X := (sp24)))
private theorem fact588 : SecondCountableTopology (sp10) :=
  propLogic45 _ _ fact467 («conditional_rule.open-extension-second-countable» (X := (sp24)))
private theorem fact589 : ¬(BaireSpace (sp10)) :=
  propLogic43 _ _ fact468 («conditional_rule.open-extension-baire» (X := (sp24)))
private theorem fact590 : T0Space (sp10) :=
  propLogic45 _ _ fact469 («conditional_rule.open-extension-t0» (X := (sp24)))
private theorem fact591 : TopologyByExample.TDSpace (sp51) :=
  propLogic45 _ _ fact553 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact592 : TopologyByExample.TDSpace (sp29) :=
  propLogic77 _ _ _ Shared03.fact539 fact591 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact593 : ¬(T1Space (sp29)) :=
  propLogic56 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact594 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact595 : ¬(T2Space (sp29)) :=
  propLogic56 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact596 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact597 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact598 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact599 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic43 _ _ fact559 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic61 _ _ _ fact599 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact601 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic43 _ _ fact560 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic61 _ _ _ fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic43 _ _ fact561 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact604 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic61 _ _ _ fact603 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact605 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic43 _ _ fact562 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic61 _ _ _ fact605 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact607 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic43 _ _ fact482 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact608 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic61 _ _ _ fact607 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact609 : CompactSpace (sp51) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact610 : CompactSpace (sp29) :=
  propLogic77 _ _ _ Shared03.fact518 fact609 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact611 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic43 _ _ fact486 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact612 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic61 _ _ _ fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact613 : ¬(PrespectralSpace (sp51)) :=
  propLogic43 _ _ fact488 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact614 : ¬(PrespectralSpace (sp29)) :=
  propLogic61 _ _ _ fact613 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact615 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  propLogic43 _ _ fact490 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact616 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic61 _ _ _ fact615 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact617 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic43 _ _ fact492 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic61 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic56 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact620 : ¬(Finite (sp29)) :=
  propLogic56 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact621 : Countable (sp51) :=
  propLogic45 _ _ fact496 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact622 : Countable (sp29) :=
  propLogic77 _ _ _ Shared03.fact526 fact621 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact623 : FirstCountableTopology (sp51) :=
  propLogic45 _ _ fact498 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact624 : FirstCountableTopology (sp29) :=
  propLogic77 _ _ _ Shared03.fact530 fact623 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact625 : SecondCountableTopology (sp51) :=
  propLogic45 _ _ fact500 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact626 : SecondCountableTopology (sp29) :=
  propLogic77 _ _ _ Shared03.fact535 fact625 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact627 : ¬(BaireSpace (sp29)) :=
  propLogic56 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact628 : T0Space (sp51) :=
  propLogic45 _ _ fact503 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact629 : T0Space (sp29) :=
  propLogic77 _ _ _ Shared03.fact538 fact628 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (sp51)))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic43 _ _ fact470 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition631 : Nonempty (sp61) := by
  have h1321 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  let : Nonempty TopologyByExample.PosetTwoZeros := h1321
  have h1322 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h1322
  have h1320 : Nonempty (sp61) := inferInstance
  exact h1320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition632 : Nonempty (sp33) := by
  have h1323 : Nonempty (sp61) := condition631
  let : Nonempty (sp61) := h1323
  have h1319 : Nonempty (sp33) := inferInstance
  exact h1319
private theorem fact633 : ¬(T1Space (sp13)) :=
  have _h1324 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact634 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1327 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact635 : ¬(T2Space (sp13)) :=
  have _h1330 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact636 : TopologyByExample.DSpace (sp13) :=
  propLogic45 _ _ fact475 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic43 _ _ fact476 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact638 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic43 _ _ fact477 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact639 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic43 _ _ fact478 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact640 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic43 _ _ fact479 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact641 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic43 _ _ fact480 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact642 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic43 _ _ fact481 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact643 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic43 _ _ fact483 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact644 : CompactSpace (sp13) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact645 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic43 _ _ fact487 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact646 : ¬(PrespectralSpace (sp13)) :=
  propLogic43 _ _ fact489 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact647 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic43 _ _ fact491 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact648 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic43 _ _ fact493 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact649 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1359 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact650 : ¬(Finite (sp13)) :=
  propLogic43 _ _ fact495 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact651 : Countable (sp13) :=
  propLogic45 _ _ fact497 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact652 : FirstCountableTopology (sp13) :=
  propLogic45 _ _ fact499 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact653 : SecondCountableTopology (sp13) :=
  propLogic45 _ _ fact501 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact654 : ¬(BaireSpace (sp13)) :=
  propLogic43 _ _ fact502 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact655 : T0Space (sp13) :=
  propLogic45 _ _ fact504 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact656 : TopologyByExample.TDSpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact493 fact591 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact657 : ¬(T1Space (sp51)) :=
  have _h1377 : Nonempty (sp61) := condition631
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact658 : ¬(T1Space (sp36)) :=
  propLogic61 _ _ _ fact657 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact659 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic56 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact660 : ¬(T2Space (sp36)) :=
  propLogic56 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact661 : TopologyByExample.DSpace (sp51) :=
  propLogic45 _ _ fact474 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact662 : TopologyByExample.DSpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact472 fact661 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact663 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact664 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact665 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic56 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact667 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact668 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact669 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic61 _ _ _ fact607 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact670 : CompactSpace (sp36) :=
  propLogic77 _ _ _ Shared03.fact458 fact609 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact671 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic61 _ _ _ fact611 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact672 : ¬(PrespectralSpace (sp36)) :=
  propLogic61 _ _ _ fact613 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact673 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic61 _ _ _ fact615 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact674 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic61 _ _ _ fact617 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact675 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic56 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact676 : ¬(Finite (sp36)) :=
  propLogic56 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact677 : Countable (sp36) :=
  propLogic77 _ _ _ Shared03.fact449 fact621 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact678 : FirstCountableTopology (sp36) :=
  propLogic77 _ _ _ Shared03.fact478 fact623 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact679 : SecondCountableTopology (sp36) :=
  propLogic77 _ _ _ Shared03.fact477 fact625 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact680 : ¬(BaireSpace (sp36)) :=
  propLogic56 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact681 : T0Space (sp36) :=
  propLogic77 _ _ _ Shared03.fact496 fact628 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp51)))
private theorem fact682 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic43 _ _ fact529 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition683 : Nonempty (sp43) := by
  have h1430 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h1430
  have h1429 : Nonempty (sp43) := inferInstance
  exact h1429
private theorem fact684 : ¬(T1Space (sp25)) :=
  have _h1431 : Nonempty (sp43) := condition683
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact685 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h1434 : Nonempty (sp43) := condition683
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact686 : ¬(T2Space (sp25)) :=
  have _h1437 : Nonempty (sp43) := condition683
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact687 : TopologyByExample.DSpace (sp25) :=
  propLogic45 _ _ fact533 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact688 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic45 _ _ fact534 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact689 : TopologyByExample.SoberSpace (sp25) :=
  propLogic45 _ _ fact535 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact690 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic43 _ _ fact536 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact691 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic43 _ _ fact537 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact692 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic43 _ _ fact538 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact693 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic43 _ _ fact539 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact694 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic43 _ _ fact540 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact695 : CompactSpace (sp25) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact696 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic43 _ _ fact542 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact697 : ¬(PrespectralSpace (sp25)) :=
  propLogic43 _ _ fact543 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact698 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic43 _ _ fact544 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact699 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic43 _ _ fact545 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact700 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h1466 : Nonempty (sp43) := condition683
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact701 : ¬(Finite (sp25)) :=
  propLogic43 _ _ fact547 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact702 : Countable (sp25) :=
  propLogic45 _ _ fact548 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact703 : FirstCountableTopology (sp25) :=
  propLogic45 _ _ fact549 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact704 : SecondCountableTopology (sp25) :=
  propLogic45 _ _ fact550 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact705 : ¬(BaireSpace (sp25)) :=
  propLogic43 _ _ fact551 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact706 : T0Space (sp25) :=
  propLogic45 _ _ fact552 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact707 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1481 : Nonempty (sp61) := condition631
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact708 : ¬(T2Space (sp51)) :=
  have _h1484 : Nonempty (sp61) := condition631
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact709 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic45 _ _ fact558 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact710 : TopologyByExample.SoberSpace (sp51) :=
  propLogic45 _ _ fact557 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact711 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1491 : Nonempty (sp61) := condition631
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact712 : ¬(Finite (sp51)) :=
  propLogic43 _ _ fact564 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact713 : ¬(BaireSpace (sp51)) :=
  propLogic43 _ _ fact565 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact714 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact898 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact715 : ¬(T1Space (sp42)) :=
  propLogic80 _ _ _ Shared01.fact900 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact716 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact891 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact717 : ¬(T2Space (sp42)) :=
  propLogic80 _ _ _ Shared01.fact901 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact718 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact889 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact719 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact902 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact720 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact897 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact721 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic79 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact722 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact723 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact724 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact725 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact726 : ¬(CompactSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact727 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact728 : ¬(PrespectralSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact729 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic81 _ _ _ Shared01.fact645 Shared01.fact883 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact730 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic79 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact731 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic80 _ _ _ Shared01.fact903 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact732 : ¬(Finite (sp42)) :=
  propLogic79 _ _ _ Shared01.fact658 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact733 : Countable (sp42) :=
  propLogic81 _ _ _ Shared02.fact785 Shared01.fact888 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact734 : FirstCountableTopology (sp42) :=
  propLogic81 _ _ _ Shared01.fact659 Shared01.fact890 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact735 : SecondCountableTopology (sp42) :=
  propLogic81 _ _ _ Shared01.fact663 Shared01.fact896 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact736 : ¬(BaireSpace (sp42)) :=
  propLogic79 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact737 : T0Space (sp42) :=
  propLogic81 _ _ _ Shared02.fact807 Shared01.fact899 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))
private theorem fact738 : TopologyByExample.TDSpace (sp62) :=
  propLogic76 _ _ _ Shared02.fact805 Shared03.fact539 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : ¬(T1Space (sp62)) :=
  propLogic67 _ _ _ Shared03.fact698 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic67 _ _ _ Shared03.fact687 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact741 : ¬(T2Space (sp62)) :=
  propLogic67 _ _ _ Shared03.fact700 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic67 _ _ _ Shared03.fact528 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact743 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic67 _ _ _ Shared03.fact692 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact744 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic67 _ _ _ Shared03.fact693 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic70 _ _ _ Shared01.fact634 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact746 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact747 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : ¬(CompactSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact751 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact752 : ¬(PrespectralSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact753 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic76 _ _ _ Shared01.fact645 Shared02.fact284 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact754 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact755 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic67 _ _ _ Shared02.fact303 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : ¬(Finite (sp62)) :=
  propLogic67 _ _ _ Shared03.fact686 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : Countable (sp62) :=
  propLogic76 _ _ _ Shared02.fact785 Shared03.fact526 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact758 : FirstCountableTopology (sp62) :=
  propLogic76 _ _ _ Shared01.fact659 Shared03.fact530 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact759 : SecondCountableTopology (sp62) :=
  propLogic76 _ _ _ Shared01.fact663 Shared03.fact535 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact760 : ¬(BaireSpace (sp62)) :=
  propLogic67 _ _ _ Shared03.fact663 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact761 : T0Space (sp62) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact538 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact762 : ¬(TopologyByExample.TDSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact423 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact763 : ¬(T1Space (sp53)) :=
  propLogic80 _ _ _ Shared01.fact426 («conditional_rule.sum-t1» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact764 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact418 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact765 : ¬(T2Space (sp53)) :=
  propLogic80 _ _ _ Shared01.fact427 («conditional_rule.sum-t2» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact766 : TopologyByExample.DSpace (sp53) :=
  propLogic81 _ _ _ Shared02.fact798 Shared01.fact413 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact767 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact428 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact768 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact422 («conditional_rule.sum-sober» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact769 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic80 _ _ _ Shared01.fact402 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact770 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact420 («conditional_rule.sum-scott» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact771 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact403 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact772 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact405 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact773 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic79 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact774 : ¬(CompactSpace (sp53)) :=
  propLogic79 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact775 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic79 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact776 : ¬(PrespectralSpace (sp53)) :=
  propLogic79 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact777 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic81 _ _ _ Shared01.fact645 Shared01.fact407 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact778 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic79 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact779 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact429 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact780 : ¬(Finite (sp53)) :=
  propLogic80 _ _ _ Shared01.fact414 («conditional_rule.sum-finite» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact781 : Countable (sp53) :=
  propLogic81 _ _ _ Shared02.fact785 Shared01.fact411 («conditional_rule.sum-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact782 : FirstCountableTopology (sp53) :=
  propLogic81 _ _ _ Shared01.fact659 Shared01.fact417 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact783 : SecondCountableTopology (sp53) :=
  propLogic81 _ _ _ Shared01.fact663 Shared01.fact421 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact784 : ¬(BaireSpace (sp53)) :=
  propLogic80 _ _ _ Shared01.fact404 («conditional_rule.sum-baire» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact785 : T0Space (sp53) :=
  propLogic81 _ _ _ Shared02.fact807 Shared01.fact424 («conditional_rule.sum-t0» (X := (ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact786 : TopologyByExample.TDSpace (sp56) :=
  propLogic76 _ _ _ Shared02.fact805 Shared00.fact355 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact787 : ¬(T1Space (sp56)) :=
  propLogic67 _ _ _ Shared00.fact358 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact788 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact348 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact789 : ¬(T2Space (sp56)) :=
  propLogic67 _ _ _ Shared00.fact359 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact790 : TopologyByExample.DSpace (sp56) :=
  propLogic76 _ _ _ Shared02.fact798 Shared00.fact340 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact791 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact360 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact792 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact354 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact793 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic67 _ _ _ Shared00.fact316 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact794 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact352 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact795 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact323 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact796 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact330 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact797 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact798 : ¬(CompactSpace (sp56)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact799 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact800 : ¬(PrespectralSpace (sp56)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact801 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic76 _ _ _ Shared01.fact645 Shared00.fact333 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact802 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact803 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact361 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact804 : ¬(Finite (sp56)) :=
  propLogic67 _ _ _ Shared00.fact344 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact805 : Countable (sp56) :=
  propLogic76 _ _ _ Shared02.fact785 Shared00.fact339 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact806 : FirstCountableTopology (sp56) :=
  propLogic76 _ _ _ Shared01.fact659 Shared00.fact347 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact807 : SecondCountableTopology (sp56) :=
  propLogic76 _ _ _ Shared01.fact663 Shared00.fact353 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact808 : ¬(BaireSpace (sp56)) :=
  propLogic67 _ _ _ Shared00.fact329 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact809 : T0Space (sp56) :=
  propLogic76 _ _ _ Shared02.fact807 Shared00.fact357 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact810 : TopologyByExample.TDSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact805 Shared03.fact493 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact811 : T1Space (sp66) :=
  propLogic76 _ _ _ Shared02.fact797 Shared03.fact450 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact812 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact559 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact813 : ¬(T2Space (sp66)) :=
  propLogic67 _ _ _ Shared02.fact571 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact814 : TopologyByExample.DSpace (sp66) :=
  propLogic76 _ _ _ Shared02.fact798 Shared03.fact472 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact815 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact490 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact816 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact491 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact817 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic67 _ _ _ Shared03.fact507 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact818 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact533 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact819 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact511 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact820 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact510 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact821 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact822 : ¬(CompactSpace (sp66)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(PrespectralSpace (sp66)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic76 _ _ _ Shared01.fact645 Shared01.fact67 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic67 _ _ _ Shared02.fact575 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(Finite (sp66)) :=
  propLogic67 _ _ _ Shared02.fact556 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : Countable (sp66) :=
  propLogic76 _ _ _ Shared02.fact785 Shared03.fact449 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : FirstCountableTopology (sp66) :=
  propLogic76 _ _ _ Shared01.fact659 Shared03.fact478 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : SecondCountableTopology (sp66) :=
  propLogic76 _ _ _ Shared01.fact663 Shared03.fact477 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(BaireSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact453 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : T0Space (sp66) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact496 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic67 _ _ _ Shared03.fact398 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact835 : ¬(T1Space (sp59)) :=
  propLogic67 _ _ _ Shared03.fact828 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic67 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact837 : ¬(T2Space (sp59)) :=
  propLogic67 _ _ _ Shared03.fact830 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact838 : TopologyByExample.DSpace (sp59) :=
  propLogic76 _ _ _ Shared02.fact798 Shared03.fact407 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact839 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic76 _ _ _ Shared01.fact665 Shared03.fact409 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact840 : TopologyByExample.SoberSpace (sp59) :=
  propLogic76 _ _ _ Shared02.fact803 Shared03.fact408 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact841 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic67 _ _ _ Shared03.fact399 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact662 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact636 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact635 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact845 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact655 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact846 : ¬(CompactSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact646 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact847 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic70 _ _ _ Shared02.fact790 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact848 : ¬(PrespectralSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact647 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact849 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic76 _ _ _ Shared01.fact645 Shared03.fact806 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic70 _ _ _ Shared01.fact660 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic67 _ _ _ Shared03.fact834 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact852 : ¬(Finite (sp59)) :=
  propLogic67 _ _ _ Shared03.fact817 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact853 : Countable (sp59) :=
  propLogic76 _ _ _ Shared02.fact785 Shared03.fact424 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact854 : FirstCountableTopology (sp59) :=
  propLogic76 _ _ _ Shared01.fact659 Shared03.fact426 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact855 : SecondCountableTopology (sp59) :=
  propLogic76 _ _ _ Shared01.fact663 Shared03.fact425 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact856 : ¬(BaireSpace (sp59)) :=
  propLogic70 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact857 : T0Space (sp59) :=
  propLogic76 _ _ _ Shared02.fact807 Shared03.fact397 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact858 : T0Space TopologyByExample.Pseudocircle := inferInstance
private theorem fact859 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
private theorem fact860 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic5 _ _ _ fact858 fact859 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
private theorem fact861 : TopologyByExample.TDSpace (sp63) :=
  propLogic26 _ _ _ fact860 Shared02.fact805 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact862 : Finite TopologyByExample.Pseudocircle := inferInstance
private theorem fact863 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic21 _ _ _ fact862 fact858 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact864 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
private theorem fact865 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
private theorem fact866 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic1 _ _ fact865 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact867 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic11 _ _ _ fact864 fact866 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
private theorem fact868 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact863 fact867 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition869 : Nonempty TopologyByExample.Pseudocircle := by
  have h1798 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h1798
private theorem fact870 : ¬(T1Space (sp63)) :=
  have _h1799 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1800 : Nonempty ℚ := condition73
  propLogic56 _ _ _ fact868 («conditional_rule.product-t1» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact871 : TopologyByExample.BSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact872 : PrespectralSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Pseudocircle)))
private theorem fact873 : ¬(PreirreducibleSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_preirreducibleSpace
private theorem fact874 : ¬(IndiscreteTopology TopologyByExample.Pseudocircle) :=
  propLogic1 _ _ fact873 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Pseudocircle)))
private theorem fact875 : ¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle) :=
  propLogic11 _ _ _ fact864 fact874 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Pseudocircle)))
private theorem fact876 : ¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle) :=
  propLogic47 _ _ _ fact872 fact875 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Pseudocircle)))
private theorem fact877 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1813 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1814 : Nonempty ℚ := condition73
  propLogic55 _ _ _ fact876 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact878 : CompactSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact862 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact879 : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
private theorem fact880 : ¬(T2Space TopologyByExample.Pseudocircle) :=
  propLogic11 _ _ _ fact878 fact879 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.Pseudocircle)))
private theorem fact881 : ¬(T2Space (sp63)) :=
  have _h1821 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1822 : Nonempty ℚ := condition73
  propLogic56 _ _ _ fact880 («conditional_rule.product-t2» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact882 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic21 _ _ _ fact862 fact858 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
private theorem fact883 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact882 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
private theorem fact884 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic26 _ _ _ fact858 fact883 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact885 : TopologyByExample.DSpace (sp63) :=
  propLogic26 _ _ _ fact884 Shared02.fact798 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact886 : TopologyByExample.WellFilteredSpace (sp63) :=
  have _h1833 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1834 : Nonempty ℚ := condition73
  propLogic121 _ _ _ _ _ fact862 Shared01.fact665 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact887 : TopologyByExample.SoberSpace (sp63) :=
  propLogic26 _ _ _ fact882 Shared02.fact803 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact888 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1839 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1840 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact634 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact889 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1843 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1844 : Nonempty ℚ := condition73
  propLogic63 _ _ _ _ _ Shared01.fact662 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact890 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1847 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1848 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact636 («conditional_rule.product-b-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact891 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1851 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1852 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact635 («conditional_rule.product-c-space» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact892 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1855 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1856 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact655 («conditional_rule.product-core-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact893 : ¬(CompactSpace (sp63)) :=
  have _h1859 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1860 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact646 («conditional_rule.product-compact» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact894 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1863 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1864 : Nonempty ℚ := condition73
  propLogic66 _ _ _ Shared02.fact790 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact895 : ¬(PrespectralSpace (sp63)) :=
  have _h1867 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1868 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact647 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact896 : TopologyByExample.CoherentSpace (sp63) :=
  have _h1871 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1872 : Nonempty ℚ := condition73
  propLogic122 _ _ _ _ _ fact862 Shared01.fact645 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact897 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1875 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1876 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact660 («conditional_rule.product-noetherian» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact898 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1879 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1880 : Nonempty ℚ := condition73
  propLogic56 _ _ _ fact875 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact899 : ¬(Finite (sp63)) :=
  have _h1883 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1884 : Nonempty ℚ := condition73
  propLogic61 _ _ _ Shared01.fact658 («conditional_rule.product-finite» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact900 : Countable TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact862 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact901 : Countable (sp63) :=
  propLogic26 _ _ _ fact900 Shared02.fact785 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact902 : FirstCountableTopology TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact903 : FirstCountableTopology (sp63) :=
  propLogic26 _ _ _ fact902 Shared01.fact659 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact904 : SecondCountableTopology TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Pseudocircle)))
private theorem fact905 : SecondCountableTopology (sp63) :=
  propLogic26 _ _ _ fact904 Shared01.fact663 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact906 : ¬(BaireSpace (sp63)) :=
  have _h1899 : Nonempty TopologyByExample.Pseudocircle := condition869
  have _h1900 : Nonempty ℚ := condition73
  propLogic62 _ _ _ _ _ _ _ Shared02.fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact907 : T0Space (sp63) :=
  propLogic26 _ _ _ fact858 Shared02.fact807 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Pseudocircle)) (Y := (ℚ)))
private theorem fact908 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h1905 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (ℚ)))
private theorem fact909 : ¬(T2Space (sp65)) :=
  have _h1908 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
private theorem fact910 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h1911 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact911 : ¬(Finite (sp65)) :=
  propLogic38 _ _ Shared01.fact658 («conditional_rule.open-extension-finite» (X := (ℚ)))
private theorem fact912 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
private theorem fact913 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic67 _ _ _ fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact914 : ¬(T1Space (sp39)) :=
  propLogic70 _ _ _ Shared00.fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact915 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic70 _ _ _ Shared00.fact102 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact916 : ¬(T2Space (sp39)) :=
  propLogic70 _ _ _ Shared00.fact124 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact917 : T0Space (PrimeSpectrum ℤ) := inferInstance
private theorem fact918 : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
private theorem fact919 : TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ) :=
  propLogic4 _ _ fact918 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (PrimeSpectrum ℤ)))
private theorem fact920 : TopologyByExample.DSpace (PrimeSpectrum ℤ) :=
  propLogic26 _ _ _ fact917 fact919 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (PrimeSpectrum ℤ)))
private theorem fact921 : TopologyByExample.DSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact90 fact920 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact922 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact128 fact919 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact923 : TopologyByExample.SoberSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact114 fact918 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact924 : ¬(AlexandrovDiscrete (PrimeSpectrum ℤ)) :=
  propLogic9 _ _ _ fact917 fact912 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (PrimeSpectrum ℤ)))
private theorem fact925 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic67 _ _ _ fact924 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact926 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic67 _ _ _ fact926 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact928 : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
private theorem fact929 : ¬(TopologyByExample.BSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (PrimeSpectrum ℤ)))
private theorem fact930 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic67 _ _ _ fact929 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact931 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic67 _ _ _ fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact932 : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) := TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
private theorem fact933 : PrespectralSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact932 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (PrimeSpectrum ℤ)))
private theorem fact934 : LocallyCompactSpace (PrimeSpectrum ℤ) :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact935 : TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact934 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (PrimeSpectrum ℤ)))
private theorem fact936 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact87 fact935 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact937 : CompactSpace (PrimeSpectrum ℤ) := inferInstance
private theorem fact938 : CompactSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact78 fact937 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact939 : LocallyCompactSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact103 fact934 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact940 : PrespectralSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact82 fact933 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact941 : TopologyByExample.CoherentSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact932 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (PrimeSpectrum ℤ)))
private theorem fact942 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact75 fact941 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact943 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic70 _ _ _ Shared00.fact91 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact944 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic70 _ _ _ Shared00.fact135 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact945 : ¬(Finite (sp39)) :=
  propLogic70 _ _ _ Shared00.fact92 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact946 : ¬(Countable (sp39)) :=
  propLogic70 _ _ _ Shared00.fact89 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact947 : SecondCountableTopology (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.secondCountableTopology
private theorem fact948 : FirstCountableTopology (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact947 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (PrimeSpectrum ℤ)))
private theorem fact949 : FirstCountableTopology (sp39) :=
  propLogic76 _ _ _ Shared00.fact97 fact948 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact950 : ¬(SecondCountableTopology (sp39)) :=
  propLogic70 _ _ _ Shared00.fact109 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact951 : BaireSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.baireSpace
private theorem fact952 : BaireSpace (sp39) :=
  propLogic76 _ _ _ Shared00.fact71 fact951 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact953 : T0Space (sp39) :=
  propLogic76 _ _ _ Shared00.fact121 fact917 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (PrimeSpectrum ℤ)))
private theorem fact954 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic43 _ _ fact0 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact955 : ¬(T1Space (sp17)) :=
  have _h1984 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact956 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1987 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact957 : ¬(T2Space (sp17)) :=
  have _h1990 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact958 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic43 _ _ fact4 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact959 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic43 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact960 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic43 _ _ fact6 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact961 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic95 _ _ fact7 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact962 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic96 _ _ _ fact8 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact963 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic43 _ _ fact9 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact964 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic43 _ _ fact10 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact965 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic43 _ _ fact11 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact966 : ¬(CompactSpace (sp17)) :=
  propLogic43 _ _ fact12 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact967 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic43 _ _ fact13 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact968 : ¬(PrespectralSpace (sp17)) :=
  propLogic43 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact969 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic43 _ _ fact15 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact970 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic43 _ _ fact16 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact971 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2019 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact972 : ¬(Finite (sp17)) :=
  propLogic43 _ _ fact18 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact973 : ¬(Countable (sp17)) :=
  propLogic43 _ _ fact19 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact974 : FirstCountableTopology (sp17) :=
  propLogic45 _ _ fact20 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact975 : SecondCountableTopology (sp17) :=
  propLogic45 _ _ fact21 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact976 : BaireSpace (sp17) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact977 : T0Space (sp17) :=
  propLogic45 _ _ fact23 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact978 : TopologyByExample.TDSpace (sp31) :=
  propLogic45 _ _ fact48 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition979 : Nonempty (sp52) := by
  have h2037 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h2037
  have h2036 : Nonempty (sp52) := inferInstance
  exact h2036
private theorem fact980 : ¬(T1Space (sp31)) :=
  have _h2038 : Nonempty (sp52) := condition979
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2041 : Nonempty (sp52) := condition979
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact982 : ¬(T2Space (sp31)) :=
  have _h2044 : Nonempty (sp52) := condition979
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact983 : TopologyByExample.DSpace (sp31) :=
  propLogic45 _ _ fact52 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact984 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic43 _ _ fact53 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact985 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic43 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact986 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic95 _ _ fact55 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic96 _ _ _ fact56 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic43 _ _ fact57 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic43 _ _ fact58 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact990 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic43 _ _ fact59 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact991 : ¬(CompactSpace (sp31)) :=
  propLogic43 _ _ fact60 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact992 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic43 _ _ fact61 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact993 : ¬(PrespectralSpace (sp31)) :=
  propLogic43 _ _ fact62 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact994 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic43 _ _ fact63 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact995 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic43 _ _ fact64 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2073 : Nonempty (sp52) := condition979
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact997 : ¬(Finite (sp31)) :=
  propLogic43 _ _ fact66 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact998 : ¬(Countable (sp31)) :=
  propLogic43 _ _ fact67 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact999 : FirstCountableTopology (sp31) :=
  propLogic45 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1000 : SecondCountableTopology (sp31) :=
  propLogic45 _ _ fact69 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1001 : BaireSpace (sp31) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1002 : T0Space (sp31) :=
  propLogic45 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1003 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic38 _ _ fact72 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1004 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic38 _ _ fact78 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1005 : ¬(T1Space (sp9)) :=
  propLogic1 _ _ fact1004 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp9)))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic38 _ _ fact89 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1007 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp9)))
private theorem fact1008 : TopologyByExample.PathPreconnectedSpace (sp9) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1009 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2102 : Nonempty (sp38) := condition74
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1010 : ¬(TopologyByExample.ArcConnectedSpace (sp9)) :=
  propLogic40 _ _ fact1009 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1011 : ¬(T2Space (sp9)) :=
  propLogic19 _ _ _ fact1008 fact1010 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp9)))
private theorem fact1012 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic38 _ _ fact79 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1013 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic38 _ _ fact80 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1014 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic40 _ _ fact81 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1015 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic97 _ _ _ fact82 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1016 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic38 _ _ fact83 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1017 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic38 _ _ fact84 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1018 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic38 _ _ fact85 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1019 : CompactSpace (sp9) :=
  propLogic37 _ _ fact86 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1020 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic38 _ _ fact87 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1021 : ¬(PrespectralSpace (sp9)) :=
  propLogic38 _ _ fact88 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic38 _ _ fact90 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1023 : PreconnectedSpace (sp9) :=
  propLogic3 _ _ fact1008 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp9)))
private theorem fact1024 : ¬(IndiscreteTopology (sp9)) :=
  propLogic0 _ _ fact1022 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp9)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic11 _ _ _ fact1023 fact1024 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp9)))
private theorem fact1026 : ¬(Finite (sp9)) :=
  propLogic38 _ _ fact92 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1027 : ¬(Countable (sp9)) :=
  propLogic38 _ _ fact93 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1028 : FirstCountableTopology (sp9) :=
  propLogic37 _ _ fact94 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1029 : SecondCountableTopology (sp9) :=
  propLogic37 _ _ fact95 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1030 : BaireSpace (sp9) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1031 : T0Space (sp9) :=
  propLogic37 _ _ fact97 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact798 («conditional_rule.sum-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1033 : ¬(T1Space (sp0)) :=
  propLogic56 _ _ _ Shared03.fact800 («conditional_rule.sum-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact792 («conditional_rule.sum-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1035 : ¬(T2Space (sp0)) :=
  propLogic56 _ _ _ Shared03.fact801 («conditional_rule.sum-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1036 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic70 _ _ _ Shared03.fact812 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1037 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic61 _ _ _ fact1036 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1038 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic70 _ _ _ Shared03.fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1039 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic61 _ _ _ fact1038 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1040 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic70 _ _ _ Shared03.fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1041 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic61 _ _ _ fact1040 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic56 _ _ _ Shared03.fact774 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1043 : TopologyByExample.ScottTopologySpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact853 fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1044 : TopologyByExample.ScottTopologySpace (sp0) :=
  propLogic77 _ _ _ Shared03.fact796 fact1043 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1045 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact777 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1046 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact780 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1047 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact842 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1048 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic77 _ _ _ Shared03.fact787 fact1047 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1049 : ¬(CompactSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact781 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1050 : LocallyCompactSpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact841 fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1051 : LocallyCompactSpace (sp0) :=
  propLogic77 _ _ _ Shared03.fact793 fact1050 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1052 : PrespectralSpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact839 fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1053 : PrespectralSpace (sp0) :=
  propLogic77 _ _ _ Shared03.fact784 fact1052 («conditional_rule.sum-compact-open-basis» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1054 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic67 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1055 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic61 _ _ _ fact1054 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact794 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic56 _ _ _ Shared03.fact802 («conditional_rule.sum-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1058 : ¬(Finite (sp0)) :=
  propLogic56 _ _ _ Shared03.fact788 («conditional_rule.sum-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1059 : ¬(Countable (sp23)) :=
  propLogic67 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1060 : ¬(Countable (sp0)) :=
  propLogic61 _ _ _ fact1059 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1061 : FirstCountableTopology (sp23) :=
  propLogic76 _ _ _ Shared03.fact815 fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1062 : FirstCountableTopology (sp0) :=
  propLogic77 _ _ _ Shared03.fact791 fact1061 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1063 : SecondCountableTopology (sp23) :=
  propLogic76 _ _ _ Shared03.fact820 fact143 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1064 : SecondCountableTopology (sp0) :=
  propLogic77 _ _ _ Shared03.fact797 fact1063 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1065 : BaireSpace (sp48) :=
  have _h2215 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2216 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic59 _ _ _ _ _ _ _ Shared03.fact370 Shared00.fact419 Shared00.fact422 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1066 : BaireSpace (sp23) :=
  propLogic76 _ _ _ Shared03.fact804 fact1065 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1067 : BaireSpace (sp0) :=
  propLogic77 _ _ _ Shared03.fact779 fact1066 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1068 : T0Space (sp23) :=
  propLogic76 _ _ _ Shared03.fact822 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1069 : T0Space (sp0) :=
  propLogic77 _ _ _ Shared03.fact799 fact1068 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := (sp23)))
private theorem fact1070 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic67 _ _ _ fact101 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1071 : ¬(T1Space (sp6)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1072 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1073 : ¬(T2Space (sp6)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1074 : TopologyByExample.DSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact993 fact113 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1075 : TopologyByExample.DSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact87 fact1074 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1076 : TopologyByExample.SoberSpace (sp48) :=
  propLogic26 _ _ _ Shared03.fact390 Shared00.fact421 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1077 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1076 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1078 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact1000 fact1077 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1079 : TopologyByExample.WellFilteredSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact107 fact1078 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1080 : TopologyByExample.SoberSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact996 fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1081 : TopologyByExample.SoberSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact100 fact1080 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1082 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic67 _ _ _ fact110 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1083 : TopologyByExample.ScottTopologySpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact98 fact115 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1084 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic67 _ _ _ fact117 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1085 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic67 _ _ _ fact119 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1086 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact85 fact122 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1087 : ¬(CompactSpace (sp6)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1088 : LocallyCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact84 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1089 : PrespectralSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact82 fact129 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1090 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic67 _ _ _ fact132 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1091 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1092 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1093 : ¬(Finite (sp6)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1094 : ¬(Countable (sp6)) :=
  propLogic67 _ _ _ fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1095 : FirstCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact89 fact141 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1096 : SecondCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact99 fact144 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1097 : BaireSpace (sp20) :=
  propLogic81 _ _ _ Shared03.fact778 fact1065 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1098 : BaireSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact75 fact1097 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1099 : T0Space (sp6) :=
  propLogic76 _ _ _ Shared03.fact102 fact148 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp20)))
private theorem fact1100 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic67 _ _ _ fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1101 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic67 _ _ _ fact1100 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1102 : ¬(T1Space (sp8)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1103 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1104 : ¬(T2Space (sp8)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1105 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic67 _ _ _ fact1036 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1106 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic67 _ _ _ fact1038 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1107 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic67 _ _ _ fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1108 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic67 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1109 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic67 _ _ _ fact1108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1110 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact98 fact1043 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1111 : TopologyByExample.BSpace (sp23) :=
  propLogic76 _ _ _ Shared02.fact905 fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1112 : TopologyByExample.BSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact73 fact1111 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1113 : TopologyByExample.CSpace (sp23) :=
  propLogic76 _ _ _ Shared02.fact920 fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1114 : TopologyByExample.CSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact77 fact1113 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1115 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact85 fact1047 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1116 : ¬(CompactSpace (sp8)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1117 : LocallyCompactSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact84 fact1050 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1118 : PrespectralSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact82 fact1052 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1119 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic67 _ _ _ fact1054 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1121 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1122 : ¬(Finite (sp8)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1123 : ¬(Countable (sp8)) :=
  propLogic67 _ _ _ fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1124 : FirstCountableTopology (sp8) :=
  propLogic76 _ _ _ Shared03.fact89 fact1061 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1125 : SecondCountableTopology (sp8) :=
  propLogic76 _ _ _ Shared03.fact99 fact1063 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1126 : BaireSpace (sp8) :=
  propLogic76 _ _ _ Shared03.fact75 fact1066 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1127 : T0Space (sp8) :=
  propLogic76 _ _ _ Shared03.fact102 fact1068 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp23)))
private theorem fact1128 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic67 _ _ _ fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1129 : ¬(T1Space (sp26)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1130 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1131 : ¬(T2Space (sp26)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1132 : TopologyByExample.DSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact87 fact113 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1133 : TopologyByExample.WellFilteredSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact107 fact1077 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1134 : TopologyByExample.SoberSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact100 fact1076 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1135 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic67 _ _ _ fact109 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1136 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact98 fact114 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1137 : TopologyByExample.BSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact73 fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1138 : TopologyByExample.CSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact77 fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1139 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact85 fact121 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1140 : ¬(CompactSpace (sp26)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1141 : LocallyCompactSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact84 fact125 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1142 : PrespectralSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact82 fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic67 _ _ _ fact131 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1144 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1145 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1146 : ¬(Finite (sp26)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1147 : ¬(Countable (sp26)) :=
  propLogic67 _ _ _ fact137 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1148 : FirstCountableTopology (sp26) :=
  propLogic76 _ _ _ Shared03.fact89 fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1149 : SecondCountableTopology (sp26) :=
  propLogic76 _ _ _ Shared03.fact99 fact143 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1150 : BaireSpace (sp26) :=
  propLogic76 _ _ _ Shared03.fact75 fact1065 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1151 : T0Space (sp26) :=
  propLogic76 _ _ _ Shared03.fact102 fact147 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp48)))
private theorem fact1152 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic80 _ _ _ fact1100 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1153 : ¬(T1Space (sp23)) :=
  propLogic70 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1154 : ¬(T1Space (sp4)) :=
  propLogic80 _ _ _ fact1153 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1155 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic70 _ _ _ Shared03.fact849 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1156 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic80 _ _ _ fact1155 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1157 : ¬(T2Space (sp23)) :=
  propLogic70 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1158 : ¬(T2Space (sp4)) :=
  propLogic80 _ _ _ fact1157 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1159 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic80 _ _ _ fact1036 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic80 _ _ _ fact1038 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1161 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic80 _ _ _ fact1040 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1162 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic80 _ _ _ fact1108 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1163 : TopologyByExample.ScottTopologySpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact795 fact1043 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1164 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic79 _ _ _ Shared03.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1165 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic79 _ _ _ Shared03.fact775 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1166 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact786 fact1047 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1167 : CompactSpace (sp23) :=
  propLogic76 _ _ _ Shared01.fact177 fact204 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1168 : CompactSpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact992 fact1167 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1169 : LocallyCompactSpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact785 fact1050 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1170 : PrespectralSpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact783 fact1052 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic80 _ _ _ fact1054 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic67 _ _ _ fact210 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic80 _ _ _ fact1172 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic70 _ _ _ Shared03.fact864 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1175 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic80 _ _ _ fact1174 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1176 : ¬(Finite (sp23)) :=
  propLogic70 _ _ _ Shared03.fact846 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (sp48)))
private theorem fact1177 : ¬(Finite (sp4)) :=
  propLogic80 _ _ _ fact1176 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1178 : ¬(Countable (sp4)) :=
  propLogic80 _ _ _ fact1059 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1179 : FirstCountableTopology (sp4) :=
  propLogic81 _ _ _ Shared03.fact790 fact1061 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1180 : SecondCountableTopology (sp4) :=
  propLogic81 _ _ _ Shared03.fact789 fact1063 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1181 : BaireSpace (sp4) :=
  propLogic81 _ _ _ Shared03.fact778 fact1066 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1182 : T0Space (sp4) :=
  propLogic81 _ _ _ Shared03.fact771 fact1068 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp23)))
private theorem fact1183 : ¬(T1Space (sp48)) :=
  have _h2452 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2453 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic56 _ _ _ Shared03.fact393 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1184 : ¬(T1Space (sp20)) :=
  propLogic80 _ _ _ fact1183 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2458 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2459 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic55 _ _ _ Shared03.fact383 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1186 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic80 _ _ _ fact1185 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1187 : ¬(T2Space (sp48)) :=
  have _h2464 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2465 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic56 _ _ _ Shared03.fact394 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1188 : ¬(T2Space (sp20)) :=
  propLogic80 _ _ _ fact1187 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2470 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2471 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic56 _ _ _ Shared03.fact396 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1190 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic80 _ _ _ fact1189 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1191 : ¬(Finite (sp48)) :=
  have _h2476 : Nonempty TopologyByExample.PosetTwoZeros := condition98
  have _h2477 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  propLogic56 _ _ _ Shared03.fact380 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1192 : ¬(Finite (sp20)) :=
  propLogic80 _ _ _ fact1191 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (sp48)))
private theorem fact1193 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic43 _ _ fact227 («conditional_rule.closed-extension-t-d» (X := (sp60)))
private theorem fact1194 : ¬(T1Space (sp46)) :=
  have _h2483 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp60)))
private theorem fact1195 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2486 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp60)))
private theorem fact1196 : ¬(T2Space (sp46)) :=
  have _h2489 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp60)))
private theorem fact1197 : ¬(TopologyByExample.DSpace (sp46)) :=
  propLogic43 _ _ fact231 («conditional_rule.closed-extension-d-space» (X := (sp60)))
private theorem fact1198 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic43 _ _ fact232 («conditional_rule.closed-extension-well-filtered» (X := (sp60)))
private theorem fact1199 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic43 _ _ fact233 («conditional_rule.closed-extension-sober» (X := (sp60)))
private theorem fact1200 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic95 _ _ fact234 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp60)))
private theorem fact1201 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic96 _ _ _ fact235 («conditional_rule.closed-extension-scott» (X := (sp60)))
private theorem fact1202 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic43 _ _ fact236 («conditional_rule.closed-extension-b-space» (X := (sp60)))
private theorem fact1203 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic43 _ _ fact237 («conditional_rule.closed-extension-c-space» (X := (sp60)))
private theorem fact1204 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic43 _ _ fact238 («conditional_rule.closed-extension-core-compact» (X := (sp60)))
private theorem fact1205 : ¬(CompactSpace (sp46)) :=
  propLogic43 _ _ fact239 («conditional_rule.closed-extension-compact» (X := (sp60)))
private theorem fact1206 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic43 _ _ fact240 («conditional_rule.closed-extension-locally-compact» (X := (sp60)))
private theorem fact1207 : ¬(PrespectralSpace (sp46)) :=
  propLogic43 _ _ fact241 («conditional_rule.closed-extension-compact-open-basis» (X := (sp60)))
private theorem fact1208 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic45 _ _ fact242 («conditional_rule.closed-extension-coherent» (X := (sp60)))
private theorem fact1209 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic43 _ _ fact243 («conditional_rule.closed-extension-noetherian» (X := (sp60)))
private theorem fact1210 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2518 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact1211 : ¬(Finite (sp46)) :=
  propLogic43 _ _ fact245 («conditional_rule.closed-extension-finite» (X := (sp60)))
private theorem fact1212 : ¬(Countable (sp46)) :=
  propLogic43 _ _ fact246 («conditional_rule.closed-extension-countable» (X := (sp60)))
private theorem fact1213 : FirstCountableTopology (sp46) :=
  propLogic45 _ _ fact247 («conditional_rule.closed-extension-first-countable» (X := (sp60)))
private theorem fact1214 : SecondCountableTopology (sp46) :=
  propLogic45 _ _ fact248 («conditional_rule.closed-extension-second-countable» (X := (sp60)))
private theorem fact1215 : BaireSpace (sp46) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp60)))
private theorem fact1216 : T0Space (sp46) :=
  propLogic45 _ _ fact250 («conditional_rule.closed-extension-t0» (X := (sp60)))
private theorem fact1217 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic38 _ _ fact275 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1218 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic38 _ _ fact280 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1219 : ¬(T1Space (sp30)) :=
  propLogic1 _ _ fact1218 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp30)))
private theorem fact1220 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic38 _ _ fact281 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1221 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic0 _ _ fact1220 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp30)))
private theorem fact1222 : TopologyByExample.PathPreconnectedSpace (sp30) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp50)))
private theorem fact1223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp50)) :=
  have _h2547 : Nonempty (sp60) := condition276
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp60)))
private theorem fact1224 : ¬(TopologyByExample.ArcConnectedSpace (sp30)) :=
  propLogic40 _ _ fact1223 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp50)))
private theorem fact1225 : ¬(T2Space (sp30)) :=
  propLogic19 _ _ _ fact1222 fact1224 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp30)))
private theorem fact1226 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic38 _ _ fact282 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic40 _ _ fact283 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic97 _ _ _ fact284 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic38 _ _ fact285 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic38 _ _ fact286 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1231 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic38 _ _ fact287 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1232 : CompactSpace (sp30) :=
  propLogic37 _ _ fact288 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic38 _ _ fact289 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1234 : ¬(PrespectralSpace (sp30)) :=
  propLogic38 _ _ fact290 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic37 _ _ fact291 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic38 _ _ fact292 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1237 : PreconnectedSpace (sp30) :=
  propLogic3 _ _ fact1222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp30)))
private theorem fact1238 : ¬(IndiscreteTopology (sp30)) :=
  propLogic0 _ _ fact1236 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp30)))
private theorem fact1239 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic11 _ _ _ fact1237 fact1238 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp30)))
private theorem fact1240 : ¬(Finite (sp30)) :=
  propLogic38 _ _ fact294 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1241 : ¬(Countable (sp30)) :=
  propLogic38 _ _ fact295 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1242 : FirstCountableTopology (sp30) :=
  propLogic37 _ _ fact296 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1243 : SecondCountableTopology (sp30) :=
  propLogic37 _ _ fact297 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1244 : BaireSpace (sp30) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1245 : T0Space (sp30) :=
  propLogic37 _ _ fact299 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1246 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1029 («conditional_rule.sum-t-d» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1247 : ¬(T1Space (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1037 («conditional_rule.sum-t1» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1022 («conditional_rule.sum-kc-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1249 : ¬(T2Space (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1042 («conditional_rule.sum-t2» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1250 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact1162 («conditional_rule.sum-d-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1251 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact1175 («conditional_rule.sum-well-filtered» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1252 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact1170 («conditional_rule.sum-sober» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1253 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic56 _ _ _ Shared00.fact995 («conditional_rule.sum-alexandrov» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1254 : TopologyByExample.ScottTopologySpace (sp3) :=
  propLogic77 _ _ _ fact333 Shared00.fact1168 («conditional_rule.sum-scott» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1255 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact1153 («conditional_rule.sum-b-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1256 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic61 _ _ _ Shared00.fact1156 («conditional_rule.sum-c-space» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1257 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic77 _ _ _ Shared00.fact1011 Shared00.fact1161 («conditional_rule.sum-core-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1258 : ¬(CompactSpace (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1006 («conditional_rule.sum-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1259 : LocallyCompactSpace (sp3) :=
  propLogic77 _ _ _ Shared00.fact1023 Shared00.fact1166 («conditional_rule.sum-locally-compact» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1260 : PrespectralSpace (sp3) :=
  propLogic77 _ _ _ Shared00.fact1008 Shared00.fact1160 («conditional_rule.sum-compact-open-basis» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1261 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic77 _ _ _ Shared00.fact1002 Shared00.fact1158 («conditional_rule.sum-coherent» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1262 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1025 («conditional_rule.sum-noetherian» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1263 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1043 («conditional_rule.sum-zero-dimensional» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1264 : ¬(Finite (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1014 («conditional_rule.sum-finite» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1265 : ¬(Countable (sp3)) :=
  propLogic56 _ _ _ Shared00.fact1012 («conditional_rule.sum-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1266 : FirstCountableTopology (sp3) :=
  propLogic77 _ _ _ Shared00.fact1016 Shared00.fact1164 («conditional_rule.sum-first-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1267 : SecondCountableTopology (sp3) :=
  propLogic77 _ _ _ Shared00.fact1028 Shared00.fact1169 («conditional_rule.sum-second-countable» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1268 : BaireSpace (sp47) :=
  propLogic77 _ _ _ Shared03.fact75 Shared00.fact423 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1269 : BaireSpace (sp3) :=
  propLogic77 _ _ _ fact1268 Shared00.fact1155 («conditional_rule.sum-baire» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1270 : T0Space (sp3) :=
  propLogic77 _ _ _ Shared00.fact1032 Shared00.fact1172 («conditional_rule.sum-t0» (X := (sp47)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1271 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic56 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1272 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic67 _ _ _ fact1271 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1273 : ¬(T1Space (sp18)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1274 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1275 : ¬(T2Space (sp18)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1276 : TopologyByExample.DSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact420 Shared03.fact993 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1277 : TopologyByExample.DSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact87 fact1276 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1278 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact422 Shared03.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1279 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact107 fact1278 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1280 : TopologyByExample.SoberSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact421 Shared03.fact996 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1281 : TopologyByExample.SoberSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact100 fact1280 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1282 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic56 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1283 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic67 _ _ _ fact1282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1284 : TopologyByExample.ScottTopologySpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact435 Shared03.fact795 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1285 : TopologyByExample.ScottTopologySpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact98 fact1284 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact776 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1287 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic67 _ _ _ fact1286 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1288 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact775 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1289 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic67 _ _ _ fact1288 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1290 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact427 Shared03.fact786 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1291 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact85 fact1290 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1292 : ¬(CompactSpace (sp18)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1293 : LocallyCompactSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact419 Shared03.fact785 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1294 : LocallyCompactSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact84 fact1293 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1295 : PrespectralSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact426 Shared03.fact783 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1296 : PrespectralSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact82 fact1295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact424 Shared03.fact908 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1298 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact78 fact1297 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1299 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1300 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1301 : ¬(Finite (sp18)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1302 : ¬(Countable (sp40)) :=
  propLogic56 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1303 : ¬(Countable (sp18)) :=
  propLogic67 _ _ _ fact1302 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1304 : FirstCountableTopology (sp40) :=
  propLogic77 _ _ _ Shared00.fact429 Shared03.fact790 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1305 : FirstCountableTopology (sp18) :=
  propLogic76 _ _ _ Shared03.fact89 fact1304 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1306 : SecondCountableTopology (sp40) :=
  propLogic77 _ _ _ Shared00.fact414 Shared03.fact789 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1307 : SecondCountableTopology (sp18) :=
  propLogic76 _ _ _ Shared03.fact99 fact1306 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1308 : BaireSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact423 Shared03.fact778 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1309 : BaireSpace (sp18) :=
  propLogic76 _ _ _ Shared03.fact75 fact1308 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1310 : T0Space (sp40) :=
  propLogic77 _ _ _ Shared00.fact413 Shared03.fact771 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1311 : T0Space (sp18) :=
  propLogic76 _ _ _ Shared03.fact102 fact1310 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp40)))
private theorem fact1312 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic70 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1313 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic67 _ _ _ fact1312 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1314 : ¬(T1Space (sp22)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1315 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1316 : ¬(T2Space (sp22)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1317 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic67 _ _ _ Shared03.fact812 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1318 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic67 _ _ _ fact1317 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1319 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic67 _ _ _ Shared03.fact823 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1320 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic67 _ _ _ fact1319 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1321 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic67 _ _ _ Shared03.fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1322 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic67 _ _ _ fact1321 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1323 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic70 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1324 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic67 _ _ _ fact1323 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1325 : TopologyByExample.ScottTopologySpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact435 Shared03.fact853 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1326 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact98 fact1325 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1327 : TopologyByExample.BSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact417 Shared02.fact905 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1328 : TopologyByExample.BSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact73 fact1327 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1329 : TopologyByExample.CSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact418 Shared02.fact920 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1330 : TopologyByExample.CSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact77 fact1329 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1331 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact427 Shared03.fact842 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1332 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact85 fact1331 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1333 : ¬(CompactSpace (sp22)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1334 : LocallyCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact419 Shared03.fact841 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1335 : LocallyCompactSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact84 fact1334 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1336 : PrespectralSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact426 Shared03.fact839 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1337 : PrespectralSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact82 fact1336 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1338 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact424 Shared03.fact808 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1339 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact78 fact1338 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1340 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1341 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1342 : ¬(Finite (sp22)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1343 : ¬(Countable (sp41)) :=
  propLogic70 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1344 : ¬(Countable (sp22)) :=
  propLogic67 _ _ _ fact1343 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1345 : FirstCountableTopology (sp41) :=
  propLogic76 _ _ _ Shared00.fact429 Shared03.fact815 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1346 : FirstCountableTopology (sp22) :=
  propLogic76 _ _ _ Shared03.fact89 fact1345 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1347 : SecondCountableTopology (sp41) :=
  propLogic76 _ _ _ Shared00.fact414 Shared03.fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1348 : SecondCountableTopology (sp22) :=
  propLogic76 _ _ _ Shared03.fact99 fact1347 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1349 : BaireSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact423 Shared03.fact804 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1350 : BaireSpace (sp22) :=
  propLogic76 _ _ _ Shared03.fact75 fact1349 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1351 : T0Space (sp41) :=
  propLogic76 _ _ _ Shared00.fact413 Shared03.fact822 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1352 : T0Space (sp22) :=
  propLogic76 _ _ _ Shared03.fact102 fact1351 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (sp41)))
private theorem fact1353 : TopologyByExample.DSpace (sp47) :=
  propLogic77 _ _ _ Shared03.fact87 Shared00.fact420 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1354 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic77 _ _ _ Shared03.fact107 Shared00.fact422 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1355 : TopologyByExample.SoberSpace (sp47) :=
  propLogic77 _ _ _ Shared03.fact100 Shared00.fact421 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
private theorem fact1356 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic43 _ _ fact391 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1357 : Nonempty (sp35) := by
  have h2815 : Nonempty TopologyByExample.PowerNatScottSpace := condition99
  let : Nonempty TopologyByExample.PowerNatScottSpace := h2815
  have h2814 : Nonempty (sp35) := inferInstance
  exact h2814
private theorem fact1358 : ¬(T1Space (sp14)) :=
  have _h2816 : Nonempty (sp35) := condition1357
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2819 : Nonempty (sp35) := condition1357
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1360 : ¬(T2Space (sp14)) :=
  have _h2822 : Nonempty (sp35) := condition1357
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1361 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic43 _ _ fact395 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic43 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1363 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic43 _ _ fact397 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic95 _ _ fact398 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1365 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic96 _ _ _ fact399 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic43 _ _ fact400 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic43 _ _ fact401 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic45 _ _ fact402 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1369 : CompactSpace (sp14) :=
  propLogic45 _ _ fact403 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1370 : LocallyCompactSpace (sp14) :=
  propLogic45 _ _ fact404 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1371 : PrespectralSpace (sp14) :=
  propLogic45 _ _ fact405 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1372 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic45 _ _ fact406 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic43 _ _ fact407 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2851 : Nonempty (sp35) := condition1357
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1375 : ¬(Finite (sp14)) :=
  propLogic43 _ _ fact409 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1376 : ¬(Countable (sp14)) :=
  propLogic43 _ _ fact410 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1377 : FirstCountableTopology (sp14) :=
  propLogic45 _ _ fact411 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1378 : SecondCountableTopology (sp14) :=
  propLogic45 _ _ fact412 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1379 : BaireSpace (sp14) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1380 : T0Space (sp14) :=
  propLogic45 _ _ fact414 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1381 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic70 _ _ _ Shared00.fact430 («conditional_rule.sum-t-d» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1382 : ¬(T1Space (sp16)) :=
  propLogic70 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic70 _ _ _ Shared00.fact433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1384 : ¬(T2Space (sp16)) :=
  propLogic70 _ _ _ Shared00.fact436 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1385 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic67 _ _ _ Shared00.fact1162 («conditional_rule.sum-d-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1386 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic67 _ _ _ Shared00.fact1175 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1387 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic67 _ _ _ Shared00.fact1170 («conditional_rule.sum-sober» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic70 _ _ _ Shared00.fact416 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1389 : TopologyByExample.ScottTopologySpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact435 Shared00.fact1168 («conditional_rule.sum-scott» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic67 _ _ _ Shared00.fact1153 («conditional_rule.sum-b-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic67 _ _ _ Shared00.fact1156 («conditional_rule.sum-c-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact427 Shared00.fact1161 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1393 : CompactSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact425 Shared00.fact1159 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1394 : LocallyCompactSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact419 Shared00.fact1166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1395 : PrespectralSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact426 Shared00.fact1160 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1396 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact424 Shared00.fact1158 («conditional_rule.sum-coherent» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic70 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1398 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic70 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1399 : ¬(Finite (sp16)) :=
  propLogic70 _ _ _ Shared00.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1400 : ¬(Countable (sp16)) :=
  propLogic70 _ _ _ Shared00.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1401 : FirstCountableTopology (sp16) :=
  propLogic76 _ _ _ Shared00.fact429 Shared00.fact1164 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1402 : SecondCountableTopology (sp16) :=
  propLogic76 _ _ _ Shared00.fact414 Shared00.fact1169 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1403 : BaireSpace (sp16) :=
  propLogic76 _ _ _ Shared00.fact423 Shared00.fact1155 («conditional_rule.sum-baire» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1404 : T0Space (sp16) :=
  propLogic76 _ _ _ Shared00.fact413 Shared00.fact1172 («conditional_rule.sum-t0» (X := (TopologyByExample.PowerNatScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
private theorem fact1405 : ¬(T1Space (sp40)) :=
  propLogic56 _ _ _ Shared00.fact431 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1406 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic56 _ _ _ Shared00.fact433 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1407 : ¬(T2Space (sp40)) :=
  propLogic56 _ _ _ Shared00.fact436 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1408 : CompactSpace (sp40) :=
  propLogic77 _ _ _ Shared00.fact425 Shared03.fact992 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic56 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic56 _ _ _ Shared00.fact438 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1411 : ¬(Finite (sp40)) :=
  propLogic56 _ _ _ Shared00.fact428 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
private theorem fact1412 : ¬(T1Space (sp41)) :=
  propLogic67 _ _ _ Shared03.fact858 («conditional_rule.sum-t1» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1413 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic67 _ _ _ Shared03.fact849 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1414 : ¬(T2Space (sp41)) :=
  propLogic67 _ _ _ Shared03.fact860 («conditional_rule.sum-t2» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1415 : CompactSpace (sp41) :=
  propLogic76 _ _ _ Shared00.fact425 Shared01.fact177 («conditional_rule.sum-compact» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic70 _ _ _ Shared00.fact434 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1417 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic67 _ _ _ Shared03.fact864 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1418 : ¬(Finite (sp41)) :=
  propLogic67 _ _ _ Shared03.fact846 («conditional_rule.sum-finite» (X := (TopologyByExample.PowerNatScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1419 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic43 _ _ fact470 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1420 : ¬(T1Space (sp12)) :=
  have _h2944 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1421 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2947 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1422 : ¬(T2Space (sp12)) :=
  have _h2950 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1423 : TopologyByExample.DSpace (sp12) :=
  propLogic45 _ _ fact475 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1424 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic43 _ _ fact476 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1425 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic43 _ _ fact477 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1426 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact478 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1427 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact479 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1428 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic43 _ _ fact480 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1429 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic43 _ _ fact481 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1430 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic43 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1431 : ¬(CompactSpace (sp12)) :=
  propLogic43 _ _ fact485 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1432 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic43 _ _ fact487 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1433 : ¬(PrespectralSpace (sp12)) :=
  propLogic43 _ _ fact489 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1434 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic43 _ _ fact491 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic43 _ _ fact493 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2979 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1437 : ¬(Finite (sp12)) :=
  propLogic43 _ _ fact495 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1438 : Countable (sp12) :=
  propLogic45 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1439 : FirstCountableTopology (sp12) :=
  propLogic45 _ _ fact499 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1440 : SecondCountableTopology (sp12) :=
  propLogic45 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1441 : BaireSpace (sp12) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1442 : T0Space (sp12) :=
  propLogic45 _ _ fact504 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1443 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ fact630 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact1444 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1443 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1445 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic38 _ _ fact647 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1445 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1447 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact1448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have _h3006 : Nonempty (sp33) := condition632
  propLogic46 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1449 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic40 _ _ fact1448 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact1450 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1447 fact1449 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1451 : TopologyByExample.DSpace (sp2) :=
  propLogic37 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1452 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic38 _ _ fact637 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1453 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic38 _ _ fact638 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1454 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic40 _ _ fact639 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1455 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact640 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1456 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic38 _ _ fact641 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic38 _ _ fact642 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1458 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic38 _ _ fact643 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1459 : CompactSpace (sp2) :=
  propLogic37 _ _ fact644 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1460 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic38 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1461 : ¬(PrespectralSpace (sp2)) :=
  propLogic38 _ _ fact646 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1462 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ fact648 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1463 : PreconnectedSpace (sp2) :=
  propLogic3 _ _ fact1447 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1464 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1462 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic11 _ _ _ fact1463 fact1464 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1466 : ¬(Finite (sp2)) :=
  propLogic38 _ _ fact650 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1467 : Countable (sp2) :=
  propLogic37 _ _ fact651 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1468 : FirstCountableTopology (sp2) :=
  propLogic37 _ _ fact652 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1469 : SecondCountableTopology (sp2) :=
  propLogic37 _ _ fact653 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1470 : BaireSpace (sp2) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1471 : T0Space (sp2) :=
  propLogic37 _ _ fact655 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1472 : TopologyByExample.TDSpace (sp15) :=
  propLogic45 _ _ fact656 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1473 : Nonempty (CofiniteTopology ℕ) := by
  have h3057 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3057
  have h3056 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3057
    exact (inferInstance))
  exact h3056
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1474 : Nonempty (sp36) := by
  have h3058 : Nonempty (CofiniteTopology ℕ) := condition1473
  let : Nonempty (CofiniteTopology ℕ) := h3058
  have h3055 : Nonempty (sp36) := inferInstance
  exact h3055
private theorem fact1475 : ¬(T1Space (sp15)) :=
  have _h3059 : Nonempty (sp36) := condition1474
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3062 : Nonempty (sp36) := condition1474
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1477 : ¬(T2Space (sp15)) :=
  have _h3065 : Nonempty (sp36) := condition1474
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1478 : TopologyByExample.DSpace (sp15) :=
  propLogic45 _ _ fact662 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1479 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic43 _ _ fact663 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1480 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic43 _ _ fact664 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ fact665 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact666 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic43 _ _ fact667 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic43 _ _ fact668 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1485 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic43 _ _ fact669 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1486 : CompactSpace (sp15) :=
  propLogic45 _ _ fact670 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1487 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic43 _ _ fact671 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1488 : ¬(PrespectralSpace (sp15)) :=
  propLogic43 _ _ fact672 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1489 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic43 _ _ fact673 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic43 _ _ fact674 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3094 : Nonempty (sp36) := condition1474
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1492 : ¬(Finite (sp15)) :=
  propLogic43 _ _ fact676 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1493 : Countable (sp15) :=
  propLogic45 _ _ fact677 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1494 : FirstCountableTopology (sp15) :=
  propLogic45 _ _ fact678 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1495 : SecondCountableTopology (sp15) :=
  propLogic45 _ _ fact679 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1496 : BaireSpace (sp15) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1497 : T0Space (sp15) :=
  propLogic45 _ _ fact681 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic43 _ _ fact762 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty (sp53) := by
  have h3112 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h3112
  have h3111 : Nonempty (sp53) := inferInstance
  exact h3111
private theorem fact1500 : ¬(T1Space (sp34)) :=
  have _h3113 : Nonempty (sp53) := condition1499
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h3116 : Nonempty (sp53) := condition1499
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1502 : ¬(T2Space (sp34)) :=
  have _h3119 : Nonempty (sp53) := condition1499
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1503 : TopologyByExample.DSpace (sp34) :=
  propLogic45 _ _ fact766 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1504 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic43 _ _ fact767 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1505 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic43 _ _ fact768 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic95 _ _ fact769 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1507 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic96 _ _ _ fact770 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic43 _ _ fact771 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic43 _ _ fact772 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1510 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic43 _ _ fact773 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1511 : ¬(CompactSpace (sp34)) :=
  propLogic43 _ _ fact774 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1512 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic43 _ _ fact775 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1513 : ¬(PrespectralSpace (sp34)) :=
  propLogic43 _ _ fact776 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic45 _ _ fact777 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic43 _ _ fact778 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h3148 : Nonempty (sp53) := condition1499
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1517 : ¬(Finite (sp34)) :=
  propLogic43 _ _ fact780 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1518 : Countable (sp34) :=
  propLogic45 _ _ fact781 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1519 : FirstCountableTopology (sp34) :=
  propLogic45 _ _ fact782 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1520 : SecondCountableTopology (sp34) :=
  propLogic45 _ _ fact783 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1521 : BaireSpace (sp34) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1522 : T0Space (sp34) :=
  propLogic45 _ _ fact785 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1523 : TopologyByExample.TDSpace (sp55) :=
  propLogic45 _ _ fact810 («conditional_rule.closed-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1524 : Nonempty (sp66) := by
  have h3166 : Nonempty ℚ := condition73
  let : Nonempty ℚ := h3166
  have h3165 : Nonempty (sp66) := inferInstance
  exact h3165
private theorem fact1525 : ¬(T1Space (sp55)) :=
  have _h3167 : Nonempty (sp66) := condition1524
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3170 : Nonempty (sp66) := condition1524
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1527 : ¬(T2Space (sp55)) :=
  have _h3173 : Nonempty (sp66) := condition1524
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1528 : TopologyByExample.DSpace (sp55) :=
  propLogic45 _ _ fact814 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic43 _ _ fact815 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic43 _ _ fact816 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic95 _ _ fact817 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic96 _ _ _ fact818 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic43 _ _ fact819 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic43 _ _ fact820 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1535 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic43 _ _ fact821 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1536 : ¬(CompactSpace (sp55)) :=
  propLogic43 _ _ fact822 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1537 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic43 _ _ fact823 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1538 : ¬(PrespectralSpace (sp55)) :=
  propLogic43 _ _ fact824 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic45 _ _ fact825 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic43 _ _ fact826 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3202 : Nonempty (sp66) := condition1524
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1542 : ¬(Finite (sp55)) :=
  propLogic43 _ _ fact828 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1543 : Countable (sp55) :=
  propLogic45 _ _ fact829 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1544 : FirstCountableTopology (sp55) :=
  propLogic45 _ _ fact830 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1545 : SecondCountableTopology (sp55) :=
  propLogic45 _ _ fact831 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1546 : BaireSpace (sp55) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1547 : T0Space (sp55) :=
  propLogic45 _ _ fact833 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1548 : TopologyByExample.TDSpace (sp64) :=
  propLogic37 _ _ Shared02.fact805 («conditional_rule.closed-extension-t-d» (X := (ℚ)))
private theorem fact1549 : ¬(T1Space (sp64)) :=
  have _h3219 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.closed-extension-not-t1» (X := (ℚ)))
private theorem fact1550 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3222 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.closed-extension-not-kc-space» (X := (ℚ)))
private theorem fact1551 : ¬(T2Space (sp64)) :=
  have _h3225 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.closed-extension-not-t2» (X := (ℚ)))
private theorem fact1552 : TopologyByExample.DSpace (sp64) :=
  propLogic37 _ _ Shared02.fact798 («conditional_rule.closed-extension-d-space» (X := (ℚ)))
private theorem fact1553 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic37 _ _ Shared01.fact665 («conditional_rule.closed-extension-well-filtered» (X := (ℚ)))
private theorem fact1554 : TopologyByExample.SoberSpace (sp64) :=
  propLogic37 _ _ Shared02.fact803 («conditional_rule.closed-extension-sober» (X := (ℚ)))
private theorem fact1555 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic40 _ _ Shared01.fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (ℚ)))
private theorem fact1556 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic97 _ _ _ Shared01.fact662 («conditional_rule.closed-extension-scott» (X := (ℚ)))
private theorem fact1557 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact636 («conditional_rule.closed-extension-b-space» (X := (ℚ)))
private theorem fact1558 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact635 («conditional_rule.closed-extension-c-space» (X := (ℚ)))
private theorem fact1559 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact655 («conditional_rule.closed-extension-core-compact» (X := (ℚ)))
private theorem fact1560 : ¬(CompactSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact646 («conditional_rule.closed-extension-compact» (X := (ℚ)))
private theorem fact1561 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact790 («conditional_rule.closed-extension-locally-compact» (X := (ℚ)))
private theorem fact1562 : ¬(PrespectralSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact647 («conditional_rule.closed-extension-compact-open-basis» (X := (ℚ)))
private theorem fact1563 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic37 _ _ Shared01.fact645 («conditional_rule.closed-extension-coherent» (X := (ℚ)))
private theorem fact1564 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic38 _ _ Shared01.fact660 («conditional_rule.closed-extension-noetherian» (X := (ℚ)))
private theorem fact1565 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3254 : Nonempty ℚ := condition73
  propLogic46 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℚ)))
private theorem fact1566 : ¬(Finite (sp64)) :=
  propLogic38 _ _ Shared01.fact658 («conditional_rule.closed-extension-finite» (X := (ℚ)))
private theorem fact1567 : Countable (sp64) :=
  propLogic37 _ _ Shared02.fact785 («conditional_rule.closed-extension-countable» (X := (ℚ)))
private theorem fact1568 : FirstCountableTopology (sp64) :=
  propLogic37 _ _ Shared01.fact659 («conditional_rule.closed-extension-first-countable» (X := (ℚ)))
private theorem fact1569 : SecondCountableTopology (sp64) :=
  propLogic37 _ _ Shared01.fact663 («conditional_rule.closed-extension-second-countable» (X := (ℚ)))
private theorem fact1570 : BaireSpace (sp64) :=
  propLogic33 _ («conditional_rule.closed-extension-baire» (X := (ℚ)))
private theorem fact1571 : T0Space (sp64) :=
  propLogic37 _ _ Shared02.fact807 («conditional_rule.closed-extension-t0» (X := (ℚ)))
private theorem fact1572 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic67 _ _ _ fact912 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1573 : ¬(T1Space (sp57)) :=
  propLogic70 _ _ _ Shared03.fact105 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1574 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic70 _ _ _ Shared03.fact93 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1575 : ¬(T2Space (sp57)) :=
  propLogic70 _ _ _ Shared03.fact106 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1576 : TopologyByExample.DSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact87 fact920 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1577 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact107 fact919 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1578 : TopologyByExample.SoberSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact100 fact918 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1579 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic67 _ _ _ fact924 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1580 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic67 _ _ _ fact926 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1581 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic67 _ _ _ fact929 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1582 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic67 _ _ _ fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1583 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact85 fact935 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1584 : ¬(CompactSpace (sp57)) :=
  propLogic70 _ _ _ Shared03.fact81 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1585 : LocallyCompactSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact84 fact934 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1586 : PrespectralSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact82 fact933 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1587 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact78 fact941 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1588 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic70 _ _ _ Shared03.fact94 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1589 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic70 _ _ _ Shared03.fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1590 : ¬(Finite (sp57)) :=
  propLogic70 _ _ _ Shared03.fact88 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1591 : Countable (PrimeSpectrum ℤ) := TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
private theorem fact1592 : Countable (sp57) :=
  propLogic76 _ _ _ Shared03.fact86 fact1591 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1593 : FirstCountableTopology (sp57) :=
  propLogic76 _ _ _ Shared03.fact89 fact948 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1594 : SecondCountableTopology (sp57) :=
  propLogic76 _ _ _ Shared03.fact99 fact947 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1595 : BaireSpace (sp57) :=
  propLogic76 _ _ _ Shared03.fact75 fact951 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1596 : T0Space (sp57) :=
  propLogic76 _ _ _ Shared03.fact102 fact917 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (PrimeSpectrum ℤ)))
private theorem fact1597 : ¬(TopologyByExample.TDSpace (sp54)) :=
  propLogic56 _ _ _ fact912 («conditional_rule.sum-t-d» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1598 : ¬(T1Space (sp54)) :=
  propLogic61 _ _ _ Shared02.fact419 («conditional_rule.sum-t1» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact411 («conditional_rule.sum-kc-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1600 : ¬(T2Space (sp54)) :=
  propLogic61 _ _ _ Shared02.fact421 («conditional_rule.sum-t2» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1601 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact406 («conditional_rule.sum-d-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact410 («conditional_rule.sum-well-filtered» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact414 («conditional_rule.sum-sober» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic56 _ _ _ fact924 («conditional_rule.sum-alexandrov» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic61 _ _ _ Shared00.fact53 («conditional_rule.sum-scott» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic56 _ _ _ fact929 («conditional_rule.sum-b-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic56 _ _ _ fact928 («conditional_rule.sum-c-space» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic77 _ _ _ fact935 Shared00.fact43 («conditional_rule.sum-core-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1609 : CompactSpace (sp54) :=
  propLogic77 _ _ _ fact937 Shared02.fact399 («conditional_rule.sum-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1610 : LocallyCompactSpace (sp54) :=
  propLogic77 _ _ _ fact934 Shared00.fact42 («conditional_rule.sum-locally-compact» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1611 : PrespectralSpace (sp54) :=
  propLogic77 _ _ _ fact933 Shared00.fact35 («conditional_rule.sum-compact-open-basis» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic77 _ _ _ fact941 Shared00.fact33 («conditional_rule.sum-coherent» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact426 («conditional_rule.sum-noetherian» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic61 _ _ _ Shared02.fact430 («conditional_rule.sum-zero-dimensional» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1615 : ¬(Finite (sp54)) :=
  propLogic61 _ _ _ Shared00.fact49 («conditional_rule.sum-finite» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1616 : Countable (sp54) :=
  propLogic77 _ _ _ fact1591 Shared02.fact404 («conditional_rule.sum-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1617 : FirstCountableTopology (sp54) :=
  propLogic77 _ _ _ fact948 Shared02.fact408 («conditional_rule.sum-first-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1618 : SecondCountableTopology (sp54) :=
  propLogic77 _ _ _ fact947 Shared02.fact403 («conditional_rule.sum-second-countable» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1619 : BaireSpace (sp54) :=
  propLogic77 _ _ _ fact951 Shared02.fact394 («conditional_rule.sum-baire» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1620 : T0Space (sp54) :=
  propLogic77 _ _ _ fact917 Shared02.fact401 («conditional_rule.sum-t0» (X := (PrimeSpectrum ℤ)) (Y := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
private theorem fact1621 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic43 _ _ fact1572 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1622 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3368 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1623 : Nonempty (sp57) := by
  have h3369 : Nonempty TopologyByExample.KhalimskyLine := condition1622
  let : Nonempty TopologyByExample.KhalimskyLine := h3369
  have h3367 : Nonempty (sp57) := inferInstance
  exact h3367
private theorem fact1624 : ¬(T1Space (sp37)) :=
  have _h3370 : Nonempty (sp57) := condition1623
  propLogic46 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3373 : Nonempty (sp57) := condition1623
  propLogic46 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1626 : ¬(T2Space (sp37)) :=
  have _h3376 : Nonempty (sp57) := condition1623
  propLogic46 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1627 : TopologyByExample.DSpace (sp37) :=
  propLogic45 _ _ fact1576 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1628 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic45 _ _ fact1577 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1629 : TopologyByExample.SoberSpace (sp37) :=
  propLogic45 _ _ fact1578 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1630 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic43 _ _ fact1579 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1631 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic43 _ _ fact1580 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1632 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic43 _ _ fact1581 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1633 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic43 _ _ fact1582 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1634 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic45 _ _ fact1583 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1635 : CompactSpace (sp37) :=
  propLogic33 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1636 : LocallyCompactSpace (sp37) :=
  propLogic45 _ _ fact1585 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1637 : PrespectralSpace (sp37) :=
  propLogic45 _ _ fact1586 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1638 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic45 _ _ fact1587 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1639 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic43 _ _ fact1588 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1640 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3405 : Nonempty (sp57) := condition1623
  propLogic46 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1641 : ¬(Finite (sp37)) :=
  propLogic43 _ _ fact1590 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1642 : Countable (sp37) :=
  propLogic45 _ _ fact1592 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1643 : FirstCountableTopology (sp37) :=
  propLogic45 _ _ fact1593 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1644 : SecondCountableTopology (sp37) :=
  propLogic45 _ _ fact1594 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1645 : BaireSpace (sp37) :=
  propLogic45 _ _ fact1595 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1646 : T0Space (sp37) :=
  propLogic45 _ _ fact1596 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1647 : ¬(R0Space (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_r0Space
private theorem fact1648 : ¬(T1Space (PrimeSpectrum ℤ)) :=
  propLogic1 _ _ fact1647 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1649 : ¬(Finite (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (PrimeSpectrum ℤ)))
private theorem fact1650 : ¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ)) :=
  propLogic10 _ _ _ fact932 fact1649 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (PrimeSpectrum ℤ)))
private theorem fact1651 : ¬(NormalSpace (PrimeSpectrum ℤ)) := TopologyByExample.PrimeIdealTopology.not_normalSpace
private theorem fact1652 : ¬(T2Space (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact937 fact1651 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1653 : LocallyPathConnectedSpace (PrimeSpectrum ℤ) := TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
private theorem fact1654 : LocallyConnectedSpace (PrimeSpectrum ℤ) :=
  propLogic3 _ _ fact1653 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (PrimeSpectrum ℤ)))
private theorem fact1655 : ¬(PerfectlyNormalSpace (PrimeSpectrum ℤ)) :=
  propLogic0 _ _ fact1647 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (PrimeSpectrum ℤ)))
private theorem fact1656 : ¬(ZeroDimensionalSpace (PrimeSpectrum ℤ)) :=
  propLogic11 _ _ _ fact1654 fact1655 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (PrimeSpectrum ℤ)))
private theorem fact1657 : TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1658 : TopologyByExample.CSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact871 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1659 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1660 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact1659 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1661 : TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle :=
  propLogic4 _ _ fact862 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1662 : TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact1661 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Pseudocircle)))
private theorem fact1663 : BaireSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ fact863 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Pseudocircle)))
-- 00000000000000000000110: sum(rationals, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness323 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises323 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  Core.mk_realises 3145728 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_true fact20) (dec_true fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow323 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145728 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact23, realises323⟩
-- 10001000000000000000110: sum(rationals, open-extension(product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness326 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact45, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises326 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  Core.mk_realises 3145745 (dec_true fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_true fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_true fact44) (dec_true fact45) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow326 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145745 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact47, realises326⟩
-- 11001000000000000000110: sum(rationals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness327 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises327 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  Core.mk_realises 3145747 (dec_true fact48) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_true fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow327 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145747 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact71, realises327⟩
-- 00000000000010000000110: open-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness332 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact72, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises332 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  Core.mk_realises 3149824 (dec_false fact72) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_false fact84) (dec_false fact85) (dec_true fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact95) (dec_false fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow332 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact97, realises332⟩
-- 00000000100101100000110: sum(sum(khalimsky-line, nat-upper-alexandrov), sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness360 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact116, fact118, fact120, fact123, fact124, fact127, fact130, fact133, fact134, fact135, fact136, fact139, fact142, fact145, fact146⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises360 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  Core.mk_realises 3172608 (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_true fact116) (dec_false fact118) (dec_false fact120) (dec_true fact123) (dec_false fact124) (dec_true fact127) (dec_true fact130) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact139) (dec_true fact142) (dec_true fact145) (dec_false fact146)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow360 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172608 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact149, realises360⟩
-- 00000000111101100000110: sum(khalimsky-line, sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness362 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact151, fact152, fact153, fact154, fact156, fact158, fact160, fact162, fact164, fact167, fact169, fact171, fact172, fact174, fact176, fact178, fact179, fact180, fact181, fact183, fact185, fact187, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises362 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  Core.mk_realises 3174144 (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_true fact164) (dec_true fact167) (dec_true fact169) (dec_true fact171) (dec_false fact172) (dec_true fact174) (dec_true fact176) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact183) (dec_true fact185) (dec_true fact187) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow362 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3174144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact191, realises362⟩
-- 00000000100111100000110: sum(nat-upper-alexandrov, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness368 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact206, fact207, fact208, fact209, fact212, fact213, fact214, fact215, fact216, fact217, fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises368 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  Core.mk_realises 3176704 (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_true fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_true fact206) (dec_true fact207) (dec_true fact208) (dec_false fact209) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_true fact217) (dec_false fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow368 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3176704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact219, realises368⟩
-- 00000000111111100000110: sum(nat-upper-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness370 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact150, fact220, fact221, fact222, fact155, fact157, fact159, fact161, fact163, fact166, fact168, fact170, fact223, fact173, fact175, fact177, fact224, fact225, fact226, fact182, fact184, fact186, fact188⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises370 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  Core.mk_realises 3178240 (dec_false fact150) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_true fact163) (dec_true fact166) (dec_true fact168) (dec_true fact170) (dec_true fact223) (dec_true fact173) (dec_true fact175) (dec_false fact177) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact182) (dec_true fact184) (dec_true fact186) (dec_false fact188)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow370 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact190, realises370⟩
-- 00000000000000010000110: sum(rationals, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness371 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises371 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  Core.mk_realises 3178496 (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_true fact248) (dec_false fact249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow371 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178496 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact250, realises371⟩
-- 00001110000000010000110: sum(rationals, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness376 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) := ⟨fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises376 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  Core.mk_realises 3178608 (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow376 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178608 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, fact274, realises376⟩
-- 00000000000010010000110: open-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness380 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact275, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises380 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  Core.mk_realises 3182592 (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact296) (dec_true fact297) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow380 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182592 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact299, realises380⟩
-- 00001110000010010000110: open-extension(sum(rationals, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness384 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))))) := ⟨fact300, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises384 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  Core.mk_realises 3182704 (dec_false fact300) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_true fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_true fact321) (dec_true fact322) (dec_false fact323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow384 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182704 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.PowerNatScottSpace))), inferInstance, fact324, realises384⟩
-- 00000000100101110000110: sum(sum(khalimsky-line, power-nat-scott), sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness408 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises408 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  Core.mk_realises 3205376 (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_true fact337) (dec_false fact338) (dec_true fact339) (dec_true fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_true fact346) (dec_true fact347) (dec_false fact348)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow408 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3205376 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact349, realises408⟩
-- 00000000111101110000110: sum(khalimsky-line, sum(power-nat-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness410 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact351, fact352, fact353, fact354, fact356, fact358, fact360, fact362, fact364, fact366, fact368, fact370, fact371, fact373, fact375, fact377, fact378, fact379, fact380, fact382, fact384, fact386, fact388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises410 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  Core.mk_realises 3206912 (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact356) (dec_false fact358) (dec_false fact360) (dec_false fact362) (dec_true fact364) (dec_true fact366) (dec_true fact368) (dec_true fact370) (dec_false fact371) (dec_true fact373) (dec_true fact375) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact382) (dec_true fact384) (dec_true fact386) (dec_false fact388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow410 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3206912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact390, realises410⟩
-- 00000000000111110000110: sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness411 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises411 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  Core.mk_realises 3209216 (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_true fact404) (dec_true fact405) (dec_true fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true fact411) (dec_true fact412) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow411 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact414, realises411⟩
-- 00000000100111110000110: sum(power-nat-scott, sum(nat-upper-alexandrov, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness416 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) := ⟨fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises416 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  Core.mk_realises 3209472 (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_true fact426) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow416 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3209472 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact438, realises416⟩
-- 00000000111111110000110: sum(power-nat-scott, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness418 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact350, fact439, fact440, fact441, fact355, fact357, fact359, fact361, fact363, fact365, fact367, fact369, fact442, fact372, fact374, fact376, fact443, fact444, fact445, fact381, fact383, fact385, fact387⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises418 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  Core.mk_realises 3211008 (dec_false fact350) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_false fact361) (dec_true fact363) (dec_true fact365) (dec_true fact367) (dec_true fact369) (dec_true fact442) (dec_true fact372) (dec_true fact374) (dec_true fact376) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact381) (dec_true fact383) (dec_true fact385) (dec_false fact387)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow418 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3211008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact389, realises418⟩
-- 00000000000000000001110: sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness420 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises420 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  Core.mk_realises 3670016 (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_true fact466) (dec_true fact467) (dec_false fact468)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow420 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670016 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact469, realises420⟩
-- 00001000000000000001110: sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness422 : (¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact470, fact471, fact472, fact473, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact494, fact495, fact497, fact499, fact501, fact502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises422 : Core.studyRow (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  Core.mk_realises 3670032 (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_true fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_false fact485) (dec_false fact487) (dec_false fact489) (dec_false fact491) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact497) (dec_true fact499) (dec_true fact501) (dec_false fact502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow422 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670032 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact504, realises422⟩
-- 10001000000000000001110: sum(rationals, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness423 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises423 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  Core.mk_realises 3670033 (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_true fact524) (dec_true fact525) (dec_true fact526) (dec_false fact527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow423 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670033 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact528, realises423⟩
-- 00001110000000000001110: sum(rationals, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness425 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises425 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  Core.mk_realises 3670128 (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact548) (dec_true fact549) (dec_true fact550) (dec_false fact551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow425 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670128 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact552, realises425⟩
-- 10001110000000000001110: product(poset-two-zeros, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness426 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (ℚ)))) := ⟨fact553, fact554, fact555, fact556, fact474, fact558, fact557, fact559, fact560, fact561, fact562, fact482, fact484, fact486, fact488, fact490, fact492, fact563, fact564, fact496, fact498, fact500, fact565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises426 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (ℚ)) = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  Core.mk_realises 3670129 (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact474) (dec_true fact558) (dec_true fact557) (dec_false fact559) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact482) (dec_false fact484) (dec_false fact486) (dec_false fact488) (dec_false fact490) (dec_false fact492) (dec_false fact563) (dec_false fact564) (dec_true fact496) (dec_true fact498) (dec_true fact500) (dec_false fact565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow426 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3670129 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (ℚ)), inferInstance, fact503, realises426⟩
-- 00000000000010000001110: open-extension(sum(rationals, sum(nat-upper-alexandrov, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness428 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) := ⟨fact566, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises428 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  Core.mk_realises 3674112 (dec_false fact566) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact586) (dec_true fact587) (dec_true fact588) (dec_false fact589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow428 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact590, realises428⟩
-- 10000000000010000001110: sum(nat-upper-alexandrov, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness429 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact612, fact614, fact616, fact618, fact619, fact620, fact622, fact624, fact626, fact627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises429 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  Core.mk_realises 3674113 (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact600) (dec_false fact602) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_true fact610) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_true fact626) (dec_false fact627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow429 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674113 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact629, realises429⟩
-- 00001000000010000001110: open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness430 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact630, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises430 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  Core.mk_realises 3674128 (dec_false fact630) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_true fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_false fact654)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow430 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact655, realises430⟩
-- 10001000000010000001110: sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness431 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact656, fact658, fact659, fact660, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises431 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  Core.mk_realises 3674129 (dec_true fact656) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_false fact680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow431 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674129 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))), inferInstance, fact681, realises431⟩
-- 00001110000010000001110: open-extension(sum(rationals, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness432 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact682, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises432 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  Core.mk_realises 3674224 (dec_false fact682) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_true fact703) (dec_true fact704) (dec_false fact705)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow432 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674224 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact706, realises432⟩
-- 10001110000010000001110: open-extension(product(poset-two-zeros, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness433 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) := ⟨fact591, fact657, fact707, fact708, fact661, fact709, fact710, fact599, fact601, fact603, fact605, fact607, fact609, fact611, fact613, fact615, fact617, fact711, fact712, fact621, fact623, fact625, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises433 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))) = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  Core.mk_realises 3674225 (dec_true fact591) (dec_false fact657) (dec_false fact707) (dec_false fact708) (dec_true fact661) (dec_true fact709) (dec_true fact710) (dec_false fact599) (dec_false fact601) (dec_false fact603) (dec_false fact605) (dec_false fact607) (dec_true fact609) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_false fact711) (dec_false fact712) (dec_true fact621) (dec_true fact623) (dec_true fact625) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow433 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3674225 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))), inferInstance, fact628, realises433⟩
-- 00000000000000010001110: sum(rationals, sum(nat-top-scott, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness454 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises454 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  Core.mk_realises 3702784 (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_false fact736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow454 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702784 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact737, realises454⟩
-- 10000000000000010001110: sum(rationals, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness455 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises455 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  Core.mk_realises 3702785 (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_true fact758) (dec_true fact759) (dec_false fact760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow455 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702785 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact761, realises455⟩
-- 00001000000000010001110: sum(rationals, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness456 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises456 : Core.studyRow ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  Core.mk_realises 3702800 (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_true fact782) (dec_true fact783) (dec_false fact784)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow456 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702800 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact785, realises456⟩
-- 10001000000000010001110: sum(rationals, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness457 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises457 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  Core.mk_realises 3702801 (dec_true fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow457 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702801 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact809, realises457⟩
-- 11001000000000010001110: sum(rationals, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness458 : (TopologyByExample.TDSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((ℚ) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises458 : Core.studyRow ((ℚ) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  Core.mk_realises 3702803 (dec_true fact810) (dec_true fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_true fact830) (dec_true fact831) (dec_false fact832)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow458 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702803 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (CofiniteTopology ℕ)), inferInstance, fact833, realises458⟩
-- 00001110000000010001110: sum(rationals, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness459 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises459 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  Core.mk_realises 3702896 (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_false fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow459 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702896 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact857, realises459⟩
-- 10001110000000010001110: product(pseudocircle, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness460 : (TopologyByExample.TDSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(T1Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Pseudocircle) × (ℚ)))) ∧ (Countable ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Pseudocircle) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Pseudocircle) × (ℚ)))) := ⟨fact861, fact870, fact877, fact881, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact901, fact903, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises460 : Core.studyRow ((TopologyByExample.Pseudocircle) × (ℚ)) = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  Core.mk_realises 3702897 (dec_true fact861) (dec_false fact870) (dec_false fact877) (dec_false fact881) (dec_true fact885) (dec_true fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact901) (dec_true fact903) (dec_true fact905) (dec_false fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow460 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702897 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Pseudocircle) × (ℚ)), inferInstance, fact907, realises460⟩
-- 10001110000010010001110: rationals-open-extension
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness467 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(T1Space (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ℚ)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (CompactSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ℚ))) ∧ (¬(Finite (TopologyByExample.OpenExtension ℚ))) ∧ (Countable (TopologyByExample.OpenExtension ℚ)) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ℚ)) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ℚ))) := ⟨Shared01.fact683, Shared01.fact686, fact908, fact909, Shared01.fact676, Shared01.fact687, Shared01.fact682, Shared01.fact667, Shared01.fact680, Shared01.fact668, Shared01.fact670, Shared01.fact674, Shared01.fact672, Shared01.fact678, Shared01.fact673, Shared01.fact671, Shared01.fact679, fact910, fact911, Shared01.fact675, Shared01.fact677, Shared01.fact681, Shared01.fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises467 : Core.studyRow (TopologyByExample.OpenExtension ℚ) = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  Core.mk_realises 3706993 (dec_true Shared01.fact683) (dec_false Shared01.fact686) (dec_false fact908) (dec_false fact909) (dec_true Shared01.fact676) (dec_true Shared01.fact687) (dec_true Shared01.fact682) (dec_false Shared01.fact667) (dec_false Shared01.fact680) (dec_false Shared01.fact668) (dec_false Shared01.fact670) (dec_false Shared01.fact674) (dec_true Shared01.fact672) (dec_false Shared01.fact678) (dec_false Shared01.fact673) (dec_true Shared01.fact671) (dec_false Shared01.fact679) (dec_false fact910) (dec_false fact911) (dec_true Shared01.fact675) (dec_true Shared01.fact677) (dec_true Shared01.fact681) (dec_false Shared01.fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow467 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ℚ), inferInstance, Shared01.fact684, realises467⟩
-- 11111110000000010101110: rationals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness498 : (TopologyByExample.TDSpace ℚ) ∧ (T1Space ℚ) ∧ (TopologyByExample.KCSpace ℚ) ∧ (T2Space ℚ) ∧ (TopologyByExample.DSpace ℚ) ∧ (TopologyByExample.WellFilteredSpace ℚ) ∧ (TopologyByExample.SoberSpace ℚ) ∧ (¬(AlexandrovDiscrete ℚ)) ∧ (¬(TopologyByExample.ScottTopologySpace ℚ)) ∧ (¬(TopologyByExample.BSpace ℚ)) ∧ (¬(TopologyByExample.CSpace ℚ)) ∧ (¬(TopologyByExample.CoreCompactSpace ℚ)) ∧ (¬(CompactSpace ℚ)) ∧ (¬(LocallyCompactSpace ℚ)) ∧ (¬(PrespectralSpace ℚ)) ∧ (TopologyByExample.CoherentSpace ℚ) ∧ (¬(TopologicalSpace.NoetherianSpace ℚ)) ∧ (ZeroDimensionalSpace ℚ) ∧ (¬(Finite ℚ)) ∧ (Countable ℚ) ∧ (FirstCountableTopology ℚ) ∧ (SecondCountableTopology ℚ) ∧ (¬(BaireSpace ℚ)) := ⟨Shared02.fact805, Shared02.fact797, Shared01.fact644, Shared02.fact788, Shared02.fact798, Shared01.fact665, Shared02.fact803, Shared01.fact634, Shared01.fact662, Shared01.fact636, Shared01.fact635, Shared01.fact655, Shared01.fact646, Shared02.fact790, Shared01.fact647, Shared01.fact645, Shared01.fact660, Shared01.fact666, Shared01.fact658, Shared02.fact785, Shared01.fact659, Shared01.fact663, Shared02.fact791⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises498 : Core.studyRow (ℚ) = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  Core.mk_realises 3833983 (dec_true Shared02.fact805) (dec_true Shared02.fact797) (dec_true Shared01.fact644) (dec_true Shared02.fact788) (dec_true Shared02.fact798) (dec_true Shared01.fact665) (dec_true Shared02.fact803) (dec_false Shared01.fact634) (dec_false Shared01.fact662) (dec_false Shared01.fact636) (dec_false Shared01.fact635) (dec_false Shared01.fact655) (dec_false Shared01.fact646) (dec_false Shared02.fact790) (dec_false Shared01.fact647) (dec_true Shared01.fact645) (dec_false Shared01.fact660) (dec_true Shared01.fact666) (dec_false Shared01.fact658) (dec_true Shared02.fact785) (dec_true Shared01.fact659) (dec_true Shared01.fact663) (dec_false Shared02.fact791)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow498 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3833983 : Nat).testBit i.val) :=
  ⟨(ℚ), inferInstance, Shared02.fact807, realises498⟩
-- 00001110000111110000101: sum(either-or, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness867 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (LocallyCompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Countable ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ))) := ⟨fact913, fact914, fact915, fact916, fact921, fact922, fact923, fact925, fact927, fact930, fact931, fact936, fact938, fact939, fact940, fact942, fact943, fact944, fact945, fact946, fact949, fact950, fact952⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises867 : Core.studyRow ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  Core.mk_realises 5306480 (dec_false fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_true fact921) (dec_true fact922) (dec_true fact923) (dec_false fact925) (dec_false fact927) (dec_false fact930) (dec_false fact931) (dec_true fact936) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact949) (dec_false fact950) (dec_true fact952)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow867 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5306480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact953, realises867⟩
-- 00000000000000000000111: closed-extension(sum(rationals, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness888 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises888 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  Core.mk_realises 7340032 (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_true fact975) (dec_true fact976)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow888 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340032 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact977, realises888⟩
-- 10001000000000000000111: closed-extension(sum(rationals, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness891 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact978, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises891 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  Core.mk_realises 7340049 (dec_true fact978) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow891 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340049 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1002, realises891⟩
-- 00000000000010000000111: closed-extension(open-extension(sum(rationals, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness896 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1003, fact1005, fact1007, fact1011, fact1004, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1006, fact1022, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises896 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  Core.mk_realises 7344128 (dec_false fact1003) (dec_false fact1005) (dec_false fact1007) (dec_false fact1011) (dec_false fact1004) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1006) (dec_false fact1022) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow896 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344128 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1031, realises896⟩
-- 00000000100101100000111: sum(sum(khalimsky-line, two-chains-top-scott), sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness934 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1032, fact1033, fact1034, fact1035, fact1037, fact1039, fact1041, fact1042, fact1044, fact1045, fact1046, fact1048, fact1049, fact1051, fact1053, fact1055, fact1056, fact1057, fact1058, fact1060, fact1062, fact1064, fact1067⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises934 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  Core.mk_realises 7366912 (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1037) (dec_false fact1039) (dec_false fact1041) (dec_false fact1042) (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_true fact1048) (dec_false fact1049) (dec_true fact1051) (dec_true fact1053) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1060) (dec_true fact1062) (dec_true fact1064) (dec_true fact1067)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow934 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366912 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1069, realises934⟩
-- 00001110100101100000111: sum(khalimsky-line, sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness935 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1070, fact1071, fact1072, fact1073, fact1075, fact1079, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1098⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises935 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  Core.mk_realises 7367024 (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1075) (dec_true fact1079) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083) (dec_false fact1084) (dec_false fact1085) (dec_true fact1086) (dec_false fact1087) (dec_true fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_true fact1095) (dec_true fact1096) (dec_true fact1098)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow935 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7367024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1099, realises935⟩
-- 00000000111101100000111: sum(khalimsky-line, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness937 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1109, fact1110, fact1112, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises937 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  Core.mk_realises 7368448 (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1109) (dec_true fact1110) (dec_true fact1112) (dec_true fact1114) (dec_true fact1115) (dec_false fact1116) (dec_true fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_true fact1124) (dec_true fact1125) (dec_true fact1126)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow937 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368448 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1127, realises937⟩
-- 00001110111101100000111: sum(khalimsky-line, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness938 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises938 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  Core.mk_realises 7368560 (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_true fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139) (dec_false fact1140) (dec_true fact1141) (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_true fact1149) (dec_true fact1150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow938 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7368560 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1151, realises938⟩
-- 00000000100111100000111: sum(two-chains-top-scott, sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness946 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) := ⟨fact1152, fact1154, fact1156, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1168, fact1169, fact1170, fact1171, fact1173, fact1175, fact1177, fact1178, fact1179, fact1180, fact1181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises946 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  Core.mk_realises 7371008 (dec_false fact1152) (dec_false fact1154) (dec_false fact1156) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_true fact1168) (dec_true fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1173) (dec_false fact1175) (dec_false fact1177) (dec_false fact1178) (dec_true fact1179) (dec_true fact1180) (dec_true fact1181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow946 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371008 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))), inferInstance, fact1182, realises946⟩
-- 00001110100111100000111: sum(two-chains-top-scott, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness947 : (¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact101, fact1184, fact1186, fact1188, fact1074, fact1078, fact1080, fact110, fact115, fact117, fact119, fact122, fact205, fact126, fact129, fact132, fact211, fact1190, fact1192, fact138, fact141, fact144, fact1097⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises947 : Core.studyRow ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  Core.mk_realises 7371120 (dec_false fact101) (dec_false fact1184) (dec_false fact1186) (dec_false fact1188) (dec_true fact1074) (dec_true fact1078) (dec_true fact1080) (dec_false fact110) (dec_true fact115) (dec_false fact117) (dec_false fact119) (dec_true fact122) (dec_true fact205) (dec_true fact126) (dec_true fact129) (dec_false fact132) (dec_false fact211) (dec_false fact1190) (dec_false fact1192) (dec_false fact138) (dec_true fact141) (dec_true fact144) (dec_true fact1097)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow947 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7371120 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact148, realises947⟩
-- 00000000111111100000111: sum(nat-two-tops-alexandrov, product(poset-two-zeros, power-nat-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness949 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) := ⟨fact1100, fact1153, fact1155, fact1157, fact1036, fact1038, fact1040, fact1108, fact1043, fact1111, fact1113, fact1047, fact1167, fact1050, fact1052, fact1054, fact1172, fact1174, fact1176, fact1059, fact1061, fact1063, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises949 : Core.studyRow ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  Core.mk_realises 7372544 (dec_false fact1100) (dec_false fact1153) (dec_false fact1155) (dec_false fact1157) (dec_false fact1036) (dec_false fact1038) (dec_false fact1040) (dec_false fact1108) (dec_true fact1043) (dec_true fact1111) (dec_true fact1113) (dec_true fact1047) (dec_true fact1167) (dec_true fact1050) (dec_true fact1052) (dec_false fact1054) (dec_false fact1172) (dec_false fact1174) (dec_false fact1176) (dec_false fact1059) (dec_true fact1061) (dec_true fact1063) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow949 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372544 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))), inferInstance, fact1068, realises949⟩
-- 00001110111111100000111: product(poset-two-zeros, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness950 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) := ⟨fact100, fact1183, fact1185, fact1187, fact113, fact1077, fact1076, fact109, fact114, fact165, fact112, fact121, fact204, fact125, fact128, fact131, fact210, fact1189, fact1191, fact137, fact140, fact143, fact1065⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises950 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  Core.mk_realises 7372656 (dec_false fact100) (dec_false fact1183) (dec_false fact1185) (dec_false fact1187) (dec_true fact113) (dec_true fact1077) (dec_true fact1076) (dec_false fact109) (dec_true fact114) (dec_true fact165) (dec_true fact112) (dec_true fact121) (dec_true fact204) (dec_true fact125) (dec_true fact128) (dec_false fact131) (dec_false fact210) (dec_false fact1189) (dec_false fact1191) (dec_false fact137) (dec_true fact140) (dec_true fact143) (dec_true fact1065)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow950 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)), inferInstance, fact147, realises950⟩
-- 00000000000000010000111: closed-extension(sum(rationals, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness951 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises951 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  Core.mk_realises 7372800 (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_true fact1214) (dec_true fact1215)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow951 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372800 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1216, realises951⟩
-- 00000000000010010000111: closed-extension(open-extension(sum(rationals, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness959 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1217, fact1219, fact1221, fact1225, fact1218, fact1220, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises959 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  Core.mk_realises 7376896 (dec_false fact1217) (dec_false fact1219) (dec_false fact1221) (dec_false fact1225) (dec_false fact1218) (dec_false fact1220) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_true fact1242) (dec_true fact1243) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow959 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((ℚ) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1245, realises959⟩
-- 00000000100101110000111: sum(sum(khalimsky-line, power-nat-scott), sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness996 : (¬(TopologyByExample.TDSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises996 : Core.studyRow (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  Core.mk_realises 7399680 (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_true fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_true fact1266) (dec_true fact1267) (dec_true fact1269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow996 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399680 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1270, realises996⟩
-- 00001110100101110000111: sum(khalimsky-line, sum(power-nat-scott, two-chains-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness997 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) := ⟨fact1272, fact1273, fact1274, fact1275, fact1277, fact1279, fact1281, fact1283, fact1285, fact1287, fact1289, fact1291, fact1292, fact1294, fact1296, fact1298, fact1299, fact1300, fact1301, fact1303, fact1305, fact1307, fact1309⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises997 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  Core.mk_realises 7399792 (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1277) (dec_true fact1279) (dec_true fact1281) (dec_false fact1283) (dec_true fact1285) (dec_false fact1287) (dec_false fact1289) (dec_true fact1291) (dec_false fact1292) (dec_true fact1294) (dec_true fact1296) (dec_true fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1303) (dec_true fact1305) (dec_true fact1307) (dec_true fact1309)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow997 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7399792 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))), inferInstance, fact1311, realises997⟩
-- 00000000111101110000111: sum(khalimsky-line, sum(power-nat-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness999 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1313, fact1314, fact1315, fact1316, fact1318, fact1320, fact1322, fact1324, fact1326, fact1328, fact1330, fact1332, fact1333, fact1335, fact1337, fact1339, fact1340, fact1341, fact1342, fact1344, fact1346, fact1348, fact1350⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises999 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  Core.mk_realises 7401216 (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1324) (dec_true fact1326) (dec_true fact1328) (dec_true fact1330) (dec_true fact1332) (dec_false fact1333) (dec_true fact1335) (dec_true fact1337) (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1344) (dec_true fact1346) (dec_true fact1348) (dec_true fact1350)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow999 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401216 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1352, realises999⟩
-- 00001110111101110000111: sum(khalimsky-line, power-nat-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1000 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) := ⟨Shared00.fact1029, Shared00.fact1037, Shared00.fact1022, Shared00.fact1042, fact1353, fact1354, fact1355, Shared00.fact995, fact333, Shared00.fact998, Shared00.fact1000, Shared00.fact1011, Shared00.fact1006, Shared00.fact1023, Shared00.fact1008, Shared00.fact1002, Shared00.fact1025, Shared00.fact1043, Shared00.fact1014, Shared00.fact1012, Shared00.fact1016, Shared00.fact1028, fact1268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1000 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  Core.mk_realises 7401328 (dec_false Shared00.fact1029) (dec_false Shared00.fact1037) (dec_false Shared00.fact1022) (dec_false Shared00.fact1042) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355) (dec_false Shared00.fact995) (dec_true fact333) (dec_true Shared00.fact998) (dec_true Shared00.fact1000) (dec_true Shared00.fact1011) (dec_false Shared00.fact1006) (dec_true Shared00.fact1023) (dec_true Shared00.fact1008) (dec_true Shared00.fact1002) (dec_false Shared00.fact1025) (dec_false Shared00.fact1043) (dec_false Shared00.fact1014) (dec_false Shared00.fact1012) (dec_true Shared00.fact1016) (dec_true Shared00.fact1028) (dec_true fact1268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1000 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7401328 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)), inferInstance, Shared00.fact1032, realises1000⟩
-- 00000000000111110000111: closed-extension(sum(power-nat-scott, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1001 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1356, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1001 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  Core.mk_realises 7403520 (dec_false fact1356) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1001 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PowerNatScottSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1380, realises1001⟩
-- 00000000100111110000111: sum(power-nat-scott, sum(two-chains-top-scott, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1007 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1007 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  Core.mk_realises 7403776 (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1007 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403776 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1404, realises1007⟩
-- 00001110100111110000111: sum(power-nat-scott, two-chains-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1008 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := ⟨fact1271, fact1405, fact1406, fact1407, fact1276, fact1278, fact1280, fact1282, fact1284, fact1286, fact1288, fact1290, fact1408, fact1293, fact1295, fact1297, fact1409, fact1410, fact1411, fact1302, fact1304, fact1306, fact1308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1008 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  Core.mk_realises 7403888 (dec_false fact1271) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1276) (dec_true fact1278) (dec_true fact1280) (dec_false fact1282) (dec_true fact1284) (dec_false fact1286) (dec_false fact1288) (dec_true fact1290) (dec_true fact1408) (dec_true fact1293) (dec_true fact1295) (dec_true fact1297) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1302) (dec_true fact1304) (dec_true fact1306) (dec_true fact1308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1008 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7403888 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)), inferInstance, fact1310, realises1008⟩
-- 00000000111111110000111: sum(power-nat-scott, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1010 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (CompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (PrespectralSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1312, fact1412, fact1413, fact1414, fact1317, fact1319, fact1321, fact1323, fact1325, fact1327, fact1329, fact1331, fact1415, fact1334, fact1336, fact1338, fact1416, fact1417, fact1418, fact1343, fact1345, fact1347, fact1349⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1010 : Core.studyRow ((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  Core.mk_realises 7405312 (dec_false fact1312) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1317) (dec_false fact1319) (dec_false fact1321) (dec_false fact1323) (dec_true fact1325) (dec_true fact1327) (dec_true fact1329) (dec_true fact1331) (dec_true fact1415) (dec_true fact1334) (dec_true fact1336) (dec_true fact1338) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1343) (dec_true fact1345) (dec_true fact1347) (dec_true fact1349)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1010 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7405312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PowerNatScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1351, realises1010⟩
-- 00001000000000000001111: closed-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1017 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1017 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  Core.mk_realises 7864336 (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1017 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7864336 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1442, realises1017⟩
-- 00001000000010000001111: closed-extension(open-extension(sum(product(poset-two-zeros, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1024 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1443, fact1444, fact1446, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1445, fact1462, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1024 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  Core.mk_realises 7868432 (dec_false fact1443) (dec_false fact1444) (dec_false fact1446) (dec_false fact1450) (dec_true fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_true fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1445) (dec_false fact1462) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1024 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.PosetTwoZeros) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1471, realises1024⟩
-- 10001000000010000001111: closed-extension(sum(cofinite-naturals, open-extension(product(poset-two-zeros, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1025 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ)))))) := ⟨fact1472, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1025 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))) = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  Core.mk_realises 7868433 (dec_true fact1472) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1025 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7868433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) × (ℚ))))), inferInstance, fact1497, realises1025⟩
-- 00001000000000010001111: closed-extension(sum(rationals, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1060 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1498, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1060 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  Core.mk_realises 7897104 (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1060 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897104 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1522, realises1060⟩
-- 10001000000000010001111: closed-extension(sum(rationals, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1061 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1523, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1061 : Core.studyRow (TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  Core.mk_realises 7897105 (dec_true fact1523) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_true fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1061 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897105 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((ℚ) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1547, realises1061⟩
-- 10001110000000010001111: closed-extension(rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1063 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℚ)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (ℚ)))) ∧ (Countable (TopologyByExample.ClosedExtension (ℚ))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (ℚ))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (ℚ))) := ⟨fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1063 : Core.studyRow (TopologyByExample.ClosedExtension (ℚ)) = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  Core.mk_realises 7897201 (dec_true fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_true fact1552) (dec_true fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1063 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7897201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (ℚ)), inferInstance, fact1571, realises1063⟩
-- 00001110000101110001111: sum(khalimsky-line, prime-ideal-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1075 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) := ⟨fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1075 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)) = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  Core.mk_realises 7923824 (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_true fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1075 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923824 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)), inferInstance, fact1596, realises1075⟩
-- 00000000000111110001111: sum(prime-ideal-topology, closed-ray-bounded-rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1085 : (¬(TopologyByExample.TDSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T1Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.KCSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(T2Space ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.DSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.SoberSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(AlexandrovDiscrete ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.BSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(TopologyByExample.CSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (TopologyByExample.CoreCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (CompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (LocallyCompactSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (PrespectralSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (TopologyByExample.CoherentSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(ZeroDimensionalSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (¬(Finite ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))) ∧ (Countable ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (FirstCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (SecondCountableTopology ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) ∧ (BaireSpace ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)))) := ⟨fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1085 : Core.studyRow ((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  Core.mk_realises 7927808 (dec_false fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1085 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927808 : Nat).testBit i.val) :=
  ⟨((PrimeSpectrum ℤ) ⊕ (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))), inferInstance, fact1620, realises1085⟩
-- 00001110000111110001111: open-extension(sum(khalimsky-line, prime-ideal-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1089 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ)))) := ⟨fact1621, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1089 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))) = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  Core.mk_realises 7927920 (dec_false fact1621) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1089 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927920 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (PrimeSpectrum ℤ))), inferInstance, fact1646, realises1089⟩
-- 00001110000111111001111: prime-ideal-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1103 : (¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ))) ∧ (¬(T1Space (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.KCSpace (PrimeSpectrum ℤ))) ∧ (¬(T2Space (PrimeSpectrum ℤ))) ∧ (TopologyByExample.DSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.WellFilteredSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.SoberSpace (PrimeSpectrum ℤ)) ∧ (¬(AlexandrovDiscrete (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.BSpace (PrimeSpectrum ℤ))) ∧ (¬(TopologyByExample.CSpace (PrimeSpectrum ℤ))) ∧ (TopologyByExample.CoreCompactSpace (PrimeSpectrum ℤ)) ∧ (CompactSpace (PrimeSpectrum ℤ)) ∧ (LocallyCompactSpace (PrimeSpectrum ℤ)) ∧ (PrespectralSpace (PrimeSpectrum ℤ)) ∧ (TopologyByExample.CoherentSpace (PrimeSpectrum ℤ)) ∧ (TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ)) ∧ (¬(ZeroDimensionalSpace (PrimeSpectrum ℤ))) ∧ (¬(Finite (PrimeSpectrum ℤ))) ∧ (Countable (PrimeSpectrum ℤ)) ∧ (FirstCountableTopology (PrimeSpectrum ℤ)) ∧ (SecondCountableTopology (PrimeSpectrum ℤ)) ∧ (BaireSpace (PrimeSpectrum ℤ)) := ⟨fact912, fact1648, fact1650, fact1652, fact920, fact919, fact918, fact924, fact926, fact929, fact928, fact935, fact937, fact934, fact933, fact941, fact932, fact1656, fact1649, fact1591, fact948, fact947, fact951⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1103 : Core.studyRow (PrimeSpectrum ℤ) = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  Core.mk_realises 7993456 (dec_false fact912) (dec_false fact1648) (dec_false fact1650) (dec_false fact1652) (dec_true fact920) (dec_true fact919) (dec_true fact918) (dec_false fact924) (dec_false fact926) (dec_false fact929) (dec_false fact928) (dec_true fact935) (dec_true fact937) (dec_true fact934) (dec_true fact933) (dec_true fact941) (dec_true fact932) (dec_false fact1656) (dec_false fact1649) (dec_true fact1591) (dec_true fact948) (dec_true fact947) (dec_true fact951)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1103 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7993456 : Nat).testBit i.val) :=
  ⟨(PrimeSpectrum ℤ), inferInstance, fact917, realises1103⟩
-- 10001111111111111011111: pseudocircle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1115 : (TopologyByExample.TDSpace TopologyByExample.Pseudocircle) ∧ (¬(T1Space TopologyByExample.Pseudocircle)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Pseudocircle)) ∧ (¬(T2Space TopologyByExample.Pseudocircle)) ∧ (TopologyByExample.DSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.SoberSpace TopologyByExample.Pseudocircle) ∧ (AlexandrovDiscrete TopologyByExample.Pseudocircle) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.BSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle) ∧ (CompactSpace TopologyByExample.Pseudocircle) ∧ (LocallyCompactSpace TopologyByExample.Pseudocircle) ∧ (PrespectralSpace TopologyByExample.Pseudocircle) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Pseudocircle) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.Pseudocircle) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Pseudocircle)) ∧ (Finite TopologyByExample.Pseudocircle) ∧ (Countable TopologyByExample.Pseudocircle) ∧ (FirstCountableTopology TopologyByExample.Pseudocircle) ∧ (SecondCountableTopology TopologyByExample.Pseudocircle) ∧ (BaireSpace TopologyByExample.Pseudocircle) := ⟨fact860, fact868, fact876, fact880, fact884, fact883, fact882, fact859, fact1657, fact871, fact1658, fact1660, fact878, fact1659, fact872, fact1662, fact1661, fact875, fact862, fact900, fact902, fact904, fact1663⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1115 : Core.studyRow (TopologyByExample.Pseudocircle) = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  Core.mk_realises 8257521 (dec_true fact860) (dec_false fact868) (dec_false fact876) (dec_false fact880) (dec_true fact884) (dec_true fact883) (dec_true fact882) (dec_true fact859) (dec_true fact1657) (dec_true fact871) (dec_true fact1658) (dec_true fact1660) (dec_true fact878) (dec_true fact1659) (dec_true fact872) (dec_true fact1662) (dec_true fact1661) (dec_false fact875) (dec_true fact862) (dec_true fact900) (dec_true fact902) (dec_true fact904) (dec_true fact1663)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1115 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8257521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Pseudocircle), inferInstance, fact858, realises1115⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
