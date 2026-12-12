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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp13 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp14 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp24 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp30 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp31 := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)
private noncomputable abbrev sp32 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp36 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp39 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp40 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp42 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp44 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp45 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp46 := (TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp47 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp49 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp51 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp52 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp55 := (TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp59 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)
private noncomputable abbrev sp61 := (TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp67 := (TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic15 _ _ _ Shared00.fact891 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp19)) :=
  propLogic15 _ _ _ Shared00.fact895 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic15 _ _ _ Shared00.fact888 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp19)) :=
  propLogic11 _ _ _ Shared00.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp19) :=
  propLogic22 _ _ _ Shared03.fact359 Shared00.fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp19) :=
  propLogic22 _ _ _ Shared03.fact355 Shared00.fact898 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic11 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact328 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact336 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic15 _ _ _ Shared00.fact879 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact378 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic11 _ _ _ Shared00.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp19)) :=
  propLogic11 _ _ _ Shared03.fact361 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp19)) :=
  propLogic15 _ _ _ Shared00.fact881 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp19)) :=
  propLogic11 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp19)) :=
  propLogic11 _ _ _ Shared03.fact388 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp19)) :=
  propLogic11 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp19) :=
  propLogic22 _ _ _ Shared03.fact393 Shared00.fact893 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp47) :=
  propLogic49 _ _ _ Shared03.fact985 Shared03.fact385 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp47) :=
  propLogic49 _ _ _ Shared03.fact483 Shared03.fact322 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic13 _ _ _ Shared00.fact1192 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp47)) :=
  propLogic24 _ _ _ Shared00.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp47) :=
  propLogic49 _ _ _ Shared03.fact484 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic49 _ _ _ Shared00.fact1196 Shared03.fact355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic24 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact328 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact336 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact456 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact378 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic24 _ _ _ Shared00.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp47)) :=
  propLogic24 _ _ _ Shared03.fact361 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp47)) :=
  propLogic13 _ _ _ Shared03.fact479 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp47)) :=
  propLogic24 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp47)) :=
  propLogic24 _ _ _ Shared03.fact388 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp47)) :=
  propLogic24 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp47) :=
  propLogic49 _ _ _ Shared03.fact534 Shared03.fact393 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp19)))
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
private theorem condition52 : Nonempty (sp19) := by
  have h106 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := condition51
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h106
  have h100 : Nonempty (sp19) := inferInstance
  exact h100
private theorem fact53 : ¬(T1Space (sp7)) :=
  have _h107 : Nonempty (sp19) := condition52
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp19)))
private theorem fact54 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h110 : Nonempty (sp19) := condition52
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp19)))
private theorem fact55 : ¬(T2Space (sp7)) :=
  have _h113 : Nonempty (sp19) := condition52
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp19)))
private theorem fact56 : TopologyByExample.DSpace (sp7) :=
  propLogic23 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp19)))
private theorem fact57 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic23 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp19)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp19)))
private theorem fact59 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp19)))
private theorem fact60 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic16 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp19)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp19)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp19)))
private theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic16 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp19)))
private theorem fact64 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp19)))
private theorem fact65 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic16 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp19)))
private theorem fact66 : ¬(PrespectralSpace (sp7)) :=
  propLogic16 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp19)))
private theorem fact67 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp19)))
private theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp19)))
private theorem fact69 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h142 : Nonempty (sp19) := condition52
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact70 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp19)))
private theorem fact71 : ¬(Countable (sp7)) :=
  propLogic16 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp19)))
private theorem fact72 : ¬(FirstCountableTopology (sp7)) :=
  propLogic16 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp19)))
private theorem fact73 : ¬(SecondCountableTopology (sp7)) :=
  propLogic16 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp19)))
private theorem fact74 : ¬(BaireSpace (sp7)) :=
  propLogic16 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp19)))
private theorem fact75 : T0Space (sp7) :=
  propLogic23 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp19)))
private theorem fact76 : TopologyByExample.TDSpace (sp25) :=
  propLogic23 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp47)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty (sp47) := by
  have h160 : Nonempty TopologyByExample.Telophase := condition49
  let : Nonempty TopologyByExample.Telophase := h160
  have h159 : Nonempty (sp47) := inferInstance
  exact h159
private theorem fact78 : ¬(T1Space (sp25)) :=
  have _h161 : Nonempty (sp47) := condition77
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact79 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h164 : Nonempty (sp47) := condition77
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact80 : ¬(T2Space (sp25)) :=
  have _h167 : Nonempty (sp47) := condition77
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact81 : TopologyByExample.DSpace (sp25) :=
  propLogic23 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact82 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic23 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic16 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact84 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic16 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact85 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic16 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact86 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic16 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact87 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic16 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact88 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact89 : CompactSpace (sp25) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact90 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic16 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact91 : ¬(PrespectralSpace (sp25)) :=
  propLogic16 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic16 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic16 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact94 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h196 : Nonempty (sp47) := condition77
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact95 : ¬(Finite (sp25)) :=
  propLogic16 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact96 : ¬(Countable (sp25)) :=
  propLogic16 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact97 : ¬(FirstCountableTopology (sp25)) :=
  propLogic16 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact98 : ¬(SecondCountableTopology (sp25)) :=
  propLogic16 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact99 : ¬(BaireSpace (sp25)) :=
  propLogic16 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact100 : T0Space (sp25) :=
  propLogic23 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact101 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic13 _ _ _ Shared03.fact810 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(T1Space (sp44)) :=
  propLogic13 _ _ _ Shared03.fact813 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic13 _ _ _ Shared00.fact887 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(T2Space (sp44)) :=
  propLogic24 _ _ _ Shared00.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : TopologyByExample.DSpace (sp44) :=
  propLogic49 _ _ _ Shared03.fact801 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic49 _ _ _ Shared03.fact789 Shared03.fact355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic24 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact328 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(CompactSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact336 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(PrespectralSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic49 _ _ _ Shared00.fact981 Shared03.fact345 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact378 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic24 _ _ _ Shared00.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : ¬(Finite (sp44)) :=
  propLogic24 _ _ _ Shared03.fact361 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : ¬(Countable (sp44)) :=
  propLogic13 _ _ _ Shared01.fact643 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact121 : ¬(FirstCountableTopology (sp44)) :=
  propLogic24 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact122 : ¬(SecondCountableTopology (sp44)) :=
  propLogic24 _ _ _ Shared03.fact388 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact123 : ¬(BaireSpace (sp44)) :=
  propLogic24 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact124 : T0Space (sp44) :=
  propLogic49 _ _ _ Shared03.fact800 Shared03.fact393 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact125 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic16 _ _ fact101 («conditional_rule.open-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition126 : Nonempty (sp44) := by
  have h262 : Nonempty TopologyByExample.SpecRealSpace := condition50
  let : Nonempty TopologyByExample.SpecRealSpace := h262
  have h261 : Nonempty (sp44) := inferInstance
  exact h261
private theorem fact127 : ¬(T1Space (sp21)) :=
  have _h263 : Nonempty (sp44) := condition126
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact128 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h266 : Nonempty (sp44) := condition126
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact129 : ¬(T2Space (sp21)) :=
  have _h269 : Nonempty (sp44) := condition126
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact130 : TopologyByExample.DSpace (sp21) :=
  propLogic23 _ _ fact105 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact131 : TopologyByExample.WellFilteredSpace (sp21) :=
  propLogic23 _ _ fact106 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic16 _ _ fact107 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact133 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ fact108 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact134 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic16 _ _ fact109 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact135 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ fact110 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact136 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ fact111 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact137 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic16 _ _ fact112 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact138 : CompactSpace (sp21) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact139 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic16 _ _ fact114 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact140 : ¬(PrespectralSpace (sp21)) :=
  propLogic16 _ _ fact115 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact141 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic23 _ _ fact116 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact142 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic16 _ _ fact117 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact143 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h298 : Nonempty (sp44) := condition126
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact144 : ¬(Finite (sp21)) :=
  propLogic16 _ _ fact119 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact145 : ¬(Countable (sp21)) :=
  propLogic16 _ _ fact120 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact146 : ¬(FirstCountableTopology (sp21)) :=
  propLogic16 _ _ fact121 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact147 : ¬(SecondCountableTopology (sp21)) :=
  propLogic16 _ _ fact122 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact148 : ¬(BaireSpace (sp21)) :=
  propLogic16 _ _ fact123 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact149 : T0Space (sp21) :=
  propLogic23 _ _ fact124 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact150 : ¬(T1Space (sp13)) :=
  propLogic15 _ _ _ Shared00.fact848 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic15 _ _ _ Shared00.fact838 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact152 : ¬(T2Space (sp13)) :=
  propLogic11 _ _ _ Shared00.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact153 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic11 _ _ _ Shared00.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact154 : ¬(BaireSpace (sp13)) :=
  propLogic11 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact155 : TopologyByExample.TDSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact1468 Shared03.fact385 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : T1Space (sp38) :=
  propLogic49 _ _ _ Shared03.fact1464 Shared03.fact322 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1482 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(T2Space (sp38)) :=
  propLogic24 _ _ _ Shared00.fact260 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : TopologyByExample.DSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact1480 Shared03.fact359 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact1489 Shared03.fact355 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact390 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic24 _ _ _ Shared03.fact325 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact386 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact329 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact328 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact356 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : ¬(CompactSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact336 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact327 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact169 : ¬(PrespectralSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact348 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact170 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic13 _ _ _ Shared03.fact1473 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact171 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact378 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact172 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic24 _ _ _ Shared00.fact262 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact173 : ¬(Finite (sp38)) :=
  propLogic24 _ _ _ Shared03.fact361 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact174 : Countable (sp38) :=
  propLogic49 _ _ _ Shared03.fact1479 Shared03.fact332 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact175 : ¬(FirstCountableTopology (sp38)) :=
  propLogic24 _ _ _ Shared03.fact365 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact176 : ¬(SecondCountableTopology (sp38)) :=
  propLogic24 _ _ _ Shared03.fact388 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact177 : ¬(BaireSpace (sp38)) :=
  propLogic24 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact178 : T0Space (sp38) :=
  propLogic49 _ _ _ Shared03.fact1486 Shared03.fact393 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition179 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h373 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition180 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h375 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition181 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h374 : Nonempty TopologyByExample.PosetTwoZeros := condition179
  let : Nonempty TopologyByExample.PosetTwoZeros := h374
  have h376 : Nonempty TopologyByExample.NatTopScottSpace := condition180
  let : Nonempty TopologyByExample.NatTopScottSpace := h376
  have h372 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition182 : Nonempty (sp13) := by
  have h377 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition181
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h377
  have h371 : Nonempty (sp13) := inferInstance
  exact h371
private theorem fact183 : ¬(T1Space (sp4)) :=
  have _h378 : Nonempty (sp13) := condition182
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp13)))
private theorem fact184 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h381 : Nonempty (sp13) := condition182
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp13)))
private theorem fact185 : ¬(T2Space (sp4)) :=
  have _h384 : Nonempty (sp13) := condition182
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp13)))
private theorem fact186 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h387 : Nonempty (sp13) := condition182
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact187 : ¬(BaireSpace (sp4)) :=
  propLogic16 _ _ fact154 («conditional_rule.open-extension-baire» (X := (sp13)))
private theorem fact188 : TopologyByExample.TDSpace (sp36) :=
  propLogic21 _ _ _ Shared03.fact1041 Shared03.fact392 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact189 : ¬(T1Space (sp36)) :=
  propLogic14 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact371 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact191 : ¬(T2Space (sp36)) :=
  propLogic14 _ _ _ Shared03.fact395 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact192 : TopologyByExample.DSpace (sp36) :=
  propLogic21 _ _ _ Shared03.fact486 Shared03.fact360 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact193 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic21 _ _ _ Shared03.fact1043 Shared03.fact396 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact391 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact195 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic14 _ _ _ Shared03.fact326 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact387 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact330 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact342 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact199 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact357 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact200 : ¬(CompactSpace (sp36)) :=
  propLogic19 _ _ _ Shared03.fact512 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact201 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact372 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact202 : ¬(PrespectralSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact349 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact203 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic21 _ _ _ Shared03.fact1033 Shared03.fact346 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact379 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact397 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact206 : ¬(Finite (sp36)) :=
  propLogic14 _ _ _ Shared03.fact362 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact207 : Countable (sp36) :=
  propLogic21 _ _ _ Shared03.fact522 Shared03.fact358 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact208 : ¬(FirstCountableTopology (sp36)) :=
  propLogic14 _ _ _ Shared03.fact366 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact209 : ¬(SecondCountableTopology (sp36)) :=
  propLogic14 _ _ _ Shared03.fact389 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact210 : ¬(BaireSpace (sp36)) :=
  propLogic14 _ _ _ Shared03.fact341 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact211 : T0Space (sp36) :=
  propLogic21 _ _ _ Shared03.fact535 Shared03.fact394 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact212 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact1215 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(T1Space (sp30)) :=
  propLogic14 _ _ _ Shared00.fact872 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact865 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(T2Space (sp30)) :=
  propLogic14 _ _ _ Shared00.fact873 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact1195 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact1222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact1212 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact220 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact219 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact221 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact222 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact223 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic68 _ _ _ fact220 fact222 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact224 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact225 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic19 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact227 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact228 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact229 : T2Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact228 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact230 : T1Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact231 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact232 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic10 _ _ _ fact231 fact224 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic19 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact235 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact236 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact237 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact238 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact239 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ _ fact234 fact238 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact240 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact241 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic19 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic48 _ _ _ fact229 fact236 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact243 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact244 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact245 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic19 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact247 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ _ fact246 fact243 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact248 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic19 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact249 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact221 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact250 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact251 : ¬(CompactSpace (sp30)) :=
  propLogic19 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact252 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic19 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact253 : ¬(PrespectralSpace (sp30)) :=
  propLogic19 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact254 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic14 _ _ _ Shared03.fact1174 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact255 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic19 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic19 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact258 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact250 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact259 : ¬(Finite (sp30)) :=
  propLogic19 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact260 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact261 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic87 _ _ fact260 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact262 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact261 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact263 : ¬(Countable (sp30)) :=
  propLogic19 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact265 : FirstCountableTopology (sp30) :=
  propLogic21 _ _ _ fact264 Shared03.fact1202 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact267 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic87 _ _ fact266 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact268 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact269 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact268 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact270 : ¬(SecondCountableTopology (sp30)) :=
  propLogic19 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : ¬(BaireSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact857 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : T0Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact273 : T0Space (sp30) :=
  propLogic21 _ _ _ fact272 Shared03.fact1220 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : TopologyByExample.TDSpace (sp43) :=
  propLogic21 _ _ _ fact231 Shared03.fact1014 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(T1Space (sp43)) :=
  propLogic14 _ _ _ Shared03.fact1017 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact276 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact1002 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(T2Space (sp43)) :=
  propLogic14 _ _ _ Shared03.fact1019 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact278 : ¬(TopologyByExample.DSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact997 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact1020 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact1013 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic19 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic19 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic19 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic19 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic19 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact286 : ¬(CompactSpace (sp43)) :=
  propLogic19 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic19 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact288 : ¬(PrespectralSpace (sp43)) :=
  propLogic19 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact988 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact290 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic19 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic19 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(Finite (sp43)) :=
  propLogic19 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(Countable (sp43)) :=
  propLogic19 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : FirstCountableTopology (sp43) :=
  propLogic21 _ _ _ fact264 Shared03.fact1000 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(SecondCountableTopology (sp43)) :=
  propLogic19 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(BaireSpace (sp43)) :=
  propLogic14 _ _ _ Shared03.fact984 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : T0Space (sp43) :=
  propLogic21 _ _ _ fact272 Shared03.fact1015 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact298 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact299 : ¬(T1Space (sp14)) :=
  propLogic14 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact300 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact301 : ¬(T2Space (sp14)) :=
  propLogic14 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact303 : TopologyByExample.DSpace (sp59) :=
  propLogic29 _ _ _ fact302 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact304 : TopologyByExample.DSpace (sp14) :=
  propLogic21 _ _ _ fact303 Shared03.fact489 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact541 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact306 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact307 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic14 _ _ _ Shared03.fact441 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact519 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact450 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact453 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty TopologyByExample.HalfDisc := by
  have h625 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h627
private theorem fact313 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h626 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic19 _ _ _ fact247 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact314 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic19 _ _ _ fact313 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(CompactSpace (sp59)) :=
  have _h633 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic19 _ _ _ fact250 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact316 : ¬(CompactSpace (sp14)) :=
  propLogic19 _ _ _ fact315 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(LocallyCompactSpace (sp59)) :=
  have _h639 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic99 _ _ _ fact243 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact318 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic19 _ _ _ fact317 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : ¬(PrespectralSpace (sp59)) :=
  have _h645 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h646 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic19 _ _ _ fact239 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact320 : ¬(PrespectralSpace (sp14)) :=
  propLogic19 _ _ _ fact319 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact321 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h651 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h652 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic59 _ _ _ _ _ Shared03.fact1171 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact322 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic19 _ _ _ fact321 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact323 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h657 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h658 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact91 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact324 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic19 _ _ _ fact323 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact325 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact748 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact326 : ¬(Finite (sp14)) :=
  propLogic14 _ _ _ Shared03.fact495 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact327 : ¬(Countable (sp59)) :=
  have _h667 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h668 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact85 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact328 : ¬(Countable (sp14)) :=
  propLogic19 _ _ _ fact327 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact329 : FirstCountableTopology (sp59) :=
  propLogic29 _ _ _ fact264 Shared03.fact1201 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact330 : FirstCountableTopology (sp14) :=
  propLogic21 _ _ _ fact329 Shared03.fact506 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact331 : ¬(SecondCountableTopology (sp59)) :=
  have _h677 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic25 _ _ fact269 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : ¬(SecondCountableTopology (sp14)) :=
  propLogic19 _ _ _ fact331 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact333 : ¬(BaireSpace (sp14)) :=
  propLogic14 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact334 : T0Space (sp59) :=
  propLogic29 _ _ _ fact272 Shared03.fact1219 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact335 : T0Space (sp14) :=
  propLogic21 _ _ _ fact334 Shared03.fact538 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact336 : TopologyByExample.TDSpace (sp35) :=
  propLogic22 _ _ _ fact231 Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact337 : ¬(T1Space (sp35)) :=
  propLogic15 _ _ _ Shared02.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact338 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic15 _ _ _ Shared02.fact751 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact339 : ¬(T2Space (sp35)) :=
  propLogic15 _ _ _ Shared02.fact767 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact340 : TopologyByExample.DSpace (sp35) :=
  propLogic22 _ _ _ fact302 Shared02.fact743 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact341 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic15 _ _ _ Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact342 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic15 _ _ _ Shared02.fact759 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact343 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic11 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact344 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic11 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact345 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic11 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact346 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic11 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact347 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic11 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact348 : ¬(CompactSpace (sp35)) :=
  propLogic11 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact349 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic11 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact350 : ¬(PrespectralSpace (sp35)) :=
  propLogic11 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact351 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic15 _ _ _ Shared02.fact733 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact352 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic11 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact353 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic11 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact354 : ¬(Finite (sp35)) :=
  propLogic11 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact355 : ¬(Countable (sp35)) :=
  propLogic11 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact356 : FirstCountableTopology (sp35) :=
  propLogic22 _ _ _ fact264 Shared02.fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact357 : ¬(SecondCountableTopology (sp35)) :=
  propLogic11 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact358 : ¬(BaireSpace (sp35)) :=
  propLogic15 _ _ _ Shared02.fact730 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact359 : T0Space (sp35) :=
  propLogic22 _ _ _ fact272 Shared02.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact360 : TopologyByExample.TDSpace (sp45) :=
  propLogic22 _ _ _ fact231 Shared02.fact525 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact361 : T1Space (sp45) :=
  propLogic22 _ _ _ fact230 Shared02.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic15 _ _ _ Shared02.fact716 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact363 : ¬(T2Space (sp45)) :=
  propLogic15 _ _ _ Shared02.fact719 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact364 : TopologyByExample.DSpace (sp45) :=
  propLogic22 _ _ _ fact302 Shared02.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic15 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact366 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic15 _ _ _ Shared02.fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact367 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic11 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic11 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic11 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic11 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact371 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic11 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact372 : ¬(CompactSpace (sp45)) :=
  propLogic11 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact373 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic11 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact374 : ¬(PrespectralSpace (sp45)) :=
  propLogic11 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic15 _ _ _ Shared02.fact499 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic11 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic11 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact378 : ¬(Finite (sp45)) :=
  propLogic11 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact379 : ¬(Countable (sp45)) :=
  propLogic11 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact380 : FirstCountableTopology (sp45) :=
  propLogic22 _ _ _ fact264 Shared02.fact510 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact381 : ¬(SecondCountableTopology (sp45)) :=
  propLogic11 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact382 : ¬(BaireSpace (sp45)) :=
  propLogic15 _ _ _ Shared02.fact495 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact383 : T0Space (sp45) :=
  propLogic22 _ _ _ fact272 Shared02.fact528 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact384 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic16 _ _ fact212 («conditional_rule.open-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition385 : Nonempty (sp30) := by
  have h786 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h786
  have h785 : Nonempty (sp30) := inferInstance
  exact h785
private theorem fact386 : ¬(T1Space (sp11)) :=
  have _h787 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp30)))
private theorem fact387 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h790 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp30)))
private theorem fact388 : ¬(T2Space (sp11)) :=
  have _h793 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp30)))
private theorem fact389 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic16 _ _ fact216 («conditional_rule.open-extension-d-space» (X := (sp30)))
private theorem fact390 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic16 _ _ fact217 («conditional_rule.open-extension-well-filtered» (X := (sp30)))
private theorem fact391 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic16 _ _ fact218 («conditional_rule.open-extension-sober» (X := (sp30)))
private theorem fact392 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic16 _ _ fact225 («conditional_rule.open-extension-alexandrov» (X := (sp30)))
private theorem fact393 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic16 _ _ fact233 («conditional_rule.open-extension-scott» (X := (sp30)))
private theorem fact394 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic16 _ _ fact241 («conditional_rule.open-extension-b-space» (X := (sp30)))
private theorem fact395 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic16 _ _ fact245 («conditional_rule.open-extension-c-space» (X := (sp30)))
private theorem fact396 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic16 _ _ fact248 («conditional_rule.open-extension-core-compact» (X := (sp30)))
private theorem fact397 : CompactSpace (sp11) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp30)))
private theorem fact398 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic16 _ _ fact252 («conditional_rule.open-extension-locally-compact» (X := (sp30)))
private theorem fact399 : ¬(PrespectralSpace (sp11)) :=
  propLogic16 _ _ fact253 («conditional_rule.open-extension-compact-open-basis» (X := (sp30)))
private theorem fact400 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic16 _ _ fact254 («conditional_rule.open-extension-coherent» (X := (sp30)))
private theorem fact401 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic16 _ _ fact256 («conditional_rule.open-extension-noetherian» (X := (sp30)))
private theorem fact402 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h822 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact403 : ¬(Finite (sp11)) :=
  propLogic16 _ _ fact259 («conditional_rule.open-extension-finite» (X := (sp30)))
private theorem fact404 : ¬(Countable (sp11)) :=
  propLogic16 _ _ fact263 («conditional_rule.open-extension-countable» (X := (sp30)))
private theorem fact405 : FirstCountableTopology (sp11) :=
  propLogic23 _ _ fact265 («conditional_rule.open-extension-first-countable» (X := (sp30)))
private theorem fact406 : ¬(SecondCountableTopology (sp11)) :=
  propLogic16 _ _ fact270 («conditional_rule.open-extension-second-countable» (X := (sp30)))
private theorem fact407 : ¬(BaireSpace (sp11)) :=
  propLogic16 _ _ fact271 («conditional_rule.open-extension-baire» (X := (sp30)))
private theorem fact408 : T0Space (sp11) :=
  propLogic23 _ _ fact273 («conditional_rule.open-extension-t0» (X := (sp30)))
private theorem fact409 : TopologyByExample.TDSpace (sp20) :=
  propLogic23 _ _ fact274 («conditional_rule.open-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition410 : Nonempty (sp43) := by
  have h840 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h840
  have h839 : Nonempty (sp43) := inferInstance
  exact h839
private theorem fact411 : ¬(T1Space (sp20)) :=
  have _h841 : Nonempty (sp43) := condition410
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h844 : Nonempty (sp43) := condition410
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact413 : ¬(T2Space (sp20)) :=
  have _h847 : Nonempty (sp43) := condition410
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact414 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic16 _ _ fact278 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic16 _ _ fact279 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic16 _ _ fact280 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic16 _ _ fact281 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic16 _ _ fact282 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic16 _ _ fact283 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic16 _ _ fact284 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact421 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic16 _ _ fact285 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact422 : CompactSpace (sp20) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact423 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic16 _ _ fact287 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact424 : ¬(PrespectralSpace (sp20)) :=
  propLogic16 _ _ fact288 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact425 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic16 _ _ fact289 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic16 _ _ fact290 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h876 : Nonempty (sp43) := condition410
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact428 : ¬(Finite (sp20)) :=
  propLogic16 _ _ fact292 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact429 : ¬(Countable (sp20)) :=
  propLogic16 _ _ fact293 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact430 : FirstCountableTopology (sp20) :=
  propLogic23 _ _ fact294 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact431 : ¬(SecondCountableTopology (sp20)) :=
  propLogic16 _ _ fact295 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact432 : ¬(BaireSpace (sp20)) :=
  propLogic16 _ _ fact296 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact433 : T0Space (sp20) :=
  propLogic23 _ _ fact297 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact434 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic16 _ _ fact298 («conditional_rule.open-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty (sp59) := by
  have h895 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h895
  have h896 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h896
  have h894 : Nonempty (sp59) := inferInstance
  exact h894
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition436 : Nonempty (sp14) := by
  have h897 : Nonempty (sp59) := condition435
  let : Nonempty (sp59) := h897
  have h893 : Nonempty (sp14) := inferInstance
  exact h893
private theorem fact437 : ¬(T1Space (sp5)) :=
  have _h898 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp14)))
private theorem fact438 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h901 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp14)))
private theorem fact439 : ¬(T2Space (sp5)) :=
  have _h904 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp14)))
private theorem fact440 : TopologyByExample.DSpace (sp5) :=
  propLogic23 _ _ fact304 («conditional_rule.open-extension-d-space» (X := (sp14)))
private theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ fact305 («conditional_rule.open-extension-well-filtered» (X := (sp14)))
private theorem fact442 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ fact306 («conditional_rule.open-extension-sober» (X := (sp14)))
private theorem fact443 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact307 («conditional_rule.open-extension-alexandrov» (X := (sp14)))
private theorem fact444 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic16 _ _ fact308 («conditional_rule.open-extension-scott» (X := (sp14)))
private theorem fact445 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ fact309 («conditional_rule.open-extension-b-space» (X := (sp14)))
private theorem fact446 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ fact310 («conditional_rule.open-extension-c-space» (X := (sp14)))
private theorem fact447 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic16 _ _ fact314 («conditional_rule.open-extension-core-compact» (X := (sp14)))
private theorem fact448 : CompactSpace (sp5) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp14)))
private theorem fact449 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic16 _ _ fact318 («conditional_rule.open-extension-locally-compact» (X := (sp14)))
private theorem fact450 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ fact320 («conditional_rule.open-extension-compact-open-basis» (X := (sp14)))
private theorem fact451 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ fact322 («conditional_rule.open-extension-coherent» (X := (sp14)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ fact324 («conditional_rule.open-extension-noetherian» (X := (sp14)))
private theorem fact453 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h933 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact454 : ¬(Finite (sp5)) :=
  propLogic16 _ _ fact326 («conditional_rule.open-extension-finite» (X := (sp14)))
private theorem fact455 : ¬(Countable (sp5)) :=
  propLogic16 _ _ fact328 («conditional_rule.open-extension-countable» (X := (sp14)))
private theorem fact456 : FirstCountableTopology (sp5) :=
  propLogic23 _ _ fact330 («conditional_rule.open-extension-first-countable» (X := (sp14)))
private theorem fact457 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ fact332 («conditional_rule.open-extension-second-countable» (X := (sp14)))
private theorem fact458 : ¬(BaireSpace (sp5)) :=
  propLogic16 _ _ fact333 («conditional_rule.open-extension-baire» (X := (sp14)))
private theorem fact459 : T0Space (sp5) :=
  propLogic23 _ _ fact335 («conditional_rule.open-extension-t0» (X := (sp14)))
private theorem fact460 : TopologyByExample.TDSpace (sp23) :=
  propLogic23 _ _ fact360 («conditional_rule.open-extension-t-d» (X := (sp45)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition461 : Nonempty (sp45) := by
  have h951 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h951
  have h950 : Nonempty (sp45) := inferInstance
  exact h950
private theorem fact462 : ¬(T1Space (sp23)) :=
  have _h952 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact463 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have _h955 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact464 : ¬(T2Space (sp23)) :=
  have _h958 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact465 : TopologyByExample.DSpace (sp23) :=
  propLogic23 _ _ fact364 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact466 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic16 _ _ fact365 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact467 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic16 _ _ fact366 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact468 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic16 _ _ fact367 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact469 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic16 _ _ fact368 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact470 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ fact369 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic16 _ _ fact370 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact472 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic16 _ _ fact371 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact473 : CompactSpace (sp23) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact474 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic16 _ _ fact373 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact475 : ¬(PrespectralSpace (sp23)) :=
  propLogic16 _ _ fact374 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact476 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic16 _ _ fact375 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact477 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic16 _ _ fact376 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact478 : ¬(ZeroDimensionalSpace (sp23)) :=
  have _h987 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact479 : ¬(Finite (sp23)) :=
  propLogic16 _ _ fact378 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact480 : ¬(Countable (sp23)) :=
  propLogic16 _ _ fact379 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact481 : FirstCountableTopology (sp23) :=
  propLogic23 _ _ fact380 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact482 : ¬(SecondCountableTopology (sp23)) :=
  propLogic16 _ _ fact381 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact483 : ¬(BaireSpace (sp23)) :=
  propLogic16 _ _ fact382 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact484 : T0Space (sp23) :=
  propLogic23 _ _ fact383 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact485 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(T1Space (sp12)) :=
  propLogic14 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(T2Space (sp12)) :=
  propLogic14 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : T2Space TopologyByExample.Helly.Space := inferInstance
private theorem fact490 : T1Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
private theorem fact491 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact492 : TopologyByExample.DSpace (sp57) :=
  propLogic29 _ _ _ fact491 Shared02.fact86 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact493 : TopologyByExample.DSpace (sp12) :=
  propLogic21 _ _ _ fact492 Shared03.fact489 («conditional_rule.sum-d-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact541 («conditional_rule.sum-well-filtered» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic14 _ _ _ Shared03.fact441 («conditional_rule.sum-alexandrov» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact497 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact519 («conditional_rule.sum-scott» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact498 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact450 («conditional_rule.sum-b-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact499 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact453 («conditional_rule.sum-c-space» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact500 : CompactSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact501 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact502 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic20 _ _ _ fact489 fact501 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
private theorem fact503 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic20 _ _ _ fact502 fact501 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact504 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact503 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact505 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic29 _ _ _ fact504 Shared03.fact1188 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact506 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic21 _ _ _ fact505 Shared03.fact737 («conditional_rule.sum-core-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact507 : CompactSpace (sp57) :=
  propLogic29 _ _ _ fact500 Shared02.fact83 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact508 : CompactSpace (sp12) :=
  propLogic21 _ _ _ fact507 Shared03.fact731 («conditional_rule.sum-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact509 : LocallyCompactSpace (sp57) :=
  propLogic29 _ _ _ fact503 Shared03.fact1187 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact510 : LocallyCompactSpace (sp12) :=
  propLogic21 _ _ _ fact509 Shared03.fact741 («conditional_rule.sum-locally-compact» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact511 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
private theorem fact512 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
private theorem fact513 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact512 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact514 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact513 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
private theorem fact515 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
private theorem fact516 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact515 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact517 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic31 _ _ _ fact514 fact516 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
private theorem fact518 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic2 _ _ _ fact511 fact517 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition519 : Nonempty TopologyByExample.Helly.Space := by
  have h1063 : Nonempty TopologyByExample.Helly.Space := inferInstance
  exact h1063
private theorem fact520 : ¬(PrespectralSpace (sp57)) :=
  have _h1064 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h1065 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic19 _ _ _ fact518 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact521 : ¬(PrespectralSpace (sp12)) :=
  propLogic19 _ _ _ fact520 («conditional_rule.sum-compact-open-basis» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp57)) :=
  have _h1070 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h1071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic59 _ _ _ _ _ Shared03.fact1171 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact523 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic19 _ _ _ fact522 («conditional_rule.sum-coherent» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  have _h1076 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h1077 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact91 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact525 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic19 _ _ _ fact524 («conditional_rule.sum-noetherian» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact748 («conditional_rule.sum-zero-dimensional» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : ¬(Finite (sp12)) :=
  propLogic14 _ _ _ Shared03.fact495 («conditional_rule.sum-finite» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : ¬(Countable (sp57)) :=
  have _h1086 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h1087 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact85 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact529 : ¬(Countable (sp12)) :=
  propLogic19 _ _ _ fact528 («conditional_rule.sum-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
private theorem fact531 : FirstCountableTopology (sp57) :=
  propLogic29 _ _ _ fact530 Shared03.fact1201 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : FirstCountableTopology (sp12) :=
  propLogic21 _ _ _ fact531 Shared03.fact506 («conditional_rule.sum-first-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
private theorem fact534 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact533 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact535 : ¬(SecondCountableTopology (sp57)) :=
  have _h1098 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic25 _ _ fact534 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact536 : ¬(SecondCountableTopology (sp12)) :=
  propLogic19 _ _ _ fact535 («conditional_rule.sum-second-countable» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : ¬(BaireSpace (sp12)) :=
  propLogic14 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : T0Space TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
private theorem fact539 : T0Space (sp57) :=
  propLogic29 _ _ _ fact538 Shared03.fact1219 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact540 : T0Space (sp12) :=
  propLogic21 _ _ _ fact539 Shared03.fact538 («conditional_rule.sum-t0» (X := (sp57)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact541 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact490 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
private theorem fact542 : TopologyByExample.TDSpace (sp34) :=
  propLogic22 _ _ _ fact541 Shared02.fact762 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact543 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared02.fact765 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact544 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact751 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact545 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared02.fact767 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact546 : TopologyByExample.DSpace (sp34) :=
  propLogic22 _ _ _ fact491 Shared02.fact743 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact547 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact768 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact548 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact759 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact549 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
private theorem fact550 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
private theorem fact551 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact533 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
private theorem fact552 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic48 _ _ _ fact550 fact551 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
private theorem fact553 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic30 _ _ _ fact490 fact552 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
private theorem fact554 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic11 _ _ _ fact553 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact555 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact541 fact553 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact556 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic11 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact557 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic10 _ _ _ fact541 fact553 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
private theorem fact558 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
private theorem fact559 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic11 _ _ _ fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact560 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic11 _ _ _ fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact561 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic22 _ _ _ fact504 Shared02.fact739 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact562 : CompactSpace (sp34) :=
  propLogic22 _ _ _ fact500 Shared02.fact735 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact563 : LocallyCompactSpace (sp34) :=
  propLogic22 _ _ _ fact503 Shared02.fact752 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact564 : ¬(PrespectralSpace (sp34)) :=
  propLogic11 _ _ _ fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact565 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact733 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact566 : TopologyByExample.SoberSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Helly.Space)))
private theorem fact567 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic113 _ _ _ _ fact566 fact530 fact551 (fun _ _ _ ↦ «conditional_rule.noetherian-sober-first-countable-implies-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic11 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact569 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic11 _ _ _ fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact570 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
private theorem fact571 : ¬(Finite (sp34)) :=
  propLogic11 _ _ _ fact570 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact572 : ¬(Countable (sp34)) :=
  propLogic11 _ _ _ fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact573 : FirstCountableTopology (sp34) :=
  propLogic22 _ _ _ fact530 Shared02.fact749 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact574 : ¬(SecondCountableTopology (sp34)) :=
  propLogic11 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact575 : ¬(BaireSpace (sp34)) :=
  propLogic15 _ _ _ Shared02.fact730 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact576 : T0Space (sp34) :=
  propLogic22 _ _ _ fact538 Shared02.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact577 : TopologyByExample.TDSpace (sp41) :=
  propLogic22 _ _ _ fact541 Shared02.fact525 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact578 : T1Space (sp41) :=
  propLogic22 _ _ _ fact490 Shared02.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact579 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic15 _ _ _ Shared02.fact716 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact580 : ¬(T2Space (sp41)) :=
  propLogic15 _ _ _ Shared02.fact719 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact581 : TopologyByExample.DSpace (sp41) :=
  propLogic22 _ _ _ fact491 Shared02.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic15 _ _ _ Shared02.fact532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact583 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic15 _ _ _ Shared02.fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact584 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic11 _ _ _ fact553 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic11 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic11 _ _ _ fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic11 _ _ _ fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic22 _ _ _ fact504 Shared02.fact715 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact589 : CompactSpace (sp41) :=
  propLogic22 _ _ _ fact500 Shared02.fact709 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact590 : LocallyCompactSpace (sp41) :=
  propLogic22 _ _ _ fact503 Shared02.fact717 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact591 : ¬(PrespectralSpace (sp41)) :=
  propLogic11 _ _ _ fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact592 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic15 _ _ _ Shared02.fact499 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact593 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic11 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic11 _ _ _ fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : ¬(Finite (sp41)) :=
  propLogic11 _ _ _ fact570 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : ¬(Countable (sp41)) :=
  propLogic11 _ _ _ fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : FirstCountableTopology (sp41) :=
  propLogic22 _ _ _ fact530 Shared02.fact510 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : ¬(SecondCountableTopology (sp41)) :=
  propLogic11 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(BaireSpace (sp41)) :=
  propLogic15 _ _ _ Shared02.fact495 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : T0Space (sp41) :=
  propLogic22 _ _ _ fact538 Shared02.fact528 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact1214 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact602 : ¬(T1Space (sp63)) :=
  propLogic24 _ _ _ Shared00.fact871 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact603 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic24 _ _ _ Shared00.fact944 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact604 : ¬(T2Space (sp63)) :=
  propLogic24 _ _ _ Shared00.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact605 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact405 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact606 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact424 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact607 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic24 _ _ _ Shared03.fact425 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact608 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact610 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact611 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact612 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic13 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact613 : ¬(CompactSpace (sp63)) :=
  propLogic13 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact614 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic13 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact615 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact616 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact234 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact617 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic49 _ _ _ fact616 Shared03.fact398 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact619 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic13 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact620 : ¬(Finite (sp63)) :=
  propLogic13 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact621 : ¬(Countable (sp63)) :=
  propLogic13 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact622 : FirstCountableTopology (sp63) :=
  propLogic49 _ _ _ fact264 Shared03.fact410 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact623 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact624 : ¬(BaireSpace (sp63)) :=
  propLogic24 _ _ _ Shared01.fact1207 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact625 : T0Space (sp63) :=
  propLogic49 _ _ _ fact272 Shared03.fact423 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact626 : TopologyByExample.TDSpace (sp64) :=
  propLogic49 _ _ _ fact231 Shared03.fact707 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact627 : ¬(T1Space (sp64)) :=
  propLogic24 _ _ _ Shared03.fact1016 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic24 _ _ _ Shared03.fact1001 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact629 : ¬(T2Space (sp64)) :=
  propLogic24 _ _ _ Shared03.fact1018 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic24 _ _ _ Shared03.fact996 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact631 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic24 _ _ _ Shared03.fact1011 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic24 _ _ _ Shared03.fact1012 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic13 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact634 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic13 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact635 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact637 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic13 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : ¬(CompactSpace (sp64)) :=
  propLogic13 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact639 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic13 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact640 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic49 _ _ _ fact616 Shared02.fact1076 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact642 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic13 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact644 : ¬(Finite (sp64)) :=
  propLogic13 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact645 : ¬(Countable (sp64)) :=
  propLogic13 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact646 : FirstCountableTopology (sp64) :=
  propLogic49 _ _ _ fact264 Shared03.fact693 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : ¬(SecondCountableTopology (sp64)) :=
  propLogic13 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact648 : ¬(BaireSpace (sp64)) :=
  propLogic24 _ _ _ Shared03.fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : T0Space (sp64) :=
  propLogic49 _ _ _ fact272 Shared03.fact706 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(T1Space (sp48)) :=
  propLogic15 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : ¬(T2Space (sp48)) :=
  propLogic15 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : TopologyByExample.DSpace (sp48) :=
  propLogic22 _ _ _ fact302 Shared03.fact489 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact541 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic11 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic11 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic11 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic11 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic11 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : ¬(CompactSpace (sp48)) :=
  propLogic11 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic11 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : ¬(PrespectralSpace (sp48)) :=
  propLogic11 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic22 _ _ _ fact616 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic11 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic11 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : ¬(Finite (sp48)) :=
  propLogic11 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : ¬(Countable (sp48)) :=
  propLogic11 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : FirstCountableTopology (sp48) :=
  propLogic22 _ _ _ fact264 Shared03.fact506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(SecondCountableTopology (sp48)) :=
  propLogic11 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(BaireSpace (sp48)) :=
  propLogic15 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : T0Space (sp48) :=
  propLogic22 _ _ _ fact272 Shared03.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : TopologyByExample.TDSpace (sp52) :=
  propLogic49 _ _ _ fact231 Shared01.fact373 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact675 : ¬(T1Space (sp52)) :=
  propLogic24 _ _ _ Shared01.fact375 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp52)) :=
  propLogic24 _ _ _ Shared01.fact368 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact677 : ¬(T2Space (sp52)) :=
  propLogic24 _ _ _ Shared01.fact376 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact678 : TopologyByExample.DSpace (sp52) :=
  propLogic49 _ _ _ fact302 Shared01.fact365 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic24 _ _ _ Shared01.fact377 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic24 _ _ _ Shared01.fact372 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact681 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic13 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic13 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic13 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic13 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact685 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic13 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact686 : ¬(CompactSpace (sp52)) :=
  propLogic13 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact687 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic13 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact688 : ¬(PrespectralSpace (sp52)) :=
  propLogic13 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact689 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic49 _ _ _ fact616 Shared01.fact361 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic13 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp52)) :=
  propLogic13 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact692 : ¬(Finite (sp52)) :=
  propLogic13 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact693 : ¬(Countable (sp52)) :=
  propLogic13 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact694 : FirstCountableTopology (sp52) :=
  propLogic49 _ _ _ fact264 Shared01.fact367 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact695 : ¬(SecondCountableTopology (sp52)) :=
  propLogic13 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact696 : ¬(BaireSpace (sp52)) :=
  propLogic24 _ _ _ Shared01.fact359 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact697 : T0Space (sp52) :=
  propLogic49 _ _ _ fact272 Shared01.fact374 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact698 : TopologyByExample.TDSpace (sp68) :=
  propLogic21 _ _ _ fact231 Shared03.fact517 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : T1Space (sp68) :=
  propLogic21 _ _ _ fact230 Shared03.fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : ¬(T2Space (sp68)) :=
  propLogic14 _ _ _ Shared03.fact744 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact702 : TopologyByExample.DSpace (sp68) :=
  propLogic21 _ _ _ fact302 Shared03.fact445 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact447 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic14 _ _ _ Shared03.fact439 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact518 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact449 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact448 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(TopologyByExample.CoreCompactSpace (sp68)) :=
  propLogic19 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : ¬(CompactSpace (sp68)) :=
  propLogic19 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(LocallyCompactSpace (sp68)) :=
  propLogic19 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact712 : ¬(PrespectralSpace (sp68)) :=
  propLogic19 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic21 _ _ _ fact616 Shared01.fact205 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic19 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : ¬(Finite (sp68)) :=
  propLogic14 _ _ _ Shared03.fact494 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : ¬(Countable (sp68)) :=
  propLogic19 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact718 : FirstCountableTopology (sp68) :=
  propLogic21 _ _ _ fact264 Shared03.fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : ¬(SecondCountableTopology (sp68)) :=
  propLogic19 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact720 : ¬(BaireSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact725 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact721 : T0Space (sp68) :=
  propLogic21 _ _ _ fact272 Shared03.fact537 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact722 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic16 _ _ fact601 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition723 : Nonempty (sp63) := by
  have h1473 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h1473
  have h1472 : Nonempty (sp63) := inferInstance
  exact h1472
private theorem fact724 : ¬(T1Space (sp42)) :=
  have _h1474 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact725 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h1477 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact726 : ¬(T2Space (sp42)) :=
  have _h1480 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact727 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic16 _ _ fact605 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact728 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic16 _ _ fact606 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact729 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic16 _ _ fact607 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ fact608 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact731 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic16 _ _ fact609 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic16 _ _ fact610 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic16 _ _ fact611 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact734 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic16 _ _ fact612 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact735 : CompactSpace (sp42) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact736 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic16 _ _ fact614 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact737 : ¬(PrespectralSpace (sp42)) :=
  propLogic16 _ _ fact615 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact738 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic23 _ _ fact617 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact739 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic16 _ _ fact618 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact740 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h1509 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact741 : ¬(Finite (sp42)) :=
  propLogic16 _ _ fact620 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact742 : ¬(Countable (sp42)) :=
  propLogic16 _ _ fact621 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact743 : FirstCountableTopology (sp42) :=
  propLogic23 _ _ fact622 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact744 : ¬(SecondCountableTopology (sp42)) :=
  propLogic16 _ _ fact623 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact745 : ¬(BaireSpace (sp42)) :=
  propLogic16 _ _ fact624 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact746 : T0Space (sp42) :=
  propLogic23 _ _ fact625 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact747 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic16 _ _ fact650 («conditional_rule.open-extension-t-d» (X := (sp48)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition748 : Nonempty (sp48) := by
  have h1527 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h1527
  have h1526 : Nonempty (sp48) := inferInstance
  exact h1526
private theorem fact749 : ¬(T1Space (sp27)) :=
  have _h1528 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact750 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h1531 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact751 : ¬(T2Space (sp27)) :=
  have _h1534 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact752 : TopologyByExample.DSpace (sp27) :=
  propLogic23 _ _ fact654 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact753 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic16 _ _ fact655 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact754 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic16 _ _ fact656 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact755 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic16 _ _ fact657 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact756 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic16 _ _ fact658 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact757 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic16 _ _ fact659 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact758 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic16 _ _ fact660 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact759 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic16 _ _ fact661 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact760 : CompactSpace (sp27) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact761 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic16 _ _ fact663 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact762 : ¬(PrespectralSpace (sp27)) :=
  propLogic16 _ _ fact664 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact763 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic23 _ _ fact665 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact764 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic16 _ _ fact666 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact765 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h1563 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact766 : ¬(Finite (sp27)) :=
  propLogic16 _ _ fact668 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact767 : ¬(Countable (sp27)) :=
  propLogic16 _ _ fact669 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact768 : FirstCountableTopology (sp27) :=
  propLogic23 _ _ fact670 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact769 : ¬(SecondCountableTopology (sp27)) :=
  propLogic16 _ _ fact671 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact770 : ¬(BaireSpace (sp27)) :=
  propLogic16 _ _ fact672 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact771 : T0Space (sp27) :=
  propLogic23 _ _ fact673 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact772 : TopologyByExample.TDSpace (sp53) :=
  propLogic23 _ _ fact698 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition773 : Nonempty (sp68) := by
  have h1581 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h1581
  have h1580 : Nonempty (sp68) := inferInstance
  exact h1580
private theorem fact774 : ¬(T1Space (sp53)) :=
  have _h1582 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact775 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1585 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact776 : ¬(T2Space (sp53)) :=
  have _h1588 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact777 : TopologyByExample.DSpace (sp53) :=
  propLogic23 _ _ fact702 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact778 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic16 _ _ fact703 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact779 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic16 _ _ fact704 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact780 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic16 _ _ fact705 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact781 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic16 _ _ fact706 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact782 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic16 _ _ fact707 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact783 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic16 _ _ fact708 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact784 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic16 _ _ fact709 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact785 : CompactSpace (sp53) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact786 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic16 _ _ fact711 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact787 : ¬(PrespectralSpace (sp53)) :=
  propLogic16 _ _ fact712 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact788 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic23 _ _ fact713 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact789 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic16 _ _ fact714 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact790 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1617 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact791 : ¬(Finite (sp53)) :=
  propLogic16 _ _ fact716 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact792 : ¬(Countable (sp53)) :=
  propLogic16 _ _ fact717 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact793 : FirstCountableTopology (sp53) :=
  propLogic23 _ _ fact718 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact794 : ¬(SecondCountableTopology (sp53)) :=
  propLogic16 _ _ fact719 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact795 : ¬(BaireSpace (sp53)) :=
  propLogic16 _ _ fact720 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact796 : T0Space (sp53) :=
  propLogic23 _ _ fact721 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact797 : ¬(TopologyByExample.TDSpace (sp46)) :=
  propLogic15 _ _ _ Shared03.fact531 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact798 : ¬(T1Space (sp46)) :=
  propLogic15 _ _ _ Shared03.fact743 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact799 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic15 _ _ _ Shared03.fact740 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(T2Space (sp46)) :=
  propLogic15 _ _ _ Shared03.fact745 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : TopologyByExample.DSpace (sp46) :=
  propLogic22 _ _ _ fact491 Shared03.fact489 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ _ Shared03.fact541 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ _ Shared03.fact528 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic11 _ _ _ fact553 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic11 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic11 _ _ _ fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic11 _ _ _ fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic22 _ _ _ fact504 Shared03.fact737 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : CompactSpace (sp46) :=
  propLogic22 _ _ _ fact500 Shared03.fact731 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : LocallyCompactSpace (sp46) :=
  propLogic22 _ _ _ fact503 Shared03.fact741 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : ¬(PrespectralSpace (sp46)) :=
  propLogic11 _ _ _ fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : TopologyByExample.CoherentSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ fact511 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Helly.Space)))
private theorem fact813 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic22 _ _ _ fact812 Shared03.fact729 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic11 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic11 _ _ _ fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : ¬(Finite (sp46)) :=
  propLogic11 _ _ _ fact570 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : ¬(Countable (sp46)) :=
  propLogic11 _ _ _ fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : FirstCountableTopology (sp46) :=
  propLogic22 _ _ _ fact530 Shared03.fact506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : ¬(SecondCountableTopology (sp46)) :=
  propLogic11 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : ¬(BaireSpace (sp46)) :=
  propLogic15 _ _ _ Shared03.fact726 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : T0Space (sp46) :=
  propLogic22 _ _ _ fact538 Shared03.fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : TopologyByExample.TDSpace (sp67) :=
  propLogic21 _ _ _ fact541 Shared03.fact517 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact823 : T1Space (sp67) :=
  propLogic21 _ _ _ fact490 Shared03.fact444 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact824 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact825 : ¬(T2Space (sp67)) :=
  propLogic14 _ _ _ Shared03.fact744 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact826 : TopologyByExample.DSpace (sp67) :=
  propLogic21 _ _ _ fact491 Shared03.fact445 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact827 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact446 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact828 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact447 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact829 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ Shared03.fact439 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact830 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact518 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact831 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact449 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact832 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact448 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact833 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic21 _ _ _ fact504 Shared03.fact736 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact834 : CompactSpace (sp67) :=
  propLogic21 _ _ _ fact500 Shared03.fact730 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact835 : LocallyCompactSpace (sp67) :=
  propLogic21 _ _ _ fact503 Shared03.fact735 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact836 : ¬(PrespectralSpace (sp67)) :=
  propLogic19 _ _ _ fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact837 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic21 _ _ _ fact812 Shared01.fact205 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact838 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic19 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact839 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact840 : ¬(Finite (sp67)) :=
  propLogic14 _ _ _ Shared03.fact494 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact841 : ¬(Countable (sp67)) :=
  propLogic19 _ _ _ fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact842 : FirstCountableTopology (sp67) :=
  propLogic21 _ _ _ fact530 Shared03.fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact843 : ¬(SecondCountableTopology (sp67)) :=
  propLogic19 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact844 : ¬(BaireSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact725 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact845 : T0Space (sp67) :=
  propLogic21 _ _ _ fact538 Shared03.fact537 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (CofiniteTopology ℕ)))
private theorem fact846 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact847 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact846 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact848 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact849 : TopologyByExample.TDSpace (sp50) :=
  propLogic20 _ _ _ fact848 Shared03.fact774 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition850 : Nonempty TopologyByExample.GillmanJerisonLambda := by
  have h1736 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  exact h1736
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1738 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1738
private theorem fact852 : ¬(T1Space (sp50)) :=
  have _h1737 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared03.fact777 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h1742 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1743 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic54 _ _ _ Shared01.fact326 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact854 : ¬(T2Space (sp50)) :=
  have _h1746 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared01.fact333 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact855 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact856 : TopologyByExample.DSpace (sp50) :=
  propLogic20 _ _ _ fact855 Shared03.fact753 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact846 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact858 : TopologyByExample.SoberSpace (sp50) :=
  propLogic20 _ _ _ fact857 Shared03.fact754 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact860 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact861 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact860 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h1762 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1763 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact861 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic10 _ _ _ fact848 fact861 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact864 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h1768 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic27 _ _ _ _ _ fact863 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic10 _ _ _ fact848 fact861 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact866 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact865 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact867 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h1776 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1777 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact866 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h1780 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact865 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact870 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic20 _ _ _ fact870 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact872 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact873 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact872 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact874 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact873 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact875 : ¬(CompactSpace (sp50)) :=
  have _h1792 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1793 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact874 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : LocallyCompactSpace (sp50) :=
  propLogic20 _ _ _ fact869 Shared03.fact750 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact846 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact878 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact879 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact880 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact879 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact881 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic31 _ _ _ fact878 fact880 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact882 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ _ fact877 fact881 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact883 : ¬(PrespectralSpace (sp50)) :=
  have _h1806 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1807 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact882 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1810 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1811 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic18 _ _ _ _ _ Shared03.fact759 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact874 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1816 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1817 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact885 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact887 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h1820 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact881 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact860 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact889 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact888 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact890 : ¬(Finite (sp50)) :=
  have _h1828 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact889 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact891 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact892 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic36 _ _ _ fact847 fact891 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact893 : ¬(Countable (sp50)) :=
  have _h1834 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1835 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact892 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : ¬(FirstCountableTopology (sp50)) :=
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic25 _ _ fact860 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact895 : ¬(SecondCountableTopology (sp50)) :=
  have _h1841 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic25 _ _ fact888 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact869 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact897 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic20 _ _ _ fact846 fact896 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic20 _ _ _ fact897 fact896 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact899 : BaireSpace (sp50) :=
  have _h1850 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  have _h1851 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic53 _ _ _ _ _ _ _ fact898 Shared03.fact750 Shared03.fact755 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact847 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact901 : T0Space (sp50) :=
  propLogic20 _ _ _ fact900 Shared03.fact773 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : TopologyByExample.TDSpace (sp58) :=
  propLogic43 _ _ fact848 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact903 : ¬(T1Space (sp58)) :=
  have _h1860 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1863 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact905 : ¬(T2Space (sp58)) :=
  have _h1866 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : TopologyByExample.DSpace (sp58) :=
  propLogic43 _ _ fact855 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact907 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact877 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic43 _ _ fact907 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact909 : TopologyByExample.SoberSpace (sp58) :=
  propLogic43 _ _ fact857 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact910 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic25 _ _ fact861 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact911 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic97 _ _ _ fact863 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact912 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic69 _ _ fact866 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact913 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic69 _ _ fact865 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact914 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic43 _ _ fact870 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact915 : ¬(CompactSpace (sp58)) :=
  propLogic69 _ _ fact874 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact916 : LocallyCompactSpace (sp58) :=
  propLogic43 _ _ fact869 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact917 : ¬(PrespectralSpace (sp58)) :=
  propLogic69 _ _ fact882 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact918 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact877 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact919 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic43 _ _ fact918 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact920 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic69 _ _ fact885 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact921 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1899 : Nonempty TopologyByExample.GillmanJerisonLambda := condition850
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact922 : ¬(Finite (sp58)) :=
  propLogic69 _ _ fact889 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact923 : ¬(Countable (sp58)) :=
  propLogic69 _ _ fact892 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact924 : ¬(FirstCountableTopology (sp58)) :=
  propLogic69 _ _ fact860 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact925 : ¬(SecondCountableTopology (sp58)) :=
  propLogic69 _ _ fact888 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact926 : BaireSpace (sp58) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact927 : T0Space (sp58) :=
  propLogic43 _ _ fact900 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact928 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic16 _ _ fact212 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact929 : ¬(T1Space (sp10)) :=
  have _h1916 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1919 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact931 : ¬(T2Space (sp10)) :=
  have _h1922 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact932 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic16 _ _ fact216 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact933 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic16 _ _ fact217 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact934 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic16 _ _ fact218 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact935 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic12 _ _ fact225 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact936 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic28 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact937 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic16 _ _ fact241 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact938 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic16 _ _ fact245 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact939 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic16 _ _ fact248 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact940 : ¬(CompactSpace (sp10)) :=
  propLogic16 _ _ fact251 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact941 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic16 _ _ fact252 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact942 : ¬(PrespectralSpace (sp10)) :=
  propLogic16 _ _ fact253 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact943 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic16 _ _ fact254 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact944 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic16 _ _ fact256 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact945 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1951 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact946 : ¬(Finite (sp10)) :=
  propLogic16 _ _ fact259 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact947 : ¬(Countable (sp10)) :=
  propLogic16 _ _ fact263 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact948 : FirstCountableTopology (sp10) :=
  propLogic23 _ _ fact265 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact949 : ¬(SecondCountableTopology (sp10)) :=
  propLogic16 _ _ fact270 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact950 : BaireSpace (sp10) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact951 : T0Space (sp10) :=
  propLogic23 _ _ fact273 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact952 : TopologyByExample.TDSpace (sp26) :=
  propLogic22 _ _ _ fact231 Shared00.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact953 : ¬(T1Space (sp26)) :=
  propLogic15 _ _ _ Shared00.fact578 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact954 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic15 _ _ _ Shared00.fact561 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact955 : ¬(T2Space (sp26)) :=
  propLogic15 _ _ _ Shared00.fact580 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic15 _ _ _ Shared00.fact553 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic15 _ _ _ Shared00.fact581 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ _ Shared00.fact573 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic11 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic11 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic11 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic11 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic11 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(CompactSpace (sp26)) :=
  propLogic11 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic11 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(PrespectralSpace (sp26)) :=
  propLogic11 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic15 _ _ _ Shared00.fact539 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic11 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic11 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(Finite (sp26)) :=
  propLogic11 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(Countable (sp26)) :=
  propLogic11 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : FirstCountableTopology (sp26) :=
  propLogic22 _ _ _ fact264 Shared00.fact559 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(SecondCountableTopology (sp26)) :=
  propLogic11 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact975 : BaireSpace (sp26) :=
  propLogic22 _ _ _ fact974 Shared00.fact537 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : T0Space (sp26) :=
  propLogic22 _ _ _ fact272 Shared00.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic16 _ _ fact298 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact978 : ¬(T1Space (sp3)) :=
  have _h2016 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact979 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h2019 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact980 : ¬(T2Space (sp3)) :=
  have _h2022 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact981 : TopologyByExample.DSpace (sp3) :=
  propLogic23 _ _ fact304 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact982 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic16 _ _ fact305 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact983 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic16 _ _ fact306 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact984 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic12 _ _ fact307 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact985 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic28 _ _ _ fact308 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact986 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic16 _ _ fact309 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact987 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic16 _ _ fact310 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact988 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic16 _ _ fact314 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact989 : ¬(CompactSpace (sp3)) :=
  propLogic16 _ _ fact316 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact990 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic16 _ _ fact318 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact991 : ¬(PrespectralSpace (sp3)) :=
  propLogic16 _ _ fact320 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact992 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic16 _ _ fact322 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact993 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic16 _ _ fact324 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact994 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h2051 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact995 : ¬(Finite (sp3)) :=
  propLogic16 _ _ fact326 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact996 : ¬(Countable (sp3)) :=
  propLogic16 _ _ fact328 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact997 : FirstCountableTopology (sp3) :=
  propLogic23 _ _ fact330 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact998 : ¬(SecondCountableTopology (sp3)) :=
  propLogic16 _ _ fact332 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact999 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1000 : T0Space (sp3) :=
  propLogic23 _ _ fact335 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1001 : TopologyByExample.TDSpace (sp18) :=
  propLogic23 _ _ fact360 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1002 : ¬(T1Space (sp18)) :=
  have _h2068 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp45)))
private theorem fact1003 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2071 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp45)))
private theorem fact1004 : ¬(T2Space (sp18)) :=
  have _h2074 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp45)))
private theorem fact1005 : TopologyByExample.DSpace (sp18) :=
  propLogic23 _ _ fact364 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1006 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic16 _ _ fact365 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1007 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic16 _ _ fact366 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1008 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic12 _ _ fact367 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic28 _ _ _ fact368 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1010 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic16 _ _ fact369 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1011 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic16 _ _ fact370 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1012 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic16 _ _ fact371 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1013 : ¬(CompactSpace (sp18)) :=
  propLogic16 _ _ fact372 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1014 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic16 _ _ fact373 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1015 : ¬(PrespectralSpace (sp18)) :=
  propLogic16 _ _ fact374 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1016 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic16 _ _ fact375 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1017 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic16 _ _ fact376 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1018 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2103 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact1019 : ¬(Finite (sp18)) :=
  propLogic16 _ _ fact378 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1020 : ¬(Countable (sp18)) :=
  propLogic16 _ _ fact379 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1021 : FirstCountableTopology (sp18) :=
  propLogic23 _ _ fact380 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1022 : ¬(SecondCountableTopology (sp18)) :=
  propLogic16 _ _ fact381 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1023 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1024 : T0Space (sp18) :=
  propLogic23 _ _ fact383 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1025 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact890 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1026 : ¬(T1Space (sp37)) :=
  propLogic14 _ _ _ Shared02.fact893 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1027 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact881 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1028 : ¬(T2Space (sp37)) :=
  propLogic14 _ _ _ Shared02.fact894 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1029 : TopologyByExample.DSpace (sp37) :=
  propLogic21 _ _ _ fact302 Shared02.fact876 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1030 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1031 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic21 _ _ _ fact1030 Shared02.fact895 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1032 : TopologyByExample.SoberSpace (sp37) :=
  propLogic21 _ _ _ fact246 Shared02.fact889 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic19 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic19 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic19 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic19 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic19 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1038 : ¬(CompactSpace (sp37)) :=
  propLogic19 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic19 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1040 : ¬(PrespectralSpace (sp37)) :=
  propLogic19 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic14 _ _ _ Shared02.fact863 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic19 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic19 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : ¬(Finite (sp37)) :=
  propLogic19 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : ¬(Countable (sp37)) :=
  propLogic19 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : FirstCountableTopology (sp37) :=
  propLogic21 _ _ _ fact264 Shared02.fact880 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : ¬(SecondCountableTopology (sp37)) :=
  propLogic19 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : BaireSpace (sp37) :=
  propLogic21 _ _ _ fact974 Shared02.fact856 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : T0Space (sp37) :=
  propLogic21 _ _ _ fact272 Shared02.fact892 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : TopologyByExample.TDSpace (sp56) :=
  propLogic20 _ _ _ fact231 Shared03.fact774 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : ¬(T1Space (sp56)) :=
  have _h2170 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2171 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared03.fact777 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2174 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2175 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic54 _ _ _ Shared01.fact326 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : ¬(T2Space (sp56)) :=
  have _h2178 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2179 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared01.fact333 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : TopologyByExample.DSpace (sp56) :=
  propLogic20 _ _ _ fact302 Shared03.fact753 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : TopologyByExample.SoberSpace (sp56) :=
  propLogic20 _ _ _ fact246 Shared03.fact754 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1057 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2188 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2189 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact224 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1058 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2192 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2193 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic27 _ _ _ _ _ fact232 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1059 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2196 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2197 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact240 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1060 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2200 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2201 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact244 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1061 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h2204 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2205 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact247 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1062 : ¬(CompactSpace (sp56)) :=
  have _h2208 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2209 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact250 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1063 : ¬(LocallyCompactSpace (sp56)) :=
  have _h2212 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2213 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic51 _ _ _ fact243 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1064 : ¬(PrespectralSpace (sp56)) :=
  have _h2216 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2217 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact239 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1065 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h2220 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2221 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic18 _ _ _ _ _ Shared03.fact759 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h2224 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2225 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact255 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1067 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2228 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2229 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact238 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1068 : ¬(Finite (sp56)) :=
  have _h2232 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2233 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact258 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1069 : ¬(Countable (sp56)) :=
  have _h2236 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2237 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact262 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1070 : FirstCountableTopology (sp56) :=
  propLogic20 _ _ _ fact264 Shared03.fact844 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1071 : ¬(SecondCountableTopology (sp56)) :=
  have _h2242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic25 _ _ fact269 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1072 : BaireSpace (sp56) :=
  have _h2245 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2246 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic53 _ _ _ _ _ _ _ fact974 Shared03.fact750 Shared03.fact755 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1073 : T0Space (sp56) :=
  propLogic20 _ _ _ fact272 Shared03.fact773 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1074 : TopologyByExample.TDSpace (sp59) :=
  propLogic29 _ _ _ fact231 Shared02.fact93 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1075 : T1Space (sp59) :=
  propLogic29 _ _ _ fact230 Shared03.fact1218 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1076 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2255 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic60 _ _ _ Shared02.fact90 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1077 : ¬(T2Space (sp59)) :=
  have _h2259 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact95 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1078 : TopologyByExample.SoberSpace (sp59) :=
  propLogic29 _ _ _ fact246 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1079 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic4 _ _ fact1078 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact1080 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2267 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2268 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact74 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1081 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2271 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic75 _ _ _ _ _ Shared02.fact92 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1082 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2275 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact76 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1083 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2279 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2280 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact75 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2283 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2284 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact72 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1085 : ¬(Finite (sp59)) :=
  have _h2287 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2288 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact87 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1086 : BaireSpace (sp59) :=
  have _h2291 : Nonempty TopologyByExample.HalfDisc := condition311
  have _h2292 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic58 _ _ _ _ _ _ _ fact974 Shared03.fact1187 Shared02.fact80 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1087 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic69 _ _ fact384 («conditional_rule.closed-extension-t-d» (X := (sp11)))
private theorem fact1088 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic69 _ _ fact389 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1089 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1088 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1090 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic69 _ _ fact400 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1091 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1090 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1092 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp11)))
private theorem fact1093 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp11)) :=
  have _h2309 : Nonempty (sp30) := condition385
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp30)))
private theorem fact1094 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic25 _ _ fact1093 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp11)))
private theorem fact1095 : ¬(T2Space (sp1)) :=
  propLogic35 _ _ _ fact1092 fact1094 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic69 _ _ fact390 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1097 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic69 _ _ fact391 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic25 _ _ fact392 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact393 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic69 _ _ fact394 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic69 _ _ fact395 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1102 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic69 _ _ fact396 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1103 : CompactSpace (sp1) :=
  propLogic43 _ _ fact397 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1104 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic69 _ _ fact398 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1105 : ¬(PrespectralSpace (sp1)) :=
  propLogic69 _ _ fact399 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1106 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic69 _ _ fact401 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1107 : PreconnectedSpace (sp1) :=
  propLogic3 _ _ fact1092 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1108 : ¬(SecondCountableTopology (sp1)) :=
  propLogic69 _ _ fact406 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1109 : ¬(IndiscreteTopology (sp1)) :=
  propLogic0 _ _ fact1108 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1110 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic31 _ _ _ fact1107 fact1109 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1111 : ¬(Finite (sp1)) :=
  propLogic69 _ _ fact403 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1112 : ¬(Countable (sp1)) :=
  propLogic69 _ _ fact404 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1113 : FirstCountableTopology (sp1) :=
  propLogic43 _ _ fact405 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1114 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1115 : T0Space (sp1) :=
  propLogic43 _ _ fact408 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1116 : TopologyByExample.TDSpace (sp9) :=
  propLogic23 _ _ fact952 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1117 : Nonempty (sp26) := by
  have h2357 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h2357
  have h2356 : Nonempty (sp26) := inferInstance
  exact h2356
private theorem fact1118 : ¬(T1Space (sp9)) :=
  have _h2358 : Nonempty (sp26) := condition1117
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1119 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2361 : Nonempty (sp26) := condition1117
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1120 : ¬(T2Space (sp9)) :=
  have _h2364 : Nonempty (sp26) := condition1117
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1121 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ fact956 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ fact957 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1123 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ fact958 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1124 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ fact959 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1125 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic16 _ _ fact960 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1126 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ fact961 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1127 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ fact962 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1128 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic16 _ _ fact963 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1129 : CompactSpace (sp9) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1130 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic16 _ _ fact965 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1131 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ fact966 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1132 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic16 _ _ fact967 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1133 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ fact968 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1134 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2393 : Nonempty (sp26) := condition1117
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1135 : ¬(Finite (sp9)) :=
  propLogic16 _ _ fact970 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1136 : ¬(Countable (sp9)) :=
  propLogic16 _ _ fact971 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1137 : FirstCountableTopology (sp9) :=
  propLogic23 _ _ fact972 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1138 : ¬(SecondCountableTopology (sp9)) :=
  propLogic16 _ _ fact973 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1139 : BaireSpace (sp9) :=
  propLogic23 _ _ fact975 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1140 : T0Space (sp9) :=
  propLogic23 _ _ fact976 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1141 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic69 _ _ fact434 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact1142 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1141 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1143 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic69 _ _ fact451 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1143 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1145 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact1146 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have _h2420 : Nonempty (sp14) := condition436
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp14)))
private theorem fact1147 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic25 _ _ fact1146 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact1148 : ¬(T2Space (sp0)) :=
  propLogic35 _ _ _ fact1145 fact1147 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1149 : TopologyByExample.DSpace (sp0) :=
  propLogic43 _ _ fact440 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact1150 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic69 _ _ fact441 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic69 _ _ fact442 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic25 _ _ fact443 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact444 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic69 _ _ fact445 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic69 _ _ fact446 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact1156 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic69 _ _ fact447 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact1157 : CompactSpace (sp0) :=
  propLogic43 _ _ fact448 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact1158 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic69 _ _ fact449 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact1159 : ¬(PrespectralSpace (sp0)) :=
  propLogic69 _ _ fact450 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact1160 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic69 _ _ fact452 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact1161 : PreconnectedSpace (sp0) :=
  propLogic3 _ _ fact1145 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp0)))
private theorem fact1162 : ¬(SecondCountableTopology (sp0)) :=
  propLogic69 _ _ fact457 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact1163 : ¬(IndiscreteTopology (sp0)) :=
  propLogic0 _ _ fact1162 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp0)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic31 _ _ _ fact1161 fact1163 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp0)))
private theorem fact1165 : ¬(Finite (sp0)) :=
  propLogic69 _ _ fact454 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact1166 : ¬(Countable (sp0)) :=
  propLogic69 _ _ fact455 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact1167 : FirstCountableTopology (sp0) :=
  propLogic43 _ _ fact456 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact1168 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact1169 : T0Space (sp0) :=
  propLogic43 _ _ fact459 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact1170 : TopologyByExample.TDSpace (sp6) :=
  propLogic43 _ _ fact460 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact1171 : TopologyByExample.PathPreconnectedSpace (sp6) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp23)))
private theorem fact1172 : PreconnectedSpace (sp6) :=
  propLogic3 _ _ fact1171 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp6)))
private theorem fact1173 : TopologyByExample.HasIsolatedPoint (sp6) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp23)))
private theorem fact1174 : PreconnectedSpace (sp23) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp45)))
private theorem fact1175 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1176 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact1175 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1177 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic31 _ _ _ fact220 fact1176 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1178 : ¬(TotallyDisconnectedSpace (sp45)) :=
  propLogic11 _ _ _ fact1177 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1179 : ¬(TopologyByExample.HasDispersionPoint (sp23)) :=
  propLogic114 _ _ fact1178 («conditional_rule.open-extension-dispersion-point» (X := (sp45)))
private theorem fact1180 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1181 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic115 _ _ _ fact1180 fact266 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1182 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact1181 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1183 : ¬(CompletelyNormalSpace (sp45)) :=
  propLogic11 _ _ _ fact1182 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1184 : ¬(CompletelyNormalSpace (sp23)) :=
  propLogic16 _ _ fact1183 («conditional_rule.open-extension-completely-normal» (X := (sp45)))
private theorem fact1185 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic116 _ _ _ _ fact462 fact1179 fact1184 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp23)) (h1 := h1) (h3 := h3))
private theorem fact1186 : ¬(TopologyByExample.BiconnectedSpace (sp6)) :=
  propLogic117 _ _ _ fact1174 fact1185 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp23)))
private theorem fact1187 : ¬(Subsingleton (sp6)) :=
  propLogic1 _ _ fact1186 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp6)))
private theorem fact1188 : ¬(T1Space (sp6)) :=
  propLogic52 _ _ _ _ fact1172 fact1173 fact1187 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp6)))
private theorem fact1189 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic69 _ _ fact476 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic1 _ _ fact1189 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp6)))
private theorem fact1191 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp23)) :=
  have _h2509 : Nonempty (sp45) := condition461
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp45)))
private theorem fact1192 : ¬(TopologyByExample.ArcConnectedSpace (sp6)) :=
  propLogic25 _ _ fact1191 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp23)))
private theorem fact1193 : ¬(T2Space (sp6)) :=
  propLogic35 _ _ _ fact1171 fact1192 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp6)))
private theorem fact1194 : TopologyByExample.DSpace (sp6) :=
  propLogic43 _ _ fact465 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact1195 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic69 _ _ fact466 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact1196 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic69 _ _ fact467 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact1197 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic25 _ _ fact468 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact1198 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic97 _ _ _ fact469 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact1199 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic69 _ _ fact470 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact1200 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic69 _ _ fact471 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact1201 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic69 _ _ fact472 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact1202 : CompactSpace (sp6) :=
  propLogic43 _ _ fact473 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact1203 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic69 _ _ fact474 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact1204 : ¬(PrespectralSpace (sp6)) :=
  propLogic69 _ _ fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact1205 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic69 _ _ fact477 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact1206 : ¬(SecondCountableTopology (sp6)) :=
  propLogic69 _ _ fact482 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact1207 : ¬(IndiscreteTopology (sp6)) :=
  propLogic0 _ _ fact1206 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp6)))
private theorem fact1208 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic31 _ _ _ fact1172 fact1207 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp6)))
private theorem fact1209 : ¬(Finite (sp6)) :=
  propLogic69 _ _ fact479 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact1210 : ¬(Countable (sp6)) :=
  propLogic69 _ _ fact480 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact1211 : FirstCountableTopology (sp6) :=
  propLogic43 _ _ fact481 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact1212 : BaireSpace (sp6) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact1213 : T0Space (sp6) :=
  propLogic43 _ _ fact484 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact1214 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic16 _ _ fact1025 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1215 : Nonempty (sp37) := by
  have h2557 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h2557
  have h2556 : Nonempty (sp37) := inferInstance
  exact h2556
private theorem fact1216 : ¬(T1Space (sp17)) :=
  have _h2558 : Nonempty (sp37) := condition1215
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact1217 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2561 : Nonempty (sp37) := condition1215
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact1218 : ¬(T2Space (sp17)) :=
  have _h2564 : Nonempty (sp37) := condition1215
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact1219 : TopologyByExample.DSpace (sp17) :=
  propLogic23 _ _ fact1029 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact1220 : TopologyByExample.WellFilteredSpace (sp17) :=
  propLogic23 _ _ fact1031 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact1221 : TopologyByExample.SoberSpace (sp17) :=
  propLogic23 _ _ fact1032 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact1222 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic16 _ _ fact1033 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact1223 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic16 _ _ fact1034 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact1224 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact1035 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact1225 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact1036 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact1226 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic16 _ _ fact1037 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact1227 : CompactSpace (sp17) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact1228 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic16 _ _ fact1039 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact1229 : ¬(PrespectralSpace (sp17)) :=
  propLogic16 _ _ fact1040 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact1230 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic16 _ _ fact1041 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact1231 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact1042 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact1232 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2593 : Nonempty (sp37) := condition1215
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1233 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact1044 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact1234 : ¬(Countable (sp17)) :=
  propLogic16 _ _ fact1045 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact1235 : FirstCountableTopology (sp17) :=
  propLogic23 _ _ fact1046 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact1236 : ¬(SecondCountableTopology (sp17)) :=
  propLogic16 _ _ fact1047 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact1237 : BaireSpace (sp17) :=
  propLogic23 _ _ fact1048 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact1238 : T0Space (sp17) :=
  propLogic23 _ _ fact1049 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact1239 : TopologyByExample.TDSpace (sp33) :=
  propLogic23 _ _ fact1074 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact1240 : ¬(T1Space (sp33)) :=
  have _h2610 : Nonempty (sp59) := condition435
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2613 : Nonempty (sp59) := condition435
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1242 : ¬(T2Space (sp33)) :=
  have _h2616 : Nonempty (sp59) := condition435
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1243 : TopologyByExample.DSpace (sp33) :=
  propLogic23 _ _ fact303 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1244 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic23 _ _ fact1079 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1245 : TopologyByExample.SoberSpace (sp33) :=
  propLogic23 _ _ fact1078 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1246 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic16 _ _ fact1080 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1247 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic16 _ _ fact1081 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1248 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic16 _ _ fact1082 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1249 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic16 _ _ fact1083 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1250 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic16 _ _ fact313 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1251 : CompactSpace (sp33) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1252 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic16 _ _ fact317 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1253 : ¬(PrespectralSpace (sp33)) :=
  propLogic16 _ _ fact319 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1254 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic16 _ _ fact323 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h2645 : Nonempty (sp59) := condition435
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1257 : ¬(Finite (sp33)) :=
  propLogic16 _ _ fact1085 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1258 : ¬(Countable (sp33)) :=
  propLogic16 _ _ fact327 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1259 : FirstCountableTopology (sp33) :=
  propLogic23 _ _ fact329 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1260 : ¬(SecondCountableTopology (sp33)) :=
  propLogic16 _ _ fact331 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1261 : BaireSpace (sp33) :=
  propLogic23 _ _ fact1086 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1262 : T0Space (sp33) :=
  propLogic23 _ _ fact334 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ fact485 («conditional_rule.closed-extension-t-d» (X := (sp12)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1264 : Nonempty (sp57) := by
  have h2664 : Nonempty TopologyByExample.Helly.Space := condition519
  let : Nonempty TopologyByExample.Helly.Space := h2664
  have h2665 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2665
  have h2663 : Nonempty (sp57) := inferInstance
  exact h2663
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1265 : Nonempty (sp12) := by
  have h2666 : Nonempty (sp57) := condition1264
  let : Nonempty (sp57) := h2666
  have h2662 : Nonempty (sp12) := inferInstance
  exact h2662
private theorem fact1266 : ¬(T1Space (sp2)) :=
  have _h2667 : Nonempty (sp12) := condition1265
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp12)))
private theorem fact1267 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h2670 : Nonempty (sp12) := condition1265
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp12)))
private theorem fact1268 : ¬(T2Space (sp2)) :=
  have _h2673 : Nonempty (sp12) := condition1265
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp12)))
private theorem fact1269 : TopologyByExample.DSpace (sp2) :=
  propLogic23 _ _ fact493 («conditional_rule.closed-extension-d-space» (X := (sp12)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic16 _ _ fact494 («conditional_rule.closed-extension-well-filtered» (X := (sp12)))
private theorem fact1271 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic16 _ _ fact495 («conditional_rule.closed-extension-sober» (X := (sp12)))
private theorem fact1272 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact496 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp12)))
private theorem fact1273 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic28 _ _ _ fact497 («conditional_rule.closed-extension-scott» (X := (sp12)))
private theorem fact1274 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ fact498 («conditional_rule.closed-extension-b-space» (X := (sp12)))
private theorem fact1275 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ fact499 («conditional_rule.closed-extension-c-space» (X := (sp12)))
private theorem fact1276 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic23 _ _ fact506 («conditional_rule.closed-extension-core-compact» (X := (sp12)))
private theorem fact1277 : CompactSpace (sp2) :=
  propLogic23 _ _ fact508 («conditional_rule.closed-extension-compact» (X := (sp12)))
private theorem fact1278 : LocallyCompactSpace (sp2) :=
  propLogic23 _ _ fact510 («conditional_rule.closed-extension-locally-compact» (X := (sp12)))
private theorem fact1279 : ¬(PrespectralSpace (sp2)) :=
  propLogic16 _ _ fact521 («conditional_rule.closed-extension-compact-open-basis» (X := (sp12)))
private theorem fact1280 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic16 _ _ fact523 («conditional_rule.closed-extension-coherent» (X := (sp12)))
private theorem fact1281 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ fact525 («conditional_rule.closed-extension-noetherian» (X := (sp12)))
private theorem fact1282 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h2702 : Nonempty (sp12) := condition1265
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp12)))
private theorem fact1283 : ¬(Finite (sp2)) :=
  propLogic16 _ _ fact527 («conditional_rule.closed-extension-finite» (X := (sp12)))
private theorem fact1284 : ¬(Countable (sp2)) :=
  propLogic16 _ _ fact529 («conditional_rule.closed-extension-countable» (X := (sp12)))
private theorem fact1285 : FirstCountableTopology (sp2) :=
  propLogic23 _ _ fact532 («conditional_rule.closed-extension-first-countable» (X := (sp12)))
private theorem fact1286 : ¬(SecondCountableTopology (sp2)) :=
  propLogic16 _ _ fact536 («conditional_rule.closed-extension-second-countable» (X := (sp12)))
private theorem fact1287 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp12)))
private theorem fact1288 : T0Space (sp2) :=
  propLogic23 _ _ fact540 («conditional_rule.closed-extension-t0» (X := (sp12)))
private theorem fact1289 : TopologyByExample.TDSpace (sp15) :=
  propLogic23 _ _ fact577 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1290 : Nonempty (sp41) := by
  have h2720 : Nonempty TopologyByExample.Helly.Space := condition519
  let : Nonempty TopologyByExample.Helly.Space := h2720
  have h2719 : Nonempty (sp41) := inferInstance
  exact h2719
private theorem fact1291 : ¬(T1Space (sp15)) :=
  have _h2721 : Nonempty (sp41) := condition1290
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2724 : Nonempty (sp41) := condition1290
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1293 : ¬(T2Space (sp15)) :=
  have _h2727 : Nonempty (sp41) := condition1290
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1294 : TopologyByExample.DSpace (sp15) :=
  propLogic23 _ _ fact581 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1295 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic16 _ _ fact582 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1296 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic16 _ _ fact583 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1297 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic12 _ _ fact584 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1298 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic28 _ _ _ fact585 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1299 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic16 _ _ fact586 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1300 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic16 _ _ fact587 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1301 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic23 _ _ fact588 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1302 : CompactSpace (sp15) :=
  propLogic23 _ _ fact589 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1303 : LocallyCompactSpace (sp15) :=
  propLogic23 _ _ fact590 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1304 : ¬(PrespectralSpace (sp15)) :=
  propLogic16 _ _ fact591 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1305 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic16 _ _ fact592 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic16 _ _ fact593 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2756 : Nonempty (sp41) := condition1290
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1308 : ¬(Finite (sp15)) :=
  propLogic16 _ _ fact595 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1309 : ¬(Countable (sp15)) :=
  propLogic16 _ _ fact596 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1310 : FirstCountableTopology (sp15) :=
  propLogic23 _ _ fact597 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1311 : ¬(SecondCountableTopology (sp15)) :=
  propLogic16 _ _ fact598 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1312 : BaireSpace (sp15) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1313 : T0Space (sp15) :=
  propLogic23 _ _ fact600 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1314 : TopologyByExample.TDSpace (sp55) :=
  propLogic20 _ _ _ fact541 Shared03.fact774 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1315 : ¬(T1Space (sp55)) :=
  have _h2773 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared03.fact777 («conditional_rule.product-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2777 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2778 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic54 _ _ _ Shared01.fact326 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1317 : ¬(T2Space (sp55)) :=
  have _h2781 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2782 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic24 _ _ _ Shared01.fact333 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1318 : TopologyByExample.DSpace (sp55) :=
  propLogic20 _ _ _ fact491 Shared03.fact753 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1319 : TopologyByExample.SoberSpace (sp55) :=
  propLogic20 _ _ _ fact566 Shared03.fact754 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1320 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic4 _ _ fact1319 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp55)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2791 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2792 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact553 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2795 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic27 _ _ _ _ _ fact555 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2799 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact558 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2803 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2804 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact557 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1325 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic20 _ _ _ fact504 Shared03.fact765 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1326 : CompactSpace (sp55) :=
  propLogic20 _ _ _ fact500 Shared03.fact761 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1327 : LocallyCompactSpace (sp55) :=
  propLogic20 _ _ _ fact503 Shared03.fact750 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1328 : ¬(PrespectralSpace (sp55)) :=
  have _h2813 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2814 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact518 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1329 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2817 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2818 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic18 _ _ _ _ _ Shared03.fact759 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2821 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact567 («conditional_rule.product-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2825 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact517 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1332 : ¬(Finite (sp55)) :=
  have _h2829 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact570 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1333 : ¬(Countable (sp55)) :=
  have _h2833 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic13 _ _ _ fact551 («conditional_rule.product-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1334 : FirstCountableTopology (sp55) :=
  propLogic20 _ _ _ fact530 Shared03.fact844 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1335 : ¬(SecondCountableTopology (sp55)) :=
  have _h2839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic25 _ _ fact534 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1336 : CountablyCompactSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact500 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Helly.Space)))
private theorem fact1337 : BaireSpace TopologyByExample.Helly.Space :=
  propLogic20 _ _ _ fact1336 fact502 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.Helly.Space)))
private theorem fact1338 : BaireSpace (sp55) :=
  have _h2846 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2847 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition851
  propLogic53 _ _ _ _ _ _ _ fact1337 Shared03.fact750 Shared03.fact755 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1339 : T0Space (sp55) :=
  propLogic20 _ _ _ fact538 Shared03.fact773 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1340 : TopologyByExample.TDSpace (sp57) :=
  propLogic29 _ _ _ fact541 Shared02.fact93 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : T1Space (sp57) :=
  propLogic29 _ _ _ fact490 Shared03.fact1218 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2856 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2857 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic60 _ _ _ Shared02.fact90 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(T2Space (sp57)) :=
  have _h2860 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact95 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : TopologyByExample.SoberSpace (sp57) :=
  propLogic29 _ _ _ fact566 Shared02.fact79 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic4 _ _ fact1344 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h2868 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact74 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h2872 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic75 _ _ _ _ _ Shared02.fact92 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h2876 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact76 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h2880 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2881 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact75 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2884 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact72 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1351 : ¬(Finite (sp57)) :=
  have _h2888 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic14 _ _ _ Shared02.fact87 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1352 : BaireSpace (sp57) :=
  have _h2892 : Nonempty TopologyByExample.Helly.Space := condition519
  have _h2893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic58 _ _ _ _ _ _ _ fact1337 Shared03.fact1187 Shared02.fact80 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1353 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic16 _ _ fact601 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1354 : ¬(T1Space (sp39)) :=
  have _h2898 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1355 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h2901 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1356 : ¬(T2Space (sp39)) :=
  have _h2904 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1357 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic16 _ _ fact605 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic16 _ _ fact606 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1359 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic16 _ _ fact607 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1360 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic12 _ _ fact608 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1361 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic28 _ _ _ fact609 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1362 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic16 _ _ fact610 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1363 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic16 _ _ fact611 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1364 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic16 _ _ fact612 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1365 : ¬(CompactSpace (sp39)) :=
  propLogic16 _ _ fact613 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1366 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic16 _ _ fact614 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1367 : ¬(PrespectralSpace (sp39)) :=
  propLogic16 _ _ fact615 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1368 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic23 _ _ fact617 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1369 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic16 _ _ fact618 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1370 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h2933 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1371 : ¬(Finite (sp39)) :=
  propLogic16 _ _ fact620 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1372 : ¬(Countable (sp39)) :=
  propLogic16 _ _ fact621 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1373 : FirstCountableTopology (sp39) :=
  propLogic23 _ _ fact622 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1374 : ¬(SecondCountableTopology (sp39)) :=
  propLogic16 _ _ fact623 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1375 : BaireSpace (sp39) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1376 : T0Space (sp39) :=
  propLogic23 _ _ fact625 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1377 : TopologyByExample.TDSpace (sp54) :=
  propLogic21 _ _ _ fact231 Shared03.fact705 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1378 : ¬(T1Space (sp54)) :=
  propLogic14 _ _ _ Shared03.fact710 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1379 : ¬(TopologyByExample.KCSpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact697 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1380 : ¬(T2Space (sp54)) :=
  propLogic14 _ _ _ Shared03.fact712 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1381 : ¬(TopologyByExample.DSpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact687 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1382 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact696 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1383 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact703 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic19 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact689 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic19 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1387 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic19 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1388 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic19 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1389 : ¬(CompactSpace (sp54)) :=
  propLogic19 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1390 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic19 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1391 : ¬(PrespectralSpace (sp54)) :=
  propLogic19 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1392 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic21 _ _ _ fact616 Shared01.fact164 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic19 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1394 : ¬(ZeroDimensionalSpace (sp54)) :=
  propLogic14 _ _ _ Shared03.fact720 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1395 : ¬(Finite (sp54)) :=
  propLogic14 _ _ _ Shared03.fact690 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1396 : ¬(Countable (sp54)) :=
  propLogic14 _ _ _ Shared03.fact685 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1397 : FirstCountableTopology (sp54) :=
  propLogic21 _ _ _ fact264 Shared03.fact692 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1398 : ¬(SecondCountableTopology (sp54)) :=
  propLogic14 _ _ _ Shared03.fact701 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1399 : BaireSpace (sp54) :=
  propLogic21 _ _ _ fact974 Shared02.fact628 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1400 : T0Space (sp54) :=
  propLogic21 _ _ _ fact272 Shared03.fact695 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1401 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic16 _ _ fact650 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1402 : ¬(T1Space (sp24)) :=
  have _h2998 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1403 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have _h3001 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1404 : ¬(T2Space (sp24)) :=
  have _h3004 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1405 : TopologyByExample.DSpace (sp24) :=
  propLogic23 _ _ fact654 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1406 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic16 _ _ fact655 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1407 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic16 _ _ fact656 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1408 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic12 _ _ fact657 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1409 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic28 _ _ _ fact658 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1410 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic16 _ _ fact659 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1411 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic16 _ _ fact660 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1412 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic16 _ _ fact661 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1413 : ¬(CompactSpace (sp24)) :=
  propLogic16 _ _ fact662 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1414 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic16 _ _ fact663 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1415 : ¬(PrespectralSpace (sp24)) :=
  propLogic16 _ _ fact664 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1416 : TopologyByExample.CoherentSpace (sp24) :=
  propLogic23 _ _ fact665 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1417 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic16 _ _ fact666 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1418 : ¬(ZeroDimensionalSpace (sp24)) :=
  have _h3033 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1419 : ¬(Finite (sp24)) :=
  propLogic16 _ _ fact668 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1420 : ¬(Countable (sp24)) :=
  propLogic16 _ _ fact669 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1421 : FirstCountableTopology (sp24) :=
  propLogic23 _ _ fact670 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1422 : ¬(SecondCountableTopology (sp24)) :=
  propLogic16 _ _ fact671 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1423 : BaireSpace (sp24) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1424 : T0Space (sp24) :=
  propLogic23 _ _ fact673 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1425 : TopologyByExample.TDSpace (sp51) :=
  propLogic23 _ _ fact698 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1426 : ¬(T1Space (sp51)) :=
  have _h3050 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1427 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3053 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1428 : ¬(T2Space (sp51)) :=
  have _h3056 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1429 : TopologyByExample.DSpace (sp51) :=
  propLogic23 _ _ fact702 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1430 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  propLogic16 _ _ fact703 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1431 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  propLogic16 _ _ fact704 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1432 : ¬(AlexandrovDiscrete (sp51)) :=
  propLogic12 _ _ fact705 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1433 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  propLogic28 _ _ _ fact706 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1434 : ¬(TopologyByExample.BSpace (sp51)) :=
  propLogic16 _ _ fact707 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp51)) :=
  propLogic16 _ _ fact708 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1436 : ¬(TopologyByExample.CoreCompactSpace (sp51)) :=
  propLogic16 _ _ fact709 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1437 : ¬(CompactSpace (sp51)) :=
  propLogic16 _ _ fact710 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1438 : ¬(LocallyCompactSpace (sp51)) :=
  propLogic16 _ _ fact711 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1439 : ¬(PrespectralSpace (sp51)) :=
  propLogic16 _ _ fact712 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1440 : TopologyByExample.CoherentSpace (sp51) :=
  propLogic23 _ _ fact713 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  propLogic16 _ _ fact714 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3085 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1443 : ¬(Finite (sp51)) :=
  propLogic16 _ _ fact716 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1444 : ¬(Countable (sp51)) :=
  propLogic16 _ _ fact717 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1445 : FirstCountableTopology (sp51) :=
  propLogic23 _ _ fact718 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1446 : ¬(SecondCountableTopology (sp51)) :=
  propLogic16 _ _ fact719 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1447 : BaireSpace (sp51) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1448 : T0Space (sp51) :=
  propLogic23 _ _ fact721 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1449 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic24 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : ¬(T1Space (sp62)) :=
  propLogic24 _ _ _ Shared03.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic24 _ _ _ Shared02.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1452 : ¬(T2Space (sp62)) :=
  propLogic24 _ _ _ Shared02.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1453 : TopologyByExample.DSpace (sp62) :=
  propLogic49 _ _ _ fact302 Shared03.fact488 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1454 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic49 _ _ _ fact1030 Shared02.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : TopologyByExample.SoberSpace (sp62) :=
  propLogic49 _ _ _ fact246 Shared02.fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic13 _ _ _ fact232 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ _ fact240 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ _ fact244 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic13 _ _ _ fact247 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ _ fact250 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ _ fact243 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ _ fact239 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic49 _ _ _ fact616 Shared03.fact1232 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ _ fact255 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic13 _ _ _ fact238 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ fact258 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(Countable (sp62)) :=
  propLogic13 _ _ _ fact262 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : FirstCountableTopology (sp62) :=
  propLogic49 _ _ _ fact264 Shared03.fact505 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : ¬(SecondCountableTopology (sp62)) :=
  propLogic13 _ _ _ fact269 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : BaireSpace (sp62) :=
  propLogic49 _ _ _ fact974 Shared02.fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : T0Space (sp62) :=
  propLogic49 _ _ _ fact272 Shared03.fact100 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : TopologyByExample.TDSpace (sp65) :=
  propLogic43 _ _ fact231 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1474 : ¬(T1Space (sp65)) :=
  have _h3150 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3153 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1476 : ¬(T2Space (sp65)) :=
  have _h3156 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1477 : TopologyByExample.DSpace (sp65) :=
  propLogic43 _ _ fact302 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1478 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic43 _ _ fact1030 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1479 : TopologyByExample.SoberSpace (sp65) :=
  propLogic43 _ _ fact246 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic25 _ _ fact224 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic97 _ _ _ fact232 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic69 _ _ fact240 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic69 _ _ fact244 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1484 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic69 _ _ fact247 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1485 : ¬(CompactSpace (sp65)) :=
  propLogic69 _ _ fact250 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1486 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic69 _ _ fact243 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1487 : ¬(PrespectralSpace (sp65)) :=
  propLogic69 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1488 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic43 _ _ fact616 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic69 _ _ fact255 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3185 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1491 : ¬(Finite (sp65)) :=
  propLogic69 _ _ fact258 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1492 : ¬(Countable (sp65)) :=
  propLogic69 _ _ fact262 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1493 : FirstCountableTopology (sp65) :=
  propLogic43 _ _ fact264 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1494 : ¬(SecondCountableTopology (sp65)) :=
  propLogic69 _ _ fact269 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1495 : BaireSpace (sp65) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1496 : T0Space (sp65) :=
  propLogic43 _ _ fact272 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1497 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic69 _ _ fact722 («conditional_rule.closed-extension-t-d» (X := (sp42)))
private theorem fact1498 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic69 _ _ fact727 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1499 : ¬(T1Space (sp16)) :=
  propLogic1 _ _ fact1498 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp16)))
private theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic69 _ _ fact728 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic0 _ _ fact1500 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp16)))
private theorem fact1502 : TopologyByExample.PathPreconnectedSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp42)))
private theorem fact1503 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp42)) :=
  have _h3214 : Nonempty (sp63) := condition723
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1504 : ¬(TopologyByExample.ArcConnectedSpace (sp16)) :=
  propLogic25 _ _ fact1503 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp42)))
private theorem fact1505 : ¬(T2Space (sp16)) :=
  propLogic35 _ _ _ fact1502 fact1504 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp16)))
private theorem fact1506 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic69 _ _ fact729 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1507 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic25 _ _ fact730 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1508 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic97 _ _ _ fact731 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1509 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic69 _ _ fact732 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1510 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic69 _ _ fact733 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1511 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic69 _ _ fact734 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1512 : CompactSpace (sp16) :=
  propLogic43 _ _ fact735 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1513 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic69 _ _ fact736 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1514 : ¬(PrespectralSpace (sp16)) :=
  propLogic69 _ _ fact737 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1515 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic43 _ _ fact738 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1516 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic69 _ _ fact739 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1517 : PreconnectedSpace (sp16) :=
  propLogic3 _ _ fact1502 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp16)))
private theorem fact1518 : ¬(SecondCountableTopology (sp16)) :=
  propLogic69 _ _ fact744 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1519 : ¬(IndiscreteTopology (sp16)) :=
  propLogic0 _ _ fact1518 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp16)))
private theorem fact1520 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic31 _ _ _ fact1517 fact1519 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp16)))
private theorem fact1521 : ¬(Finite (sp16)) :=
  propLogic69 _ _ fact741 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1522 : ¬(Countable (sp16)) :=
  propLogic69 _ _ fact742 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1523 : FirstCountableTopology (sp16) :=
  propLogic43 _ _ fact743 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1524 : BaireSpace (sp16) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1525 : T0Space (sp16) :=
  propLogic43 _ _ fact746 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1526 : TopologyByExample.TDSpace (sp29) :=
  propLogic23 _ _ fact1377 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1527 : Nonempty (sp54) := by
  have h3262 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h3262
  have h3261 : Nonempty (sp54) := inferInstance
  exact h3261
private theorem fact1528 : ¬(T1Space (sp29)) :=
  have _h3263 : Nonempty (sp54) := condition1527
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1529 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3266 : Nonempty (sp54) := condition1527
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1530 : ¬(T2Space (sp29)) :=
  have _h3269 : Nonempty (sp54) := condition1527
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1531 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic16 _ _ fact1381 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic16 _ _ fact1382 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1533 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic16 _ _ fact1383 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1534 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic16 _ _ fact1384 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1535 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic16 _ _ fact1385 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1536 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic16 _ _ fact1386 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1537 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic16 _ _ fact1387 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1538 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic16 _ _ fact1388 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1539 : CompactSpace (sp29) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1540 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic16 _ _ fact1390 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1541 : ¬(PrespectralSpace (sp29)) :=
  propLogic16 _ _ fact1391 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1542 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic23 _ _ fact1392 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1543 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic16 _ _ fact1393 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1544 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3298 : Nonempty (sp54) := condition1527
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1545 : ¬(Finite (sp29)) :=
  propLogic16 _ _ fact1395 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1546 : ¬(Countable (sp29)) :=
  propLogic16 _ _ fact1396 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1547 : FirstCountableTopology (sp29) :=
  propLogic23 _ _ fact1397 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1548 : ¬(SecondCountableTopology (sp29)) :=
  propLogic16 _ _ fact1398 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1549 : BaireSpace (sp29) :=
  propLogic23 _ _ fact1399 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1550 : T0Space (sp29) :=
  propLogic23 _ _ fact1400 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1551 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic69 _ _ fact747 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact1552 : ¬(T1Space (sp8)) :=
  propLogic1 _ _ fact1551 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp8)))
private theorem fact1553 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic69 _ _ fact753 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact1554 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic0 _ _ fact1553 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp8)))
private theorem fact1555 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp27)))
private theorem fact1556 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp27)) :=
  have _h3325 : Nonempty (sp48) := condition748
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp48)))
private theorem fact1557 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic25 _ _ fact1556 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp27)))
private theorem fact1558 : ¬(T2Space (sp8)) :=
  propLogic35 _ _ _ fact1555 fact1557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1559 : TopologyByExample.DSpace (sp8) :=
  propLogic43 _ _ fact752 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact1560 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic69 _ _ fact754 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact1561 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic25 _ _ fact755 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact1562 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic97 _ _ _ fact756 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact1563 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic69 _ _ fact757 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact1564 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic69 _ _ fact758 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact1565 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic69 _ _ fact759 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact1566 : CompactSpace (sp8) :=
  propLogic43 _ _ fact760 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact1567 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic69 _ _ fact761 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact1568 : ¬(PrespectralSpace (sp8)) :=
  propLogic69 _ _ fact762 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact1569 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic43 _ _ fact763 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact1570 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic69 _ _ fact764 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1571 : PreconnectedSpace (sp8) :=
  propLogic3 _ _ fact1555 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1572 : ¬(SecondCountableTopology (sp8)) :=
  propLogic69 _ _ fact769 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1573 : ¬(IndiscreteTopology (sp8)) :=
  propLogic0 _ _ fact1572 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp8)))
private theorem fact1574 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic31 _ _ _ fact1571 fact1573 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1575 : ¬(Finite (sp8)) :=
  propLogic69 _ _ fact766 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1576 : ¬(Countable (sp8)) :=
  propLogic69 _ _ fact767 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1577 : FirstCountableTopology (sp8) :=
  propLogic43 _ _ fact768 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1578 : BaireSpace (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1579 : T0Space (sp8) :=
  propLogic43 _ _ fact771 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1580 : TopologyByExample.TDSpace (sp28) :=
  propLogic43 _ _ fact772 («conditional_rule.closed-extension-t-d» (X := (sp53)))
private theorem fact1581 : TopologyByExample.PathPreconnectedSpace (sp28) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp53)))
private theorem fact1582 : PreconnectedSpace (sp28) :=
  propLogic3 _ _ fact1581 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp28)))
private theorem fact1583 : TopologyByExample.HasIsolatedPoint (sp28) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp53)))
private theorem fact1584 : PreconnectedSpace (sp53) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1585 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic14 _ _ _ Shared01.fact227 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1586 : ¬(TopologyByExample.HasDispersionPoint (sp53)) :=
  propLogic114 _ _ fact1585 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1587 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic14 _ _ _ Shared01.fact212 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1588 : ¬(CompletelyNormalSpace (sp53)) :=
  propLogic16 _ _ fact1587 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1589 : ¬(TopologyByExample.BiconnectedSpace (sp53)) :=
  propLogic116 _ _ _ _ fact774 fact1586 fact1588 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp53)) (h1 := h1) (h3 := h3))
private theorem fact1590 : ¬(TopologyByExample.BiconnectedSpace (sp28)) :=
  propLogic117 _ _ _ fact1584 fact1589 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp53)))
private theorem fact1591 : ¬(Subsingleton (sp28)) :=
  propLogic1 _ _ fact1590 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp28)))
private theorem fact1592 : ¬(T1Space (sp28)) :=
  propLogic52 _ _ _ _ fact1582 fact1583 fact1591 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp28)))
private theorem fact1593 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic69 _ _ fact778 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic0 _ _ fact1593 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp28)))
private theorem fact1595 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp53)) :=
  have _h3404 : Nonempty (sp68) := condition773
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1596 : ¬(TopologyByExample.ArcConnectedSpace (sp28)) :=
  propLogic25 _ _ fact1595 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp53)))
private theorem fact1597 : ¬(T2Space (sp28)) :=
  propLogic35 _ _ _ fact1581 fact1596 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp28)))
private theorem fact1598 : TopologyByExample.DSpace (sp28) :=
  propLogic43 _ _ fact777 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic69 _ _ fact779 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic25 _ _ fact780 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic97 _ _ _ fact781 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic69 _ _ fact782 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic69 _ _ fact783 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1604 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic69 _ _ fact784 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1605 : CompactSpace (sp28) :=
  propLogic43 _ _ fact785 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1606 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic69 _ _ fact786 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1607 : ¬(PrespectralSpace (sp28)) :=
  propLogic69 _ _ fact787 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic43 _ _ fact788 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic69 _ _ fact789 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1610 : ¬(SecondCountableTopology (sp28)) :=
  propLogic69 _ _ fact794 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1611 : ¬(IndiscreteTopology (sp28)) :=
  propLogic0 _ _ fact1610 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp28)))
private theorem fact1612 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic31 _ _ _ fact1582 fact1611 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp28)))
private theorem fact1613 : ¬(Finite (sp28)) :=
  propLogic69 _ _ fact791 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1614 : ¬(Countable (sp28)) :=
  propLogic69 _ _ fact792 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1615 : FirstCountableTopology (sp28) :=
  propLogic43 _ _ fact793 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1616 : BaireSpace (sp28) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1617 : T0Space (sp28) :=
  propLogic43 _ _ fact796 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1618 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic16 _ _ fact1449 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1619 : Nonempty (sp62) := by
  have h3452 : Nonempty TopologyByExample.HalfDisc := condition311
  let : Nonempty TopologyByExample.HalfDisc := h3452
  have h3451 : Nonempty (sp62) := inferInstance
  exact h3451
private theorem fact1620 : ¬(T1Space (sp40)) :=
  have _h3453 : Nonempty (sp62) := condition1619
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact1621 : ¬(TopologyByExample.KCSpace (sp40)) :=
  have _h3456 : Nonempty (sp62) := condition1619
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact1622 : ¬(T2Space (sp40)) :=
  have _h3459 : Nonempty (sp62) := condition1619
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact1623 : TopologyByExample.DSpace (sp40) :=
  propLogic23 _ _ fact1453 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact1624 : TopologyByExample.WellFilteredSpace (sp40) :=
  propLogic23 _ _ fact1454 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact1625 : TopologyByExample.SoberSpace (sp40) :=
  propLogic23 _ _ fact1455 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact1626 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic16 _ _ fact1456 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact1627 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic16 _ _ fact1457 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact1628 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic16 _ _ fact1458 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact1629 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic16 _ _ fact1459 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact1630 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic16 _ _ fact1460 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact1631 : CompactSpace (sp40) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact1632 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic16 _ _ fact1462 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact1633 : ¬(PrespectralSpace (sp40)) :=
  propLogic16 _ _ fact1463 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact1634 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic23 _ _ fact1464 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact1635 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic16 _ _ fact1465 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact1636 : ¬(ZeroDimensionalSpace (sp40)) :=
  have _h3488 : Nonempty (sp62) := condition1619
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1637 : ¬(Finite (sp40)) :=
  propLogic16 _ _ fact1467 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact1638 : ¬(Countable (sp40)) :=
  propLogic16 _ _ fact1468 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact1639 : FirstCountableTopology (sp40) :=
  propLogic23 _ _ fact1469 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact1640 : ¬(SecondCountableTopology (sp40)) :=
  propLogic16 _ _ fact1470 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact1641 : BaireSpace (sp40) :=
  propLogic23 _ _ fact1471 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact1642 : T0Space (sp40) :=
  propLogic23 _ _ fact1472 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact1643 : TopologyByExample.TDSpace (sp66) :=
  propLogic23 _ _ fact231 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1644 : ¬(T1Space (sp66)) :=
  have _h3505 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1645 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h3508 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1646 : ¬(T2Space (sp66)) :=
  have _h3511 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1647 : TopologyByExample.DSpace (sp66) :=
  propLogic23 _ _ fact302 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1648 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic23 _ _ fact1030 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1649 : TopologyByExample.SoberSpace (sp66) :=
  propLogic23 _ _ fact246 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1650 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic16 _ _ fact224 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1651 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic16 _ _ fact232 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1652 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic16 _ _ fact240 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1653 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic16 _ _ fact244 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1654 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic16 _ _ fact247 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1655 : CompactSpace (sp66) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1656 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic16 _ _ fact243 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1657 : ¬(PrespectralSpace (sp66)) :=
  propLogic16 _ _ fact239 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1658 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic23 _ _ fact616 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1659 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic16 _ _ fact255 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1660 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h3540 : Nonempty TopologyByExample.HalfDisc := condition311
  propLogic26 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1661 : ¬(Finite (sp66)) :=
  propLogic16 _ _ fact258 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1662 : ¬(Countable (sp66)) :=
  propLogic16 _ _ fact262 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1663 : FirstCountableTopology (sp66) :=
  propLogic23 _ _ fact264 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1664 : ¬(SecondCountableTopology (sp66)) :=
  propLogic16 _ _ fact269 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1665 : BaireSpace (sp66) :=
  propLogic23 _ _ fact974 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1666 : T0Space (sp66) :=
  propLogic23 _ _ fact272 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1667 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic16 _ _ fact797 («conditional_rule.closed-extension-t-d» (X := (sp46)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1668 : Nonempty (sp46) := by
  have h3558 : Nonempty TopologyByExample.Helly.Space := condition519
  let : Nonempty TopologyByExample.Helly.Space := h3558
  have h3557 : Nonempty (sp46) := inferInstance
  exact h3557
private theorem fact1669 : ¬(T1Space (sp22)) :=
  have _h3559 : Nonempty (sp46) := condition1668
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact1670 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h3562 : Nonempty (sp46) := condition1668
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact1671 : ¬(T2Space (sp22)) :=
  have _h3565 : Nonempty (sp46) := condition1668
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact1672 : TopologyByExample.DSpace (sp22) :=
  propLogic23 _ _ fact801 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1673 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic16 _ _ fact802 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1674 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic16 _ _ fact803 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1675 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic12 _ _ fact804 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1676 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic28 _ _ _ fact805 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1677 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic16 _ _ fact806 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1678 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic16 _ _ fact807 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1679 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic23 _ _ fact808 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1680 : CompactSpace (sp22) :=
  propLogic23 _ _ fact809 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1681 : LocallyCompactSpace (sp22) :=
  propLogic23 _ _ fact810 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1682 : ¬(PrespectralSpace (sp22)) :=
  propLogic16 _ _ fact811 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1683 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic23 _ _ fact813 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic16 _ _ fact814 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1685 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h3594 : Nonempty (sp46) := condition1668
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact1686 : ¬(Finite (sp22)) :=
  propLogic16 _ _ fact816 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1687 : ¬(Countable (sp22)) :=
  propLogic16 _ _ fact817 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1688 : FirstCountableTopology (sp22) :=
  propLogic23 _ _ fact818 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1689 : ¬(SecondCountableTopology (sp22)) :=
  propLogic16 _ _ fact819 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1690 : BaireSpace (sp22) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1691 : T0Space (sp22) :=
  propLogic23 _ _ fact821 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1692 : TopologyByExample.TDSpace (sp49) :=
  propLogic23 _ _ fact822 («conditional_rule.closed-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1693 : Nonempty (sp67) := by
  have h3612 : Nonempty TopologyByExample.Helly.Space := condition519
  let : Nonempty TopologyByExample.Helly.Space := h3612
  have h3611 : Nonempty (sp67) := inferInstance
  exact h3611
private theorem fact1694 : ¬(T1Space (sp49)) :=
  have _h3613 : Nonempty (sp67) := condition1693
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1695 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h3616 : Nonempty (sp67) := condition1693
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1696 : ¬(T2Space (sp49)) :=
  have _h3619 : Nonempty (sp67) := condition1693
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1697 : TopologyByExample.DSpace (sp49) :=
  propLogic23 _ _ fact826 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1698 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic16 _ _ fact827 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1699 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic16 _ _ fact828 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1700 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic12 _ _ fact829 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1701 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic28 _ _ _ fact830 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1702 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic16 _ _ fact831 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1703 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic16 _ _ fact832 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1704 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic23 _ _ fact833 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1705 : CompactSpace (sp49) :=
  propLogic23 _ _ fact834 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1706 : LocallyCompactSpace (sp49) :=
  propLogic23 _ _ fact835 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1707 : ¬(PrespectralSpace (sp49)) :=
  propLogic16 _ _ fact836 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1708 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic23 _ _ fact837 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1709 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic16 _ _ fact838 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1710 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h3648 : Nonempty (sp67) := condition1693
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1711 : ¬(Finite (sp49)) :=
  propLogic16 _ _ fact840 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1712 : ¬(Countable (sp49)) :=
  propLogic16 _ _ fact841 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1713 : FirstCountableTopology (sp49) :=
  propLogic23 _ _ fact842 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1714 : ¬(SecondCountableTopology (sp49)) :=
  propLogic16 _ _ fact843 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1715 : BaireSpace (sp49) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1716 : T0Space (sp49) :=
  propLogic23 _ _ fact845 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1717 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic24 _ _ _ Shared03.fact94 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1718 : ¬(T1Space (sp61)) :=
  propLogic24 _ _ _ Shared03.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1719 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic24 _ _ _ Shared02.fact409 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1720 : ¬(T2Space (sp61)) :=
  propLogic24 _ _ _ Shared02.fact412 («conditional_rule.sum-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1721 : TopologyByExample.DSpace (sp61) :=
  propLogic49 _ _ _ fact491 Shared03.fact488 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1722 : TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space :=
  propLogic4 _ _ fact511 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Helly.Space)))
private theorem fact1723 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic49 _ _ _ fact1722 Shared02.fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1724 : TopologyByExample.SoberSpace (sp61) :=
  propLogic49 _ _ _ fact566 Shared02.fact401 («conditional_rule.sum-sober» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1725 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic13 _ _ _ fact553 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1726 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic13 _ _ _ fact555 («conditional_rule.sum-scott» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1727 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ _ fact558 («conditional_rule.sum-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1728 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ _ fact557 («conditional_rule.sum-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1729 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic49 _ _ _ fact504 Shared03.fact52 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1730 : CompactSpace (sp61) :=
  propLogic49 _ _ _ fact500 Shared03.fact39 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1731 : LocallyCompactSpace (sp61) :=
  propLogic49 _ _ _ fact503 Shared03.fact51 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1732 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ fact518 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic49 _ _ _ fact812 Shared03.fact1232 («conditional_rule.sum-coherent» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ _ fact567 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic13 _ _ _ fact517 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1736 : ¬(Finite (sp61)) :=
  propLogic13 _ _ _ fact570 («conditional_rule.sum-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1737 : ¬(Countable (sp61)) :=
  propLogic13 _ _ _ fact551 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1738 : FirstCountableTopology (sp61) :=
  propLogic49 _ _ _ fact530 Shared03.fact505 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1739 : ¬(SecondCountableTopology (sp61)) :=
  propLogic13 _ _ _ fact534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1740 : BaireSpace (sp61) :=
  propLogic49 _ _ _ fact1337 Shared02.fact403 («conditional_rule.sum-baire» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1741 : T0Space (sp61) :=
  propLogic49 _ _ _ fact538 Shared03.fact100 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1742 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact254 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1743 : Nonempty TopologyByExample.HofmannLawsonSpace := by
  have h3715 : Nonempty TopologyByExample.HofmannLawsonSpace := inferInstance
  exact h3715
private theorem fact1744 : ¬(T1Space (sp60)) :=
  have _h3716 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1743
  propLogic26 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1745 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3719 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1743
  propLogic26 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1746 : ¬(T2Space (sp60)) :=
  have _h3722 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1743
  propLogic26 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1747 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact246 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1748 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact249 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1749 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact253 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1750 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic25 _ _ Shared03.fact237 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1751 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic97 _ _ _ Shared03.fact252 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1752 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact240 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1753 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact239 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1754 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic43 _ _ Shared03.fact245 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1755 : ¬(CompactSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact243 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1756 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact238 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1757 : ¬(PrespectralSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact244 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1758 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic43 _ _ Shared03.fact242 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1759 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic69 _ _ Shared03.fact251 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1760 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3751 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1743
  propLogic26 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1761 : ¬(Finite (sp60)) :=
  propLogic69 _ _ Shared03.fact247 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1762 : ¬(Countable (sp60)) :=
  propLogic69 _ _ Shared03.fact236 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1763 : FirstCountableTopology (sp60) :=
  propLogic43 _ _ Shared03.fact248 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1764 : SecondCountableTopology (sp60) :=
  propLogic43 _ _ Shared03.fact235 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1765 : BaireSpace (sp60) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1766 : T0Space (sp60) :=
  propLogic43 _ _ Shared03.fact234 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1767 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact415 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1768 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact400 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1769 : ¬(T1Space (sp32)) :=
  propLogic1 _ _ fact1768 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp32)))
private theorem fact1770 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact418 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1771 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic0 _ _ fact1770 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp32)))
private theorem fact1772 : TopologyByExample.PathPreconnectedSpace (sp32) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1773 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  have _h3780 : Nonempty TopologyByExample.HofmannLawsonSpace := condition1743
  propLogic26 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HofmannLawsonSpace)))
private theorem fact1774 : ¬(TopologyByExample.ArcConnectedSpace (sp32)) :=
  propLogic25 _ _ fact1773 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1775 : ¬(T2Space (sp32)) :=
  propLogic35 _ _ _ fact1772 fact1774 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp32)))
private theorem fact1776 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact413 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1777 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic25 _ _ Shared00.fact385 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1778 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic97 _ _ _ Shared00.fact410 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1779 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact389 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1780 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact390 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1781 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic43 _ _ Shared00.fact397 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1782 : CompactSpace (sp32) :=
  propLogic43 _ _ Shared00.fact393 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1783 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact406 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1784 : ¬(PrespectralSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact395 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1785 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic43 _ _ Shared00.fact392 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1786 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic69 _ _ Shared00.fact408 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1787 : PreconnectedSpace (sp32) :=
  propLogic3 _ _ fact1772 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp32)))
private theorem fact1788 : ¬(IndiscreteTopology (sp32)) :=
  propLogic0 _ _ fact1786 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp32)))
private theorem fact1789 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic31 _ _ _ fact1787 fact1788 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp32)))
private theorem fact1790 : ¬(Finite (sp32)) :=
  propLogic69 _ _ Shared00.fact403 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1791 : ¬(Countable (sp32)) :=
  propLogic69 _ _ Shared00.fact398 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1792 : FirstCountableTopology (sp32) :=
  propLogic43 _ _ Shared00.fact405 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1793 : SecondCountableTopology (sp32) :=
  propLogic43 _ _ Shared00.fact411 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1794 : BaireSpace (sp32) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
private theorem fact1795 : T0Space (sp32) :=
  propLogic43 _ _ Shared00.fact416 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1796 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h3827 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h3828 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3827
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h3828
  have h3826 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h3827
    let h_nonempty := h3828
    exact (inferInstance))
  exact h3826
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1797 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h3830 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h3830
private theorem fact1798 : ¬(TopologyByExample.TDSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3829 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3831 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic13 _ _ _ Shared02.fact162 («conditional_rule.product-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1799 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := by
  have h3834 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h3834
  have h3835 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  let : Nonempty TopologyByExample.TwoLimitSequence := h3835
  have h3833 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := inferInstance
  exact h3833
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1800 : Nonempty TopologyByExample.Gao.Space := by
  have h3837 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h3837
private theorem fact1801 : ¬(TopologyByExample.TDSpace (sp31)) :=
  have _h3836 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3838 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic13 _ _ _ fact1798 («conditional_rule.product-t-d» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1802 : Countable TopologyByExample.Gao.Space := inferInstance
private theorem fact1803 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
private theorem fact1804 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1805 : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic31 _ _ _ fact1802 fact1804 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1806 : ¬(T1Space (sp31)) :=
  have _h3845 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3846 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1805 («conditional_rule.product-t1» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1807 : LocallyCompactSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1808 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
private theorem fact1809 : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h3852 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic0 _ _ fact1808 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
private theorem fact1810 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.Gao.Space) :=
  propLogic48 _ _ _ fact1807 fact1809 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.Gao.Space)))
private theorem fact1811 : ¬(TopologyByExample.KCSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact1810 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1812 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3856 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3857 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic54 _ _ _ fact1811 («conditional_rule.product-kc-space-factors» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1813 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1802 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1814 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogic48 _ _ _ fact1813 fact1804 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1815 : ¬(T2Space (sp31)) :=
  have _h3864 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3865 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1814 («conditional_rule.product-t2» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1816 : ¬(TopologyByExample.DSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3869 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3870 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic13 _ _ _ Shared02.fact144 («conditional_rule.product-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1817 : ¬(TopologyByExample.DSpace (sp31)) :=
  have _h3872 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3873 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic13 _ _ _ fact1816 («conditional_rule.product-d-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1818 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  have _h3876 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3877 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic55 _ _ _ _ _ fact1810 («conditional_rule.product-well-filtered-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1819 : ¬(TopologyByExample.SoberSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact1810 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Gao.Space)))
private theorem fact1820 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  have _h3882 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3883 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1819 («conditional_rule.product-sober» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1821 : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
private theorem fact1822 : ¬(AlexandrovDiscrete TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact1821 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1823 : ¬(AlexandrovDiscrete (sp31)) :=
  have _h3888 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3889 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1822 («conditional_rule.product-alexandrov» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1824 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3893 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3894 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic55 _ _ _ _ _ Shared03.fact1484 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1825 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  have _h3896 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3897 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic27 _ _ _ _ _ fact1824 («conditional_rule.product-scott-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1826 : ¬(TopologyByExample.BSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3901 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3902 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic13 _ _ _ Shared02.fact127 («conditional_rule.product-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1827 : ¬(TopologyByExample.BSpace (sp31)) :=
  have _h3904 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3905 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic13 _ _ _ fact1826 («conditional_rule.product-b-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1828 : ¬(TopologyByExample.CSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3909 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3910 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic24 _ _ _ Shared03.fact1469 («conditional_rule.product-c-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1829 : ¬(TopologyByExample.CSpace (sp31)) :=
  have _h3912 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3913 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic13 _ _ _ fact1828 («conditional_rule.product-c-space» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1830 : TopologyByExample.CoreCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact140 Shared03.fact1477 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1831 : TopologyByExample.CoreCompactSpace TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1807 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1832 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic20 _ _ _ fact1830 fact1831 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1833 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1803 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1834 : ¬(CountablyCompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact1833 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1835 : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  propLogic0 _ _ fact1834 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1836 : ¬(CompactSpace (sp31)) :=
  have _h3928 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3929 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1835 («conditional_rule.product-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1837 : LocallyCompactSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact139 Shared03.fact1476 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1838 : LocallyCompactSpace (sp31) :=
  propLogic20 _ _ _ fact1837 fact1807 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1839 : ¬(PrespectralSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3937 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3938 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic13 _ _ _ Shared02.fact126 («conditional_rule.product-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1840 : ¬(PrespectralSpace (sp31)) :=
  have _h3940 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3941 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic13 _ _ _ fact1839 («conditional_rule.product-compact-open-basis» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1841 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) :=
  have _h3945 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1796
  have _h3946 : Nonempty TopologyByExample.TwoLimitSequence := condition1797
  propLogic18 _ _ _ _ _ Shared03.fact1473 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1842 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  have _h3948 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3949 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic62 _ _ _ _ _ fact1841 («conditional_rule.product-coherent-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1843 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1835 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Gao.Space)))
private theorem fact1844 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  have _h3954 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3955 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1843 («conditional_rule.product-noetherian» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1845 : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
private theorem fact1846 : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic4 _ _ fact1845 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1847 : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic31 _ _ _ fact1846 fact1821 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
private theorem fact1848 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3962 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3963 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1847 («conditional_rule.product-zero-dimensional» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1849 : ¬(Finite TopologyByExample.Gao.Space) :=
  propLogic1 _ _ fact1822 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Gao.Space)))
private theorem fact1850 : ¬(Finite (sp31)) :=
  have _h3968 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3969 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic24 _ _ _ fact1849 («conditional_rule.product-finite» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1851 : Countable ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact142 Shared03.fact1479 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1852 : Countable (sp31) :=
  propLogic20 _ _ _ fact1851 fact1802 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1853 : FirstCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact151 Shared03.fact1481 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1854 : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
private theorem fact1855 : FirstCountableTopology TopologyByExample.Gao.Space :=
  propLogic3 _ _ fact1854 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Gao.Space)))
private theorem fact1856 : FirstCountableTopology (sp31) :=
  propLogic20 _ _ _ fact1853 fact1855 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1857 : SecondCountableTopology ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact150 Shared03.fact1478 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1858 : SecondCountableTopology (sp31) :=
  propLogic20 _ _ _ fact1857 fact1854 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1859 : ¬(BaireSpace (sp31)) :=
  have _h3986 : Nonempty ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) := condition1799
  have _h3987 : Nonempty TopologyByExample.Gao.Space := condition1800
  propLogic72 _ _ _ _ _ _ _ fact1809 («conditional_rule.product-baire-transfers» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
private theorem fact1860 : T0Space ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) :=
  propLogic20 _ _ _ Shared02.fact146 Shared03.fact1486 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))) (Y := (TopologyByExample.TwoLimitSequence)))
private theorem fact1861 : T0Space TopologyByExample.Gao.Space := inferInstance
private theorem fact1862 : T0Space (sp31) :=
  propLogic20 _ _ _ fact1860 fact1861 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.Gao.Space)))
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
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact1000, fact150, fact151, fact152, Shared02.fact983, Shared02.fact1008, Shared02.fact999, Shared02.fact962, Shared02.fact995, Shared02.fact966, Shared02.fact967, Shared02.fact977, Shared02.fact970, Shared02.fact990, Shared02.fact972, Shared02.fact968, Shared02.fact992, fact153, Shared02.fact985, Shared02.fact979, Shared02.fact989, Shared02.fact997, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false Shared02.fact1000) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true Shared02.fact983) (dec_true Shared02.fact1008) (dec_false Shared02.fact999) (dec_false Shared02.fact962) (dec_false Shared02.fact995) (dec_false Shared02.fact966) (dec_false Shared02.fact967) (dec_false Shared02.fact977) (dec_false Shared02.fact970) (dec_false Shared02.fact990) (dec_false Shared02.fact972) (dec_false Shared02.fact968) (dec_false Shared02.fact992) (dec_false fact153) (dec_false Shared02.fact985) (dec_true Shared02.fact979) (dec_false Shared02.fact989) (dec_false Shared02.fact997) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact1002, realises136⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact155) (dec_true fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_true fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact178, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨Shared01.fact444, fact183, fact184, fact185, Shared01.fact417, Shared01.fact459, Shared01.fact441, Shared01.fact384, Shared01.fact435, Shared01.fact389, Shared01.fact391, Shared01.fact406, Shared01.fact397, Shared01.fact428, Shared01.fact400, Shared01.fact396, Shared01.fact431, fact186, Shared01.fact421, Shared01.fact411, Shared01.fact426, Shared01.fact438, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false Shared01.fact444) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true Shared01.fact417) (dec_true Shared01.fact459) (dec_false Shared01.fact441) (dec_false Shared01.fact384) (dec_false Shared01.fact435) (dec_false Shared01.fact389) (dec_false Shared01.fact391) (dec_false Shared01.fact406) (dec_true Shared01.fact397) (dec_false Shared01.fact428) (dec_false Shared01.fact400) (dec_false Shared01.fact396) (dec_false Shared01.fact431) (dec_false fact186) (dec_false Shared01.fact421) (dec_true Shared01.fact411) (dec_false Shared01.fact426) (dec_false Shared01.fact438) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared01.fact450, realises149⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact211, realises172⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact225, fact233, fact241, fact245, fact248, fact251, fact252, fact253, fact254, fact256, fact257, fact259, fact263, fact265, fact270, fact271⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact225) (dec_false fact233) (dec_false fact241) (dec_false fact245) (dec_false fact248) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact256) (dec_false fact257) (dec_false fact259) (dec_false fact263) (dec_true fact265) (dec_false fact270) (dec_false fact271)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact273, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact297, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact298, fact299, fact300, fact301, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact314, fact316, fact318, fact320, fact322, fact324, fact325, fact326, fact328, fact330, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_false fact314) (dec_false fact316) (dec_false fact318) (dec_false fact320) (dec_false fact322) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact328) (dec_true fact330) (dec_false fact332) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact335, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact359, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_false fact381) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact383, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact384, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact384) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact408, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact409, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact409) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact433, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact434, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact434) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_true fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_true fact456) (dec_false fact457) (dec_false fact458)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact459, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact460, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact460) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_true fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_true fact481) (dec_false fact482) (dec_false fact483)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact484, realises223⟩
-- 00001000000111000000100: sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness237 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact485, fact486, fact487, fact488, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact506, fact508, fact510, fact521, fact523, fact525, fact526, fact527, fact529, fact532, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises237 : Core.studyRow (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  Core.mk_realises 1062928 (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_true fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_true fact506) (dec_true fact508) (dec_true fact510) (dec_false fact521) (dec_false fact523) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact529) (dec_true fact532) (dec_false fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow237 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062928 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact540, realises237⟩
-- 10001000000111000000100: sum(helly-space, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness238 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact554, fact556, fact559, fact560, fact561, fact562, fact563, fact564, fact565, fact568, fact569, fact571, fact572, fact573, fact574, fact575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises238 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  Core.mk_realises 1062929 (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_true fact546) (dec_false fact547) (dec_false fact548) (dec_false fact554) (dec_false fact556) (dec_false fact559) (dec_false fact560) (dec_true fact561) (dec_true fact562) (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact568) (dec_false fact569) (dec_false fact571) (dec_false fact572) (dec_true fact573) (dec_false fact574) (dec_false fact575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow238 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact576, realises238⟩
-- 11001000000111000000100: sum(helly-space, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness239 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises239 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  Core.mk_realises 1062931 (dec_true fact577) (dec_true fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact586) (dec_false fact587) (dec_true fact588) (dec_true fact589) (dec_true fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow239 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062931 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact600, realises239⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact625, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_false fact647) (dec_false fact648)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact649, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_true fact670) (dec_false fact671) (dec_false fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact673, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact697, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_true fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact721, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact722, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact722) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact746, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact747, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact747) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_true fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_true fact760) (dec_false fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact771, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact772, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact772) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact796, realises275⟩
-- 00001000000111010000100: sum(helly-space, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness289 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises289 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  Core.mk_realises 1095696 (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_true fact808) (dec_true fact809) (dec_true fact810) (dec_false fact811) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_true fact818) (dec_false fact819) (dec_false fact820)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow289 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact821, realises289⟩
-- 11001000000111010000100: sum(helly-space, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness291 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises291 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  Core.mk_realises 1095699 (dec_true fact822) (dec_true fact823) (dec_false fact824) (dec_false fact825) (dec_true fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow291 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095699 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)), inferInstance, fact845, realises291⟩
-- 00000000000100010000110: hofmann-lawson-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness379 : (¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T1Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(T2Space TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(CompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Finite TopologyByExample.HofmannLawsonSpace)) ∧ (¬(Countable TopologyByExample.HofmannLawsonSpace)) ∧ (FirstCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (SecondCountableTopology TopologyByExample.HofmannLawsonSpace) ∧ (¬(BaireSpace TopologyByExample.HofmannLawsonSpace)) := ⟨Shared03.fact254, Shared03.fact255, Shared03.fact250, Shared03.fact256, Shared03.fact246, Shared03.fact249, Shared03.fact253, Shared03.fact237, Shared03.fact252, Shared03.fact240, Shared03.fact239, Shared03.fact245, Shared03.fact243, Shared03.fact238, Shared03.fact244, Shared03.fact242, Shared03.fact251, Shared03.fact258, Shared03.fact247, Shared03.fact236, Shared03.fact248, Shared03.fact235, Shared03.fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises379 : Core.studyRow (TopologyByExample.HofmannLawsonSpace) = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  Core.mk_realises 3180544 (dec_false Shared03.fact254) (dec_false Shared03.fact255) (dec_false Shared03.fact250) (dec_false Shared03.fact256) (dec_false Shared03.fact246) (dec_false Shared03.fact249) (dec_false Shared03.fact253) (dec_false Shared03.fact237) (dec_false Shared03.fact252) (dec_false Shared03.fact240) (dec_false Shared03.fact239) (dec_true Shared03.fact245) (dec_false Shared03.fact243) (dec_false Shared03.fact238) (dec_false Shared03.fact244) (dec_true Shared03.fact242) (dec_false Shared03.fact251) (dec_false Shared03.fact258) (dec_false Shared03.fact247) (dec_false Shared03.fact236) (dec_true Shared03.fact248) (dec_true Shared03.fact235) (dec_false Shared03.fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow379 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3180544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HofmannLawsonSpace), inferInstance, Shared03.fact234, realises379⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact849, fact852, fact853, fact854, fact856, fact859, fact858, fact862, fact864, fact867, fact868, fact871, fact875, fact876, fact883, fact884, fact886, fact887, fact890, fact893, fact894, fact895, fact899⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact849) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact856) (dec_true fact859) (dec_true fact858) (dec_false fact862) (dec_false fact864) (dec_false fact867) (dec_false fact868) (dec_true fact871) (dec_false fact875) (dec_true fact876) (dec_false fact883) (dec_false fact884) (dec_false fact886) (dec_false fact887) (dec_false fact890) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_true fact899)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact901, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact902, fact903, fact904, fact905, fact906, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact908) (dec_true fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_true fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact927, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact848, fact847, fact877, fact846, fact855, fact907, fact857, fact861, fact863, fact866, fact865, fact870, fact874, fact869, fact882, fact918, fact885, fact881, fact889, fact892, fact860, fact888, fact898⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact848) (dec_true fact847) (dec_true fact877) (dec_true fact846) (dec_true fact855) (dec_true fact907) (dec_true fact857) (dec_false fact861) (dec_false fact863) (dec_false fact866) (dec_false fact865) (dec_true fact870) (dec_false fact874) (dec_true fact869) (dec_false fact882) (dec_true fact918) (dec_false fact885) (dec_false fact881) (dec_false fact889) (dec_false fact892) (dec_false fact860) (dec_false fact888) (dec_true fact898)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact900, realises616⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_false fact949) (dec_true fact950)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact951, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact975⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_true fact972) (dec_false fact973) (dec_true fact975)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact976, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_true fact997) (dec_false fact998) (dec_true fact999)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1000, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_true fact1023)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1024, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1025, fact1026, fact1027, fact1028, fact1029, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_true fact1031) (dec_true fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1049, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1050, fact1051, fact1052, fact1053, fact1054, fact1056, fact1055, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_true fact1056) (dec_true fact1055) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1073, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1074, fact1075, fact1076, fact1077, fact303, fact1079, fact1078, fact1080, fact1081, fact1082, fact1083, fact313, fact315, fact317, fact319, fact321, fact323, fact1084, fact1085, fact327, fact329, fact331, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact303) (dec_true fact1079) (dec_true fact1078) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact313) (dec_false fact315) (dec_false fact317) (dec_false fact319) (dec_false fact321) (dec_false fact323) (dec_false fact1084) (dec_false fact1085) (dec_false fact327) (dec_true fact329) (dec_false fact331) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact334, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1087, fact1089, fact1091, fact1095, fact1088, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1090, fact1106, fact1110, fact1111, fact1112, fact1113, fact1108, fact1114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1087) (dec_false fact1089) (dec_false fact1091) (dec_false fact1095) (dec_false fact1088) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1090) (dec_false fact1106) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1108) (dec_true fact1114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1115, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1116, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1116) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_false fact1138) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1140, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1141, fact1142, fact1144, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1143, fact1160, fact1164, fact1165, fact1166, fact1167, fact1162, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1141) (dec_false fact1142) (dec_false fact1144) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1143) (dec_false fact1160) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1162) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1169, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1170, fact1188, fact1190, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1189, fact1205, fact1208, fact1209, fact1210, fact1211, fact1206, fact1212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1170) (dec_false fact1188) (dec_false fact1190) (dec_false fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_true fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1189) (dec_false fact1205) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1206) (dec_true fact1212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1213, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1214, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1214) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_true fact1237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1238, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_true fact1243) (dec_true fact1244) (dec_true fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1262, realises754⟩
-- 00001000000111000000101: closed-extension(sum(product(helly-space, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness770 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1263, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises770 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  Core.mk_realises 5257232 (dec_false fact1263) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_true fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_false fact1286) (dec_true fact1287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow770 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257232 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1288, realises770⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1289, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1289) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_false fact1311) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1313, realises771⟩
-- 10001110000111000000101: product(helly-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness773 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1320, fact1319, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1338⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises773 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  Core.mk_realises 5257329 (dec_true fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_true fact1320) (dec_true fact1319) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_true fact1326) (dec_true fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_false fact1335) (dec_true fact1338)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow773 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1339, realises773⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1340, fact1341, fact1342, fact1343, fact492, fact1345, fact1344, fact1346, fact1347, fact1348, fact1349, fact505, fact507, fact509, fact520, fact522, fact524, fact1350, fact1351, fact528, fact531, fact535, fact1352⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1340) (dec_true fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact492) (dec_true fact1345) (dec_true fact1344) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact505) (dec_true fact507) (dec_true fact509) (dec_false fact520) (dec_false fact522) (dec_false fact524) (dec_false fact1350) (dec_false fact1351) (dec_false fact528) (dec_true fact531) (dec_false fact535) (dec_true fact1352)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact539, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_true fact1375)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1376, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_true fact1399)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1400, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_true fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_true fact1421) (dec_false fact1422) (dec_true fact1423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1424, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_true fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1448, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1472, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_false fact1494) (dec_true fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1496, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact231, fact230, fact234, fact229, fact302, fact1030, fact246, fact224, fact232, fact240, fact244, fact247, fact250, fact243, fact239, fact616, fact255, fact238, fact258, fact262, fact264, fact269, fact974⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact231) (dec_true fact230) (dec_true fact234) (dec_true fact229) (dec_true fact302) (dec_true fact1030) (dec_true fact246) (dec_false fact224) (dec_false fact232) (dec_false fact240) (dec_false fact244) (dec_false fact247) (dec_false fact250) (dec_false fact243) (dec_false fact239) (dec_true fact616) (dec_false fact255) (dec_false fact238) (dec_false fact258) (dec_false fact262) (dec_true fact264) (dec_false fact269) (dec_true fact974)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact272, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1497, fact1499, fact1501, fact1505, fact1498, fact1500, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1520, fact1521, fact1522, fact1523, fact1518, fact1524⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1497) (dec_false fact1499) (dec_false fact1501) (dec_false fact1505) (dec_false fact1498) (dec_false fact1500) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_false fact1516) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_true fact1523) (dec_false fact1518) (dec_true fact1524)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1525, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1526, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1526) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_true fact1547) (dec_false fact1548) (dec_true fact1549)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1550, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1551, fact1552, fact1554, fact1558, fact1559, fact1553, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1574, fact1575, fact1576, fact1577, fact1572, fact1578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1551) (dec_false fact1552) (dec_false fact1554) (dec_false fact1558) (dec_true fact1559) (dec_false fact1553) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_false fact1570) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1572) (dec_true fact1578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1579, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1580, fact1592, fact1594, fact1597, fact1598, fact1593, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1612, fact1613, fact1614, fact1615, fact1610, fact1616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1580) (dec_false fact1592) (dec_false fact1594) (dec_false fact1597) (dec_true fact1598) (dec_false fact1593) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_true fact1615) (dec_false fact1610) (dec_true fact1616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1617, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1618, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1618) (dec_false fact1620) (dec_false fact1621) (dec_false fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_false fact1626) (dec_false fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_false fact1632) (dec_false fact1633) (dec_true fact1634) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_true fact1639) (dec_false fact1640) (dec_true fact1641)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1642, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1656) (dec_false fact1657) (dec_true fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_false fact1662) (dec_true fact1663) (dec_false fact1664) (dec_true fact1665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1666, realises823⟩
-- 00001000000111010000101: closed-extension(sum(helly-space, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness839 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1667, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises839 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  Core.mk_realises 5290000 (dec_false fact1667) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_false fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_false fact1689) (dec_true fact1690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow839 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290000 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1691, realises839⟩
-- 10001000000111010000101: closed-extension(sum(helly-space, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness840 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1692, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises840 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  Core.mk_realises 5290001 (dec_true fact1692) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_false fact1702) (dec_false fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_false fact1707) (dec_true fact1708) (dec_false fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_false fact1714) (dec_true fact1715)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow840 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1716, realises840⟩
-- 00001110000111010000101: sum(helly-space, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness841 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1717, fact1718, fact1719, fact1720, fact1721, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises841 : Core.studyRow ((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  Core.mk_realises 5290096 (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_true fact1721) (dec_true fact1723) (dec_true fact1724) (dec_false fact1725) (dec_false fact1726) (dec_false fact1727) (dec_false fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_false fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738) (dec_false fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow841 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290096 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1741, realises841⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨fact541, fact490, fact511, fact489, fact491, fact1722, fact566, fact553, fact555, fact558, fact557, fact504, fact500, fact503, fact518, fact812, fact567, fact517, fact570, fact551, fact530, fact534, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true fact541) (dec_true fact490) (dec_true fact511) (dec_true fact489) (dec_true fact491) (dec_true fact1722) (dec_true fact566) (dec_false fact553) (dec_false fact555) (dec_false fact558) (dec_false fact557) (dec_true fact504) (dec_true fact500) (dec_true fact503) (dec_false fact518) (dec_true fact812) (dec_false fact567) (dec_false fact517) (dec_false fact570) (dec_false fact551) (dec_true fact530) (dec_false fact534) (dec_true fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, fact538, realises843⟩
-- 00000000000100010000111: closed-extension(hofmann-lawson-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness958 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace))) := ⟨fact1742, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760, fact1761, fact1762, fact1763, fact1764, fact1765⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises958 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)) = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  Core.mk_realises 7374848 (dec_false fact1742) (dec_false fact1744) (dec_false fact1745) (dec_false fact1746) (dec_false fact1747) (dec_false fact1748) (dec_false fact1749) (dec_false fact1750) (dec_false fact1751) (dec_false fact1752) (dec_false fact1753) (dec_true fact1754) (dec_false fact1755) (dec_false fact1756) (dec_false fact1757) (dec_true fact1758) (dec_false fact1759) (dec_false fact1760) (dec_false fact1761) (dec_false fact1762) (dec_true fact1763) (dec_true fact1764) (dec_true fact1765)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow958 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7374848 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HofmannLawsonSpace)), inferInstance, fact1766, realises958⟩
-- 00000000000110010000111: closed-extension(open-extension(hofmann-lawson-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness965 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)))) := ⟨fact1767, fact1769, fact1771, fact1775, fact1768, fact1770, fact1776, fact1777, fact1778, fact1779, fact1780, fact1781, fact1782, fact1783, fact1784, fact1785, fact1786, fact1789, fact1790, fact1791, fact1792, fact1793, fact1794⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises965 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  Core.mk_realises 7378944 (dec_false fact1767) (dec_false fact1769) (dec_false fact1771) (dec_false fact1775) (dec_false fact1768) (dec_false fact1770) (dec_false fact1776) (dec_false fact1777) (dec_false fact1778) (dec_false fact1779) (dec_false fact1780) (dec_true fact1781) (dec_true fact1782) (dec_false fact1783) (dec_false fact1784) (dec_true fact1785) (dec_false fact1786) (dec_false fact1789) (dec_false fact1790) (dec_false fact1791) (dec_true fact1792) (dec_true fact1793) (dec_true fact1794)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow965 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7378944 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))), inferInstance, fact1795, realises965⟩
-- 00000000000101000001110: product(product(right-order-rational-unit-interval, two-limit-sequence), gao-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1123 : (¬(TopologyByExample.TDSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T1Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.KCSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(T2Space (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.DSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.SoberSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(AlexandrovDiscrete (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.ScottTopologySpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.BSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (TopologyByExample.CoreCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(CompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (LocallyCompactSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(PrespectralSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologyByExample.CoherentSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(TopologicalSpace.NoetherianSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(ZeroDimensionalSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (¬(Finite (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) ∧ (Countable (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (FirstCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (SecondCountableTopology (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space))) ∧ (¬(BaireSpace (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)))) := ⟨fact1801, fact1806, fact1812, fact1815, fact1817, fact1818, fact1820, fact1823, fact1825, fact1827, fact1829, fact1832, fact1836, fact1838, fact1840, fact1842, fact1844, fact1848, fact1850, fact1852, fact1856, fact1858, fact1859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1123 : Core.studyRow (((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)) = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  Core.mk_realises 3680256 (dec_false fact1801) (dec_false fact1806) (dec_false fact1812) (dec_false fact1815) (dec_false fact1817) (dec_false fact1818) (dec_false fact1820) (dec_false fact1823) (dec_false fact1825) (dec_false fact1827) (dec_false fact1829) (dec_true fact1832) (dec_false fact1836) (dec_true fact1838) (dec_false fact1840) (dec_false fact1842) (dec_false fact1844) (dec_false fact1848) (dec_false fact1850) (dec_true fact1852) (dec_true fact1856) (dec_true fact1858) (dec_false fact1859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1123 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3680256 : Nat).testBit i.val) :=
  ⟨(((Topology.WithUpper (Icc (0 : ℚ) 1)) × (TopologyByExample.TwoLimitSequence)) × (TopologyByExample.Gao.Space)), inferInstance, fact1862, realises1123⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
