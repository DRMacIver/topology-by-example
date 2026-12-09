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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.Helly
import TopologyByExample.Spaces.LambdaConnectedness
import TopologyByExample.Spaces.LambdaCovering
import TopologyByExample.Spaces.LambdaLargeSubspace
import TopologyByExample.Spaces.LambdaPaths
public import TopologyByExample.Spaces.LambdaProfile
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp11 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp15 := ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp22 := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp23 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp24 := TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp25 := TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp26 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp29 := (TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp31 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))
private noncomputable abbrev sp33 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := (ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp37 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp38 := (ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp39 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp41 := (TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp49 := (TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp51 := (TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp53 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp55 := (TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)
private noncomputable abbrev sp56 := (TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp58 := TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)
private noncomputable abbrev sp59 := (TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp60 := (ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))
private noncomputable abbrev sp61 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)
private noncomputable abbrev sp66 := (TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic65 _ _ _ Shared03.fact908 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact1 : ¬(T1Space (sp22)) :=
  propLogic65 _ _ _ Shared03.fact911 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic65 _ _ _ Shared03.fact904 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact3 : ¬(T2Space (sp22)) :=
  propLogic66 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact4 : TopologyByExample.DSpace (sp22) :=
  propLogic64 _ _ _ Shared03.fact1052 Shared03.fact901 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic64 _ _ _ Shared03.fact1047 Shared03.fact914 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact12 : ¬(CompactSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact13 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact14 : ¬(PrespectralSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic65 _ _ _ Shared03.fact896 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic66 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact18 : ¬(Finite (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact19 : ¬(Countable (sp22)) :=
  propLogic65 _ _ _ Shared03.fact898 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact20 : ¬(FirstCountableTopology (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact21 : ¬(SecondCountableTopology (sp22)) :=
  propLogic66 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact22 : ¬(BaireSpace (sp22)) :=
  propLogic66 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact23 : T0Space (sp22) :=
  propLogic64 _ _ _ Shared03.fact1071 Shared03.fact909 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))
private theorem fact24 : TopologyByExample.TDSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact873 Shared03.fact1063 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact25 : T1Space (sp49) :=
  propLogic63 _ _ _ Shared03.fact862 Shared03.fact1028 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ Shared02.fact1090 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact27 : ¬(T2Space (sp49)) :=
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact28 : TopologyByExample.DSpace (sp49) :=
  propLogic63 _ _ _ Shared03.fact863 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact29 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic63 _ _ _ Shared02.fact1094 Shared03.fact1047 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact30 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact31 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact32 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact33 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact34 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact35 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact36 : ¬(CompactSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact37 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact38 : ¬(PrespectralSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact39 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact850 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact40 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact41 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact42 : ¬(Finite (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact43 : ¬(Countable (sp49)) :=
  propLogic44 _ _ _ Shared03.fact860 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact44 : ¬(FirstCountableTopology (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact45 : ¬(SecondCountableTopology (sp49)) :=
  propLogic41 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact46 : ¬(BaireSpace (sp49)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact47 : T0Space (sp49) :=
  propLogic63 _ _ _ Shared03.fact885 Shared03.fact1071 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact48 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic76 _ _ fact0 («conditional_rule.open-extension-t-d» (X := (sp22)))
private theorem fact49 : ¬(T1Space (sp9)) :=
  have h102 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h102
  have h103 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h103
  have h101 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h101
  have _h100 : Nonempty (sp22) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp22)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h108 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h108
  have h109 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h109
  have h107 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h107
  have _h106 : Nonempty (sp22) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp22)))
private theorem fact51 : ¬(T2Space (sp9)) :=
  have h114 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h114
  have h115 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h115
  have h113 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h113
  have _h112 : Nonempty (sp22) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp22)))
private theorem fact52 : TopologyByExample.DSpace (sp9) :=
  propLogic71 _ _ fact4 («conditional_rule.open-extension-d-space» (X := (sp22)))
private theorem fact53 : TopologyByExample.WellFilteredSpace (sp9) :=
  propLogic71 _ _ fact5 («conditional_rule.open-extension-well-filtered» (X := (sp22)))
private theorem fact54 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic76 _ _ fact6 («conditional_rule.open-extension-sober» (X := (sp22)))
private theorem fact55 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic76 _ _ fact7 («conditional_rule.open-extension-alexandrov» (X := (sp22)))
private theorem fact56 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic76 _ _ fact8 («conditional_rule.open-extension-scott» (X := (sp22)))
private theorem fact57 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic76 _ _ fact9 («conditional_rule.open-extension-b-space» (X := (sp22)))
private theorem fact58 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic76 _ _ fact10 («conditional_rule.open-extension-c-space» (X := (sp22)))
private theorem fact59 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic76 _ _ fact11 («conditional_rule.open-extension-core-compact» (X := (sp22)))
private theorem fact60 : CompactSpace (sp9) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp22)))
private theorem fact61 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic76 _ _ fact13 («conditional_rule.open-extension-locally-compact» (X := (sp22)))
private theorem fact62 : ¬(PrespectralSpace (sp9)) :=
  propLogic76 _ _ fact14 («conditional_rule.open-extension-compact-open-basis» (X := (sp22)))
private theorem fact63 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic76 _ _ fact15 («conditional_rule.open-extension-coherent» (X := (sp22)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic76 _ _ fact16 («conditional_rule.open-extension-noetherian» (X := (sp22)))
private theorem fact65 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h146 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h146
  have h147 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h147
  have h145 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) := h145
  have _h144 : Nonempty (sp22) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp22)))
private theorem fact66 : ¬(Finite (sp9)) :=
  propLogic76 _ _ fact18 («conditional_rule.open-extension-finite» (X := (sp22)))
private theorem fact67 : ¬(Countable (sp9)) :=
  propLogic76 _ _ fact19 («conditional_rule.open-extension-countable» (X := (sp22)))
private theorem fact68 : ¬(FirstCountableTopology (sp9)) :=
  propLogic76 _ _ fact20 («conditional_rule.open-extension-first-countable» (X := (sp22)))
private theorem fact69 : ¬(SecondCountableTopology (sp9)) :=
  propLogic76 _ _ fact21 («conditional_rule.open-extension-second-countable» (X := (sp22)))
private theorem fact70 : ¬(BaireSpace (sp9)) :=
  propLogic76 _ _ fact22 («conditional_rule.open-extension-baire» (X := (sp22)))
private theorem fact71 : T0Space (sp9) :=
  propLogic71 _ _ fact23 («conditional_rule.open-extension-t0» (X := (sp22)))
private theorem fact72 : TopologyByExample.TDSpace (sp28) :=
  propLogic71 _ _ fact24 («conditional_rule.open-extension-t-d» (X := (sp49)))
private theorem fact73 : ¬(T1Space (sp28)) :=
  have h165 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h165
  have _h164 : Nonempty (sp49) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact74 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have h169 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h169
  have _h168 : Nonempty (sp49) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact75 : ¬(T2Space (sp28)) :=
  have h173 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h173
  have _h172 : Nonempty (sp49) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact76 : TopologyByExample.DSpace (sp28) :=
  propLogic71 _ _ fact28 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact77 : TopologyByExample.WellFilteredSpace (sp28) :=
  propLogic71 _ _ fact29 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact78 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic76 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact79 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic76 _ _ fact31 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact80 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic76 _ _ fact32 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact81 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic76 _ _ fact33 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact82 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic76 _ _ fact34 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact83 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic76 _ _ fact35 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact84 : CompactSpace (sp28) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact85 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic76 _ _ fact37 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact86 : ¬(PrespectralSpace (sp28)) :=
  propLogic76 _ _ fact38 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact87 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic76 _ _ fact39 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact88 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic76 _ _ fact40 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact89 : ¬(ZeroDimensionalSpace (sp28)) :=
  have h203 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h203
  have _h202 : Nonempty (sp49) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact90 : ¬(Finite (sp28)) :=
  propLogic76 _ _ fact42 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact91 : ¬(Countable (sp28)) :=
  propLogic76 _ _ fact43 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact92 : ¬(FirstCountableTopology (sp28)) :=
  propLogic76 _ _ fact44 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact93 : ¬(SecondCountableTopology (sp28)) :=
  propLogic76 _ _ fact45 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact94 : ¬(BaireSpace (sp28)) :=
  propLogic76 _ _ fact46 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact95 : T0Space (sp28) :=
  propLogic71 _ _ fact47 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact96 : ¬(TopologyByExample.TDSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact907 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact97 : ¬(T1Space (sp47)) :=
  propLogic44 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact98 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic44 _ _ _ Shared03.fact903 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact99 : ¬(T2Space (sp47)) :=
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact100 : TopologyByExample.DSpace (sp47) :=
  propLogic63 _ _ _ Shared03.fact900 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact101 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic63 _ _ _ Shared03.fact894 Shared03.fact1047 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact102 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact103 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact104 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact105 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact106 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact107 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact108 : ¬(CompactSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact109 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact110 : ¬(PrespectralSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact111 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic63 _ _ _ Shared02.fact876 Shared03.fact1041 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact112 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact114 : ¬(Finite (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact115 : ¬(Countable (sp47)) :=
  propLogic44 _ _ _ Shared03.fact897 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact116 : ¬(FirstCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact117 : ¬(SecondCountableTopology (sp47)) :=
  propLogic41 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact118 : ¬(BaireSpace (sp47)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact119 : T0Space (sp47) :=
  propLogic63 _ _ _ Shared03.fact899 Shared03.fact1071 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact120 : TopologyByExample.TDSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact501 Shared01.fact344 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact121 : ¬(T1Space (sp34)) :=
  propLogic57 _ _ _ Shared01.fact321 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact122 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact323 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact123 : ¬(T2Space (sp34)) :=
  propLogic57 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact124 : TopologyByExample.DSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact492 Shared01.fact312 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact125 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact505 Shared01.fact348 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact126 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact343 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact127 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic57 _ _ _ Shared01.fact278 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact128 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact339 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact129 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact282 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact130 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact294 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact131 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact309 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact132 : ¬(CompactSpace (sp34)) :=
  propLogic55 _ _ _ Shared03.fact486 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact133 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact324 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact134 : ¬(PrespectralSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact301 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact135 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact485 Shared01.fact298 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact136 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact331 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact137 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact138 : ¬(Finite (sp34)) :=
  propLogic57 _ _ _ Shared01.fact314 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact139 : ¬(Countable (sp34)) :=
  propLogic55 _ _ _ Shared03.fact490 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact140 : ¬(FirstCountableTopology (sp34)) :=
  propLogic57 _ _ _ Shared01.fact318 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact141 : ¬(SecondCountableTopology (sp34)) :=
  propLogic57 _ _ _ Shared01.fact341 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact142 : ¬(BaireSpace (sp34)) :=
  propLogic57 _ _ _ Shared01.fact293 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact143 : T0Space (sp34) :=
  propLogic62 _ _ _ Shared03.fact503 Shared01.fact346 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact144 : TopologyByExample.TDSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact501 Shared03.fact1063 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact145 : T1Space (sp60) :=
  propLogic62 _ _ _ Shared03.fact504 Shared03.fact1028 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact146 : TopologyByExample.KCSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact484 Shared03.fact1040 («conditional_rule.sum-kc-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact147 : ¬(T2Space (sp60)) :=
  propLogic57 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact148 : TopologyByExample.DSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact492 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact149 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact505 Shared03.fact1047 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact150 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact151 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact152 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact153 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact154 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact155 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact156 : ¬(CompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact157 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact158 : ¬(PrespectralSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact159 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic62 _ _ _ Shared03.fact485 Shared03.fact1041 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact160 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact161 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic57 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact162 : ¬(Finite (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact163 : ¬(Countable (sp60)) :=
  propLogic55 _ _ _ Shared03.fact490 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact164 : ¬(FirstCountableTopology (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact165 : ¬(SecondCountableTopology (sp60)) :=
  propLogic57 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact166 : ¬(BaireSpace (sp60)) :=
  propLogic57 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact167 : T0Space (sp60) :=
  propLogic62 _ _ _ Shared03.fact503 Shared03.fact1071 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact168 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic76 _ _ fact96 («conditional_rule.open-extension-t-d» (X := (sp47)))
private theorem fact169 : ¬(T1Space (sp25)) :=
  have h365 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h365
  have _h364 : Nonempty (sp47) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp47)))
private theorem fact170 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have h369 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h369
  have _h368 : Nonempty (sp47) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp47)))
private theorem fact171 : ¬(T2Space (sp25)) :=
  have h373 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h373
  have _h372 : Nonempty (sp47) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp47)))
private theorem fact172 : TopologyByExample.DSpace (sp25) :=
  propLogic71 _ _ fact100 («conditional_rule.open-extension-d-space» (X := (sp47)))
private theorem fact173 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic71 _ _ fact101 («conditional_rule.open-extension-well-filtered» (X := (sp47)))
private theorem fact174 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic76 _ _ fact102 («conditional_rule.open-extension-sober» (X := (sp47)))
private theorem fact175 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic76 _ _ fact103 («conditional_rule.open-extension-alexandrov» (X := (sp47)))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic76 _ _ fact104 («conditional_rule.open-extension-scott» (X := (sp47)))
private theorem fact177 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic76 _ _ fact105 («conditional_rule.open-extension-b-space» (X := (sp47)))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic76 _ _ fact106 («conditional_rule.open-extension-c-space» (X := (sp47)))
private theorem fact179 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic76 _ _ fact107 («conditional_rule.open-extension-core-compact» (X := (sp47)))
private theorem fact180 : CompactSpace (sp25) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp47)))
private theorem fact181 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic76 _ _ fact109 («conditional_rule.open-extension-locally-compact» (X := (sp47)))
private theorem fact182 : ¬(PrespectralSpace (sp25)) :=
  propLogic76 _ _ fact110 («conditional_rule.open-extension-compact-open-basis» (X := (sp47)))
private theorem fact183 : TopologyByExample.CoherentSpace (sp25) :=
  propLogic71 _ _ fact111 («conditional_rule.open-extension-coherent» (X := (sp47)))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic76 _ _ fact112 («conditional_rule.open-extension-noetherian» (X := (sp47)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp25)) :=
  have h403 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h403
  have _h402 : Nonempty (sp47) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp47)))
private theorem fact186 : ¬(Finite (sp25)) :=
  propLogic76 _ _ fact114 («conditional_rule.open-extension-finite» (X := (sp47)))
private theorem fact187 : ¬(Countable (sp25)) :=
  propLogic76 _ _ fact115 («conditional_rule.open-extension-countable» (X := (sp47)))
private theorem fact188 : ¬(FirstCountableTopology (sp25)) :=
  propLogic76 _ _ fact116 («conditional_rule.open-extension-first-countable» (X := (sp47)))
private theorem fact189 : ¬(SecondCountableTopology (sp25)) :=
  propLogic76 _ _ fact117 («conditional_rule.open-extension-second-countable» (X := (sp47)))
private theorem fact190 : ¬(BaireSpace (sp25)) :=
  propLogic76 _ _ fact118 («conditional_rule.open-extension-baire» (X := (sp47)))
private theorem fact191 : T0Space (sp25) :=
  propLogic71 _ _ fact119 («conditional_rule.open-extension-t0» (X := (sp47)))
private theorem fact192 : TopologyByExample.TDSpace (sp36) :=
  propLogic71 _ _ fact144 («conditional_rule.open-extension-t-d» (X := (sp60)))
private theorem fact193 : ¬(T1Space (sp36)) :=
  have h422 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h422
  have h423 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h423
  have h421 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h421
  have _h420 : Nonempty (sp60) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have h428 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h428
  have h429 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h429
  have h427 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h427
  have _h426 : Nonempty (sp60) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact195 : ¬(T2Space (sp36)) :=
  have h434 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h434
  have h435 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h435
  have h433 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h433
  have _h432 : Nonempty (sp60) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact196 : TopologyByExample.DSpace (sp36) :=
  propLogic71 _ _ fact148 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact197 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic71 _ _ fact149 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic76 _ _ fact150 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact199 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic76 _ _ fact151 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic76 _ _ fact152 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact201 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic76 _ _ fact153 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact202 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic76 _ _ fact154 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact203 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic76 _ _ fact155 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact204 : CompactSpace (sp36) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact205 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic76 _ _ fact157 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact206 : ¬(PrespectralSpace (sp36)) :=
  propLogic76 _ _ fact158 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact207 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic71 _ _ fact159 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact208 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic76 _ _ fact160 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact209 : ¬(ZeroDimensionalSpace (sp36)) :=
  have h466 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h466
  have h467 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  let : Nonempty ℝ := h467
  have h465 : Nonempty (ℝ × ℝ) := inferInstance
  let : Nonempty (ℝ × ℝ) := h465
  have _h464 : Nonempty (sp60) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact210 : ¬(Finite (sp36)) :=
  propLogic76 _ _ fact162 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact211 : ¬(Countable (sp36)) :=
  propLogic76 _ _ fact163 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact212 : ¬(FirstCountableTopology (sp36)) :=
  propLogic76 _ _ fact164 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact213 : ¬(SecondCountableTopology (sp36)) :=
  propLogic76 _ _ fact165 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact214 : ¬(BaireSpace (sp36)) :=
  propLogic76 _ _ fact166 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact215 : T0Space (sp36) :=
  propLogic71 _ _ fact167 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic65 _ _ _ Shared02.fact993 («conditional_rule.sum-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(T1Space (sp14)) :=
  propLogic65 _ _ _ Shared01.fact742 («conditional_rule.sum-t1» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic65 _ _ _ Shared01.fact730 («conditional_rule.sum-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(T2Space (sp14)) :=
  propLogic66 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : TopologyByExample.DSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact1052 Shared02.fact1027 («conditional_rule.sum-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact221 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact1047 Shared01.fact745 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact223 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(CompactSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(PrespectralSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic65 _ _ _ Shared02.fact981 («conditional_rule.sum-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic66 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : Countable (sp14) :=
  propLogic64 _ _ _ Shared03.fact1050 Shared02.fact983 («conditional_rule.sum-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(FirstCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(SecondCountableTopology (sp14)) :=
  propLogic66 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(BaireSpace (sp14)) :=
  propLogic66 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : T0Space (sp14) :=
  propLogic64 _ _ _ Shared03.fact1071 Shared02.fact995 («conditional_rule.sum-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : TopologyByExample.TDSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact823 Shared03.fact1063 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact241 : ¬(T1Space (sp46)) :=
  propLogic44 _ _ _ Shared03.fact832 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact242 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic44 _ _ _ Shared03.fact810 («conditional_rule.sum-kc-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact243 : ¬(T2Space (sp46)) :=
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact244 : TopologyByExample.DSpace (sp46) :=
  propLogic63 _ _ _ Shared03.fact802 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact245 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic63 _ _ _ Shared00.fact323 Shared03.fact1047 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact246 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact247 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact248 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact249 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact250 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact251 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact252 : ¬(CompactSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact253 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact254 : ¬(PrespectralSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact255 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  propLogic44 _ _ _ Shared03.fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact257 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact258 : ¬(Finite (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact259 : Countable (sp46) :=
  propLogic63 _ _ _ Shared03.fact828 Shared03.fact1050 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact260 : ¬(FirstCountableTopology (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact261 : ¬(SecondCountableTopology (sp46)) :=
  propLogic41 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact262 : ¬(BaireSpace (sp46)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact263 : T0Space (sp46) :=
  propLogic63 _ _ _ Shared03.fact822 Shared03.fact1071 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact264 : TopologyByExample.TDSpace (sp41) :=
  propLogic63 _ _ _ Shared03.fact927 Shared03.fact1063 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact265 : T1Space (sp41) :=
  propLogic63 _ _ _ Shared03.fact926 Shared03.fact1028 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact266 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic44 _ _ _ Shared01.fact850 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact267 : ¬(T2Space (sp41)) :=
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact268 : TopologyByExample.DSpace (sp41) :=
  propLogic63 _ _ _ Shared02.fact825 Shared03.fact1052 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact269 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic63 _ _ _ Shared00.fact1003 Shared03.fact1047 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact270 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1068 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact271 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1031 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact272 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1064 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact273 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1035 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact274 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1034 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact275 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1048 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact276 : ¬(CompactSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1043 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact277 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1033 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact278 : ¬(PrespectralSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1045 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact279 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic44 _ _ _ Shared03.fact916 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact280 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1061 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact281 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact282 : ¬(Finite (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1054 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact283 : Countable (sp41) :=
  propLogic63 _ _ _ Shared03.fact922 Shared03.fact1050 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact284 : ¬(FirstCountableTopology (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1058 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact285 : ¬(SecondCountableTopology (sp41)) :=
  propLogic41 _ _ _ Shared03.fact1066 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact286 : ¬(BaireSpace (sp41)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact287 : T0Space (sp41) :=
  propLogic63 _ _ _ Shared03.fact935 Shared03.fact1071 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact288 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic76 _ _ fact216 («conditional_rule.open-extension-t-d» (X := (sp14)))
private theorem fact289 : ¬(T1Space (sp5)) :=
  have h630 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h630
  have h631 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h631
  have h629 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h629
  have _h628 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp14)))
private theorem fact290 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h636 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h636
  have h637 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h637
  have h635 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h635
  have _h634 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp14)))
private theorem fact291 : ¬(T2Space (sp5)) :=
  have h642 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h642
  have h643 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h643
  have h641 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h641
  have _h640 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp14)))
private theorem fact292 : TopologyByExample.DSpace (sp5) :=
  propLogic71 _ _ fact220 («conditional_rule.open-extension-d-space» (X := (sp14)))
private theorem fact293 : TopologyByExample.WellFilteredSpace (sp5) :=
  propLogic71 _ _ fact221 («conditional_rule.open-extension-well-filtered» (X := (sp14)))
private theorem fact294 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic76 _ _ fact222 («conditional_rule.open-extension-sober» (X := (sp14)))
private theorem fact295 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic76 _ _ fact223 («conditional_rule.open-extension-alexandrov» (X := (sp14)))
private theorem fact296 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic76 _ _ fact224 («conditional_rule.open-extension-scott» (X := (sp14)))
private theorem fact297 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic76 _ _ fact225 («conditional_rule.open-extension-b-space» (X := (sp14)))
private theorem fact298 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic76 _ _ fact226 («conditional_rule.open-extension-c-space» (X := (sp14)))
private theorem fact299 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic76 _ _ fact227 («conditional_rule.open-extension-core-compact» (X := (sp14)))
private theorem fact300 : CompactSpace (sp5) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp14)))
private theorem fact301 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic76 _ _ fact229 («conditional_rule.open-extension-locally-compact» (X := (sp14)))
private theorem fact302 : ¬(PrespectralSpace (sp5)) :=
  propLogic76 _ _ fact230 («conditional_rule.open-extension-compact-open-basis» (X := (sp14)))
private theorem fact303 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic76 _ _ fact231 («conditional_rule.open-extension-coherent» (X := (sp14)))
private theorem fact304 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic76 _ _ fact232 («conditional_rule.open-extension-noetherian» (X := (sp14)))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h674 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h674
  have h675 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h675
  have h673 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h673
  have _h672 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact306 : ¬(Finite (sp5)) :=
  propLogic76 _ _ fact234 («conditional_rule.open-extension-finite» (X := (sp14)))
private theorem fact307 : Countable (sp5) :=
  propLogic71 _ _ fact235 («conditional_rule.open-extension-countable» (X := (sp14)))
private theorem fact308 : ¬(FirstCountableTopology (sp5)) :=
  propLogic76 _ _ fact236 («conditional_rule.open-extension-first-countable» (X := (sp14)))
private theorem fact309 : ¬(SecondCountableTopology (sp5)) :=
  propLogic76 _ _ fact237 («conditional_rule.open-extension-second-countable» (X := (sp14)))
private theorem fact310 : ¬(BaireSpace (sp5)) :=
  propLogic76 _ _ fact238 («conditional_rule.open-extension-baire» (X := (sp14)))
private theorem fact311 : T0Space (sp5) :=
  propLogic71 _ _ fact239 («conditional_rule.open-extension-t0» (X := (sp14)))
private theorem fact312 : TopologyByExample.TDSpace (sp24) :=
  propLogic71 _ _ fact240 («conditional_rule.open-extension-t-d» (X := (sp46)))
private theorem fact313 : ¬(T1Space (sp24)) :=
  have h693 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h693
  have _h692 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp46)))
private theorem fact314 : ¬(TopologyByExample.KCSpace (sp24)) :=
  have h697 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h697
  have _h696 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp46)))
private theorem fact315 : ¬(T2Space (sp24)) :=
  have h701 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h701
  have _h700 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp46)))
private theorem fact316 : TopologyByExample.DSpace (sp24) :=
  propLogic71 _ _ fact244 («conditional_rule.open-extension-d-space» (X := (sp46)))
private theorem fact317 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic71 _ _ fact245 («conditional_rule.open-extension-well-filtered» (X := (sp46)))
private theorem fact318 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic76 _ _ fact246 («conditional_rule.open-extension-sober» (X := (sp46)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic76 _ _ fact247 («conditional_rule.open-extension-alexandrov» (X := (sp46)))
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic76 _ _ fact248 («conditional_rule.open-extension-scott» (X := (sp46)))
private theorem fact321 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic76 _ _ fact249 («conditional_rule.open-extension-b-space» (X := (sp46)))
private theorem fact322 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic76 _ _ fact250 («conditional_rule.open-extension-c-space» (X := (sp46)))
private theorem fact323 : ¬(TopologyByExample.CoreCompactSpace (sp24)) :=
  propLogic76 _ _ fact251 («conditional_rule.open-extension-core-compact» (X := (sp46)))
private theorem fact324 : CompactSpace (sp24) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp46)))
private theorem fact325 : ¬(LocallyCompactSpace (sp24)) :=
  propLogic76 _ _ fact253 («conditional_rule.open-extension-locally-compact» (X := (sp46)))
private theorem fact326 : ¬(PrespectralSpace (sp24)) :=
  propLogic76 _ _ fact254 («conditional_rule.open-extension-compact-open-basis» (X := (sp46)))
private theorem fact327 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic76 _ _ fact255 («conditional_rule.open-extension-coherent» (X := (sp46)))
private theorem fact328 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic76 _ _ fact256 («conditional_rule.open-extension-noetherian» (X := (sp46)))
private theorem fact329 : ¬(ZeroDimensionalSpace (sp24)) :=
  have h731 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h731
  have _h730 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact330 : ¬(Finite (sp24)) :=
  propLogic76 _ _ fact258 («conditional_rule.open-extension-finite» (X := (sp46)))
private theorem fact331 : Countable (sp24) :=
  propLogic71 _ _ fact259 («conditional_rule.open-extension-countable» (X := (sp46)))
private theorem fact332 : ¬(FirstCountableTopology (sp24)) :=
  propLogic76 _ _ fact260 («conditional_rule.open-extension-first-countable» (X := (sp46)))
private theorem fact333 : ¬(SecondCountableTopology (sp24)) :=
  propLogic76 _ _ fact261 («conditional_rule.open-extension-second-countable» (X := (sp46)))
private theorem fact334 : ¬(BaireSpace (sp24)) :=
  propLogic76 _ _ fact262 («conditional_rule.open-extension-baire» (X := (sp46)))
private theorem fact335 : T0Space (sp24) :=
  propLogic71 _ _ fact263 («conditional_rule.open-extension-t0» (X := (sp46)))
private theorem fact336 : ¬(T1Space (sp40)) :=
  propLogic44 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact337 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic44 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact338 : ¬(T2Space (sp40)) :=
  propLogic41 _ _ _ Shared00.fact119 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact339 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic41 _ _ _ Shared00.fact121 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact340 : ¬(BaireSpace (sp40)) :=
  propLogic41 _ _ _ Shared01.fact292 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
private theorem fact341 : TopologyByExample.TDSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact966 Shared01.fact344 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact342 : ¬(T1Space (sp38)) :=
  propLogic57 _ _ _ Shared01.fact321 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact343 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact323 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact344 : ¬(T2Space (sp38)) :=
  propLogic57 _ _ _ Shared01.fact347 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact345 : TopologyByExample.DSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact958 Shared01.fact312 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact346 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact975 Shared01.fact348 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact347 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact343 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact348 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic57 _ _ _ Shared01.fact278 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact349 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact339 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact350 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact282 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact351 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact294 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact352 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact309 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact353 : ¬(CompactSpace (sp38)) :=
  propLogic55 _ _ _ Shared03.fact963 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact354 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact324 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact355 : ¬(PrespectralSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact301 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact356 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact949 Shared01.fact298 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact357 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact331 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact358 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact349 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact359 : ¬(Finite (sp38)) :=
  propLogic57 _ _ _ Shared01.fact314 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact360 : Countable (sp38) :=
  propLogic62 _ _ _ Shared03.fact726 Shared01.fact310 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact361 : ¬(FirstCountableTopology (sp38)) :=
  propLogic57 _ _ _ Shared01.fact318 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact362 : ¬(SecondCountableTopology (sp38)) :=
  propLogic57 _ _ _ Shared01.fact341 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact363 : ¬(BaireSpace (sp38)) :=
  propLogic57 _ _ _ Shared01.fact293 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact364 : T0Space (sp38) :=
  propLogic62 _ _ _ Shared03.fact760 Shared01.fact346 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact365 : ¬(T1Space (sp19)) :=
  have h805 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h805
  have _h804 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h809 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h809
  have _h808 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact367 : ¬(T2Space (sp19)) :=
  have h813 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h813
  have _h812 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact368 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h817 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h817
  have _h816 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact369 : ¬(BaireSpace (sp19)) :=
  propLogic76 _ _ fact340 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact370 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic57 _ _ _ Shared03.fact446 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact371 : ¬(T1Space (sp33)) :=
  propLogic57 _ _ _ Shared02.fact752 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact372 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic57 _ _ _ Shared02.fact739 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact373 : ¬(T2Space (sp33)) :=
  propLogic57 _ _ _ Shared02.fact753 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact374 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic57 _ _ _ Shared03.fact415 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact375 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic57 _ _ _ Shared03.fact454 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact376 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic57 _ _ _ Shared03.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact377 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
private theorem fact378 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact377 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact379 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
private theorem fact380 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact381 : ¬(TopologyByExample.PSpace TopologyByExample.HalfDisc) :=
  propLogic39 _ _ _ fact378 fact380 (fun _ _ ↦ «conditional_rule.p-space-connected-strongly-connected» (X := (TopologyByExample.HalfDisc)))
private theorem fact382 : ¬(AlexandrovDiscrete TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.alexandrov-implies-p-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact383 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic55 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact384 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
private theorem fact385 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
private theorem fact386 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact385 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
private theorem fact387 : T2Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact388 : T1Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact389 : TopologyByExample.TDSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact390 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc) :=
  propLogic10 _ _ _ fact389 fact382 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact391 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic55 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact392 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
private theorem fact393 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
private theorem fact394 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact393 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
private theorem fact395 : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact396 : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact395 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact397 : ¬(PrespectralSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ _ fact392 fact396 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact398 : ¬(TopologyByExample.BSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact397 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact399 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic55 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact400 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic15 _ _ _ fact387 fact394 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact401 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact402 : ¬(TopologyByExample.CSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact403 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic55 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact404 : TopologyByExample.SoberSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact405 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc) :=
  propLogic9 _ _ _ fact404 fact401 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact406 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic55 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
private theorem fact408 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact407 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact409 : ¬(CompactSpace (sp33)) :=
  propLogic55 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact410 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic55 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact411 : ¬(PrespectralSpace (sp33)) :=
  propLogic55 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact412 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic57 _ _ _ Shared03.fact396 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact413 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact414 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic55 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact415 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic55 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact416 : ¬(Finite TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact408 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact417 : ¬(Finite (sp33)) :=
  propLogic55 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact418 : Cardinal.mk TopologyByExample.HalfDisc = Cardinal.continuum := TopologyByExample.CoordinateCardinalities.halfDisc
private theorem fact419 : ¬(Cardinal.mk TopologyByExample.HalfDisc < Cardinal.continuum) :=
  propLogic74 _ _ fact418 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact420 : ¬(Countable TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.HalfDisc)))
private theorem fact421 : ¬(Countable (sp33)) :=
  propLogic55 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact422 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
private theorem fact423 : FirstCountableTopology (sp33) :=
  propLogic62 _ _ _ fact422 Shared02.fact738 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact424 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
private theorem fact425 : ¬(∀ s : Set TopologyByExample.HalfDisc, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic74 _ _ fact424 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.HalfDisc)) (h1 := h1))
private theorem fact426 : ¬(LindelofSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact425 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.HalfDisc)))
private theorem fact427 : ¬(SecondCountableTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact426 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.HalfDisc)))
private theorem fact428 : ¬(SecondCountableTopology (sp33)) :=
  propLogic55 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact429 : ¬(BaireSpace (sp33)) :=
  propLogic57 _ _ _ Shared02.fact721 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact430 : T0Space TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact431 : T0Space (sp33) :=
  propLogic62 _ _ _ fact430 Shared03.fact451 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact432 : TopologyByExample.TDSpace (sp45) :=
  propLogic62 _ _ _ fact389 Shared02.fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact433 : ¬(T1Space (sp45)) :=
  propLogic57 _ _ _ Shared02.fact794 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact783 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact435 : ¬(T2Space (sp45)) :=
  propLogic57 _ _ _ Shared02.fact796 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact436 : ¬(TopologyByExample.DSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact776 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact797 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact789 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic55 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic55 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic55 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic55 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic55 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(CompactSpace (sp45)) :=
  propLogic55 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic55 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : ¬(PrespectralSpace (sp45)) :=
  propLogic55 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact762 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic55 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp45)) :=
  propLogic55 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(Finite (sp45)) :=
  propLogic55 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(Countable (sp45)) :=
  propLogic55 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : FirstCountableTopology (sp45) :=
  propLogic62 _ _ _ fact422 Shared02.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(SecondCountableTopology (sp45)) :=
  propLogic55 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(BaireSpace (sp45)) :=
  propLogic57 _ _ _ Shared02.fact759 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact455 : T0Space (sp45) :=
  propLogic62 _ _ _ fact430 Shared02.fact792 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact456 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact457 : ¬(T1Space (sp15)) :=
  propLogic57 _ _ _ Shared01.fact607 («conditional_rule.sum-t1» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact458 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact599 («conditional_rule.sum-kc-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact459 : ¬(T2Space (sp15)) :=
  propLogic57 _ _ _ Shared01.fact608 («conditional_rule.sum-t2» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact460 : TopologyByExample.DSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact388 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact461 : TopologyByExample.DSpace (sp59) :=
  propLogic25 _ _ _ fact460 Shared03.fact671 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact462 : TopologyByExample.DSpace (sp15) :=
  propLogic62 _ _ _ fact461 Shared01.fact596 («conditional_rule.sum-d-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact463 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact464 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact465 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic57 _ _ _ Shared01.fact586 («conditional_rule.sum-alexandrov» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact466 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact601 («conditional_rule.sum-scott» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact467 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact587 («conditional_rule.sum-b-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact468 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact589 («conditional_rule.sum-c-space» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact469 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h1007 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1008 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact405 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact470 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic55 _ _ _ fact469 («conditional_rule.sum-core-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact471 : ¬(CompactSpace (sp59)) :=
  have _h1013 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1014 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact408 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact472 : ¬(CompactSpace (sp15)) :=
  propLogic55 _ _ _ fact471 («conditional_rule.sum-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(LocallyCompactSpace (sp59)) :=
  have _h1019 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1020 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic97 _ _ _ fact401 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact474 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic55 _ _ _ fact473 («conditional_rule.sum-locally-compact» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(PrespectralSpace (sp59)) :=
  have _h1025 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1026 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ fact397 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact476 : ¬(PrespectralSpace (sp15)) :=
  propLogic55 _ _ _ fact475 («conditional_rule.sum-compact-open-basis» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp59)) :=
  have _h1031 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1032 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ Shared03.fact395 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact478 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic55 _ _ _ fact477 («conditional_rule.sum-coherent» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h1037 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact681 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact480 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic55 _ _ _ fact479 («conditional_rule.sum-noetherian» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact610 («conditional_rule.sum-zero-dimensional» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(Finite (sp15)) :=
  propLogic57 _ _ _ Shared01.fact597 («conditional_rule.sum-finite» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : ¬(Countable (sp59)) :=
  have _h1047 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h1048 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact669 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact484 : ¬(Countable (sp15)) :=
  propLogic55 _ _ _ fact483 («conditional_rule.sum-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : FirstCountableTopology (sp59) :=
  propLogic25 _ _ _ fact422 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : FirstCountableTopology (sp15) :=
  propLogic62 _ _ _ fact485 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(SecondCountableTopology (sp59)) :=
  have _h1057 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic30 _ _ fact427 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact488 : ¬(SecondCountableTopology (sp15)) :=
  propLogic55 _ _ _ fact487 («conditional_rule.sum-second-countable» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(BaireSpace (sp15)) :=
  propLogic57 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : T0Space (sp59) :=
  propLogic25 _ _ _ fact430 Shared03.fact450 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact491 : T0Space (sp15) :=
  propLogic62 _ _ _ fact490 Shared01.fact605 («conditional_rule.sum-t0» (X := (sp59)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : TopologyByExample.TDSpace (sp37) :=
  propLogic64 _ _ _ fact389 Shared02.fact519 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact493 : ¬(T1Space (sp37)) :=
  propLogic65 _ _ _ Shared02.fact522 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact494 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic65 _ _ _ Shared02.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact495 : ¬(T2Space (sp37)) :=
  propLogic65 _ _ _ Shared02.fact524 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact496 : TopologyByExample.DSpace (sp37) :=
  propLogic64 _ _ _ fact460 Shared02.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact497 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic65 _ _ _ Shared02.fact525 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact498 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic65 _ _ _ Shared02.fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact499 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic66 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic66 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact501 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic66 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact502 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic66 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact503 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic66 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact504 : ¬(CompactSpace (sp37)) :=
  propLogic66 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact505 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic66 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact506 : ¬(PrespectralSpace (sp37)) :=
  propLogic66 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact507 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic65 _ _ _ Shared02.fact493 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact508 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic66 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact509 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic66 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact510 : ¬(Finite (sp37)) :=
  propLogic66 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact511 : ¬(Countable (sp37)) :=
  propLogic66 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact512 : FirstCountableTopology (sp37) :=
  propLogic64 _ _ _ fact422 Shared02.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact513 : ¬(SecondCountableTopology (sp37)) :=
  propLogic66 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact514 : ¬(BaireSpace (sp37)) :=
  propLogic65 _ _ _ Shared02.fact491 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact515 : T0Space (sp37) :=
  propLogic64 _ _ _ fact430 Shared02.fact520 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact516 : TopologyByExample.TDSpace (sp48) :=
  propLogic64 _ _ _ fact389 Shared03.fact688 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : T1Space (sp48) :=
  propLogic64 _ _ _ fact388 Shared03.fact690 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic65 _ _ _ Shared03.fact679 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(T2Space (sp48)) :=
  propLogic65 _ _ _ Shared03.fact692 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : TopologyByExample.DSpace (sp48) :=
  propLogic64 _ _ _ fact460 Shared03.fact672 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic65 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic65 _ _ _ Shared03.fact686 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic66 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic66 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic66 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic66 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic66 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(CompactSpace (sp48)) :=
  propLogic66 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic66 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : ¬(PrespectralSpace (sp48)) :=
  propLogic66 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic66 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic66 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : ¬(Finite (sp48)) :=
  propLogic66 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact535 : ¬(Countable (sp48)) :=
  propLogic66 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact536 : FirstCountableTopology (sp48) :=
  propLogic64 _ _ _ fact422 Shared03.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact537 : ¬(SecondCountableTopology (sp48)) :=
  propLogic66 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact538 : ¬(BaireSpace (sp48)) :=
  propLogic65 _ _ _ Shared03.fact658 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact539 : T0Space (sp48) :=
  propLogic64 _ _ _ fact430 Shared03.fact689 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact540 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic76 _ _ fact370 («conditional_rule.open-extension-t-d» (X := (sp33)))
private theorem fact541 : ¬(T1Space (sp13)) :=
  have h1166 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1166
  have _h1165 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h1170 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1170
  have _h1169 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact543 : ¬(T2Space (sp13)) :=
  have h1174 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1174
  have _h1173 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic76 _ _ fact374 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic76 _ _ fact375 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic76 _ _ fact376 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic76 _ _ fact383 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic76 _ _ fact391 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic76 _ _ fact399 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic76 _ _ fact403 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic76 _ _ fact406 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact552 : CompactSpace (sp13) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact553 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic76 _ _ fact410 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact554 : ¬(PrespectralSpace (sp13)) :=
  propLogic76 _ _ fact411 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic76 _ _ fact412 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic76 _ _ fact414 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h1204 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1204
  have _h1203 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact558 : ¬(Finite (sp13)) :=
  propLogic76 _ _ fact417 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact559 : ¬(Countable (sp13)) :=
  propLogic76 _ _ fact421 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact560 : FirstCountableTopology (sp13) :=
  propLogic71 _ _ fact423 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact561 : ¬(SecondCountableTopology (sp13)) :=
  propLogic76 _ _ fact428 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact562 : ¬(BaireSpace (sp13)) :=
  propLogic76 _ _ fact429 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact563 : T0Space (sp13) :=
  propLogic71 _ _ fact431 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact564 : TopologyByExample.TDSpace (sp23) :=
  propLogic71 _ _ fact432 («conditional_rule.open-extension-t-d» (X := (sp45)))
private theorem fact565 : ¬(T1Space (sp23)) :=
  have h1222 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1222
  have _h1221 : Nonempty (sp45) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp45)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp23)) :=
  have h1226 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1226
  have _h1225 : Nonempty (sp45) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp45)))
private theorem fact567 : ¬(T2Space (sp23)) :=
  have h1230 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1230
  have _h1229 : Nonempty (sp45) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp45)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic76 _ _ fact436 («conditional_rule.open-extension-d-space» (X := (sp45)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic76 _ _ fact437 («conditional_rule.open-extension-well-filtered» (X := (sp45)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic76 _ _ fact438 («conditional_rule.open-extension-sober» (X := (sp45)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic76 _ _ fact439 («conditional_rule.open-extension-alexandrov» (X := (sp45)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic76 _ _ fact440 («conditional_rule.open-extension-scott» (X := (sp45)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic76 _ _ fact441 («conditional_rule.open-extension-b-space» (X := (sp45)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic76 _ _ fact442 («conditional_rule.open-extension-c-space» (X := (sp45)))
private theorem fact575 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic76 _ _ fact443 («conditional_rule.open-extension-core-compact» (X := (sp45)))
private theorem fact576 : CompactSpace (sp23) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp45)))
private theorem fact577 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic76 _ _ fact445 («conditional_rule.open-extension-locally-compact» (X := (sp45)))
private theorem fact578 : ¬(PrespectralSpace (sp23)) :=
  propLogic76 _ _ fact446 («conditional_rule.open-extension-compact-open-basis» (X := (sp45)))
private theorem fact579 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic76 _ _ fact447 («conditional_rule.open-extension-coherent» (X := (sp45)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic76 _ _ fact448 («conditional_rule.open-extension-noetherian» (X := (sp45)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp23)) :=
  have h1260 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1260
  have _h1259 : Nonempty (sp45) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp45)))
private theorem fact582 : ¬(Finite (sp23)) :=
  propLogic76 _ _ fact450 («conditional_rule.open-extension-finite» (X := (sp45)))
private theorem fact583 : ¬(Countable (sp23)) :=
  propLogic76 _ _ fact451 («conditional_rule.open-extension-countable» (X := (sp45)))
private theorem fact584 : FirstCountableTopology (sp23) :=
  propLogic71 _ _ fact452 («conditional_rule.open-extension-first-countable» (X := (sp45)))
private theorem fact585 : ¬(SecondCountableTopology (sp23)) :=
  propLogic76 _ _ fact453 («conditional_rule.open-extension-second-countable» (X := (sp45)))
private theorem fact586 : ¬(BaireSpace (sp23)) :=
  propLogic76 _ _ fact454 («conditional_rule.open-extension-baire» (X := (sp45)))
private theorem fact587 : T0Space (sp23) :=
  propLogic71 _ _ fact455 («conditional_rule.open-extension-t0» (X := (sp45)))
private theorem fact588 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic76 _ _ fact456 («conditional_rule.open-extension-t-d» (X := (sp15)))
private theorem fact589 : ¬(T1Space (sp6)) :=
  have h1279 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1279
  have h1280 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1280
  have h1278 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h1278
  have _h1277 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp15)))
private theorem fact590 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have h1285 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1285
  have h1286 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1286
  have h1284 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h1284
  have _h1283 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp15)))
private theorem fact591 : ¬(T2Space (sp6)) :=
  have h1291 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1291
  have h1292 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1292
  have h1290 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h1290
  have _h1289 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp15)))
private theorem fact592 : TopologyByExample.DSpace (sp6) :=
  propLogic71 _ _ fact462 («conditional_rule.open-extension-d-space» (X := (sp15)))
private theorem fact593 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic76 _ _ fact463 («conditional_rule.open-extension-well-filtered» (X := (sp15)))
private theorem fact594 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic76 _ _ fact464 («conditional_rule.open-extension-sober» (X := (sp15)))
private theorem fact595 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic76 _ _ fact465 («conditional_rule.open-extension-alexandrov» (X := (sp15)))
private theorem fact596 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic76 _ _ fact466 («conditional_rule.open-extension-scott» (X := (sp15)))
private theorem fact597 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic76 _ _ fact467 («conditional_rule.open-extension-b-space» (X := (sp15)))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic76 _ _ fact468 («conditional_rule.open-extension-c-space» (X := (sp15)))
private theorem fact599 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic76 _ _ fact470 («conditional_rule.open-extension-core-compact» (X := (sp15)))
private theorem fact600 : CompactSpace (sp6) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp15)))
private theorem fact601 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic76 _ _ fact474 («conditional_rule.open-extension-locally-compact» (X := (sp15)))
private theorem fact602 : ¬(PrespectralSpace (sp6)) :=
  propLogic76 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp15)))
private theorem fact603 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic76 _ _ fact478 («conditional_rule.open-extension-coherent» (X := (sp15)))
private theorem fact604 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic76 _ _ fact480 («conditional_rule.open-extension-noetherian» (X := (sp15)))
private theorem fact605 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h1323 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1323
  have h1324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1324
  have h1322 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h1322
  have _h1321 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact606 : ¬(Finite (sp6)) :=
  propLogic76 _ _ fact482 («conditional_rule.open-extension-finite» (X := (sp15)))
private theorem fact607 : ¬(Countable (sp6)) :=
  propLogic76 _ _ fact484 («conditional_rule.open-extension-countable» (X := (sp15)))
private theorem fact608 : FirstCountableTopology (sp6) :=
  propLogic71 _ _ fact486 («conditional_rule.open-extension-first-countable» (X := (sp15)))
private theorem fact609 : ¬(SecondCountableTopology (sp6)) :=
  propLogic76 _ _ fact488 («conditional_rule.open-extension-second-countable» (X := (sp15)))
private theorem fact610 : ¬(BaireSpace (sp6)) :=
  propLogic76 _ _ fact489 («conditional_rule.open-extension-baire» (X := (sp15)))
private theorem fact611 : T0Space (sp6) :=
  propLogic71 _ _ fact491 («conditional_rule.open-extension-t0» (X := (sp15)))
private theorem fact612 : TopologyByExample.TDSpace (sp26) :=
  propLogic71 _ _ fact516 («conditional_rule.open-extension-t-d» (X := (sp48)))
private theorem fact613 : ¬(T1Space (sp26)) :=
  have h1342 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1342
  have _h1341 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp48)))
private theorem fact614 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h1346 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1346
  have _h1345 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp48)))
private theorem fact615 : ¬(T2Space (sp26)) :=
  have h1350 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1350
  have _h1349 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp48)))
private theorem fact616 : TopologyByExample.DSpace (sp26) :=
  propLogic71 _ _ fact520 («conditional_rule.open-extension-d-space» (X := (sp48)))
private theorem fact617 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic76 _ _ fact521 («conditional_rule.open-extension-well-filtered» (X := (sp48)))
private theorem fact618 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic76 _ _ fact522 («conditional_rule.open-extension-sober» (X := (sp48)))
private theorem fact619 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic76 _ _ fact523 («conditional_rule.open-extension-alexandrov» (X := (sp48)))
private theorem fact620 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic76 _ _ fact524 («conditional_rule.open-extension-scott» (X := (sp48)))
private theorem fact621 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic76 _ _ fact525 («conditional_rule.open-extension-b-space» (X := (sp48)))
private theorem fact622 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic76 _ _ fact526 («conditional_rule.open-extension-c-space» (X := (sp48)))
private theorem fact623 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic76 _ _ fact527 («conditional_rule.open-extension-core-compact» (X := (sp48)))
private theorem fact624 : CompactSpace (sp26) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp48)))
private theorem fact625 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic76 _ _ fact529 («conditional_rule.open-extension-locally-compact» (X := (sp48)))
private theorem fact626 : ¬(PrespectralSpace (sp26)) :=
  propLogic76 _ _ fact530 («conditional_rule.open-extension-compact-open-basis» (X := (sp48)))
private theorem fact627 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic76 _ _ fact531 («conditional_rule.open-extension-coherent» (X := (sp48)))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic76 _ _ fact532 («conditional_rule.open-extension-noetherian» (X := (sp48)))
private theorem fact629 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h1380 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1380
  have _h1379 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact630 : ¬(Finite (sp26)) :=
  propLogic76 _ _ fact534 («conditional_rule.open-extension-finite» (X := (sp48)))
private theorem fact631 : ¬(Countable (sp26)) :=
  propLogic76 _ _ fact535 («conditional_rule.open-extension-countable» (X := (sp48)))
private theorem fact632 : FirstCountableTopology (sp26) :=
  propLogic71 _ _ fact536 («conditional_rule.open-extension-first-countable» (X := (sp48)))
private theorem fact633 : ¬(SecondCountableTopology (sp26)) :=
  propLogic76 _ _ fact537 («conditional_rule.open-extension-second-countable» (X := (sp48)))
private theorem fact634 : ¬(BaireSpace (sp26)) :=
  propLogic76 _ _ fact538 («conditional_rule.open-extension-baire» (X := (sp48)))
private theorem fact635 : T0Space (sp26) :=
  propLogic71 _ _ fact539 («conditional_rule.open-extension-t0» (X := (sp48)))
private theorem fact636 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact445 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact637 : ¬(T1Space (sp62)) :=
  propLogic41 _ _ _ Shared02.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact638 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic41 _ _ _ Shared00.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact639 : ¬(T2Space (sp62)) :=
  propLogic41 _ _ _ Shared00.fact694 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact640 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact414 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact641 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact440 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact642 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic41 _ _ _ Shared03.fact441 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact643 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic44 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact644 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic44 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic44 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic44 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact647 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic44 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact648 : ¬(CompactSpace (sp62)) :=
  propLogic44 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact649 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic44 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact650 : ¬(PrespectralSpace (sp62)) :=
  propLogic44 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact651 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic3 _ _ fact392 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact652 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic63 _ _ _ fact651 Shared00.fact680 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact653 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic44 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact654 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic44 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact655 : ¬(Finite (sp62)) :=
  propLogic44 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact656 : ¬(Countable (sp62)) :=
  propLogic44 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact657 : FirstCountableTopology (sp62) :=
  propLogic63 _ _ _ fact422 Shared02.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact658 : ¬(SecondCountableTopology (sp62)) :=
  propLogic44 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact659 : ¬(BaireSpace (sp62)) :=
  propLogic41 _ _ _ Shared02.fact720 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact660 : T0Space (sp62) :=
  propLogic63 _ _ _ fact430 Shared03.fact439 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact661 : TopologyByExample.TDSpace (sp63) :=
  propLogic63 _ _ _ fact389 Shared03.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : ¬(T1Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact320 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact313 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact664 : ¬(T2Space (sp63)) :=
  propLogic41 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact665 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact666 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact667 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact668 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic44 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic44 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact670 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic44 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact671 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic44 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact672 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic44 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : ¬(CompactSpace (sp63)) :=
  propLogic44 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic44 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact675 : ¬(PrespectralSpace (sp63)) :=
  propLogic44 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact676 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic63 _ _ _ fact651 Shared03.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact677 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic44 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact678 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic44 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact679 : ¬(Finite (sp63)) :=
  propLogic44 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : ¬(Countable (sp63)) :=
  propLogic44 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : FirstCountableTopology (sp63) :=
  propLogic63 _ _ _ fact422 Shared03.fact312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact682 : ¬(SecondCountableTopology (sp63)) :=
  propLogic44 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact683 : ¬(BaireSpace (sp63)) :=
  propLogic41 _ _ _ Shared03.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact684 : T0Space (sp63) :=
  propLogic63 _ _ _ fact430 Shared03.fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact685 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic65 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : ¬(T1Space (sp50)) :=
  propLogic65 _ _ _ Shared01.fact607 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.KCSpace (sp50)) :=
  propLogic65 _ _ _ Shared01.fact599 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(T2Space (sp50)) :=
  propLogic65 _ _ _ Shared01.fact608 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : TopologyByExample.DSpace (sp50) :=
  propLogic64 _ _ _ fact460 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic65 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic65 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic66 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic66 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic66 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic66 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(TopologyByExample.CoreCompactSpace (sp50)) :=
  propLogic66 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(CompactSpace (sp50)) :=
  propLogic66 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : ¬(LocallyCompactSpace (sp50)) :=
  propLogic66 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : ¬(PrespectralSpace (sp50)) :=
  propLogic66 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic64 _ _ _ fact651 Shared01.fact591 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic66 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : ¬(ZeroDimensionalSpace (sp50)) :=
  propLogic66 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : ¬(Finite (sp50)) :=
  propLogic66 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact704 : ¬(Countable (sp50)) :=
  propLogic66 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact705 : FirstCountableTopology (sp50) :=
  propLogic64 _ _ _ fact422 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact706 : ¬(SecondCountableTopology (sp50)) :=
  propLogic66 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact707 : ¬(BaireSpace (sp50)) :=
  propLogic65 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact708 : T0Space (sp50) :=
  propLogic64 _ _ _ fact430 Shared01.fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact709 : TopologyByExample.TDSpace (sp53) :=
  propLogic63 _ _ _ fact389 Shared03.fact366 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact710 : ¬(T1Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact359 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact712 : ¬(T2Space (sp53)) :=
  propLogic41 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact713 : TopologyByExample.DSpace (sp53) :=
  propLogic63 _ _ _ fact460 Shared03.fact351 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact365 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact716 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic44 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact717 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic44 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic44 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact719 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic44 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact720 : ¬(TopologyByExample.CoreCompactSpace (sp53)) :=
  propLogic44 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact721 : ¬(CompactSpace (sp53)) :=
  propLogic44 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact722 : ¬(LocallyCompactSpace (sp53)) :=
  propLogic44 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact723 : ¬(PrespectralSpace (sp53)) :=
  propLogic44 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact724 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic63 _ _ _ fact651 Shared03.fact344 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic44 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp53)) :=
  propLogic44 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact727 : ¬(Finite (sp53)) :=
  propLogic44 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact728 : ¬(Countable (sp53)) :=
  propLogic44 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact729 : FirstCountableTopology (sp53) :=
  propLogic63 _ _ _ fact422 Shared03.fact358 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact730 : ¬(SecondCountableTopology (sp53)) :=
  propLogic44 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact731 : ¬(BaireSpace (sp53)) :=
  propLogic41 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact732 : T0Space (sp53) :=
  propLogic63 _ _ _ fact430 Shared03.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact733 : TopologyByExample.TDSpace (sp66) :=
  propLogic62 _ _ _ fact389 Shared03.fact361 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact734 : T1Space (sp66) :=
  propLogic62 _ _ _ fact388 Shared03.fact329 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact735 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic57 _ _ _ Shared02.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact736 : ¬(T2Space (sp66)) :=
  propLogic57 _ _ _ Shared02.fact523 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact737 : TopologyByExample.DSpace (sp66) :=
  propLogic62 _ _ _ fact460 Shared03.fact330 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact738 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact739 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact332 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact740 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic57 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact742 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact334 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact743 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact333 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact744 : ¬(TopologyByExample.CoreCompactSpace (sp66)) :=
  propLogic55 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact745 : ¬(CompactSpace (sp66)) :=
  propLogic55 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact746 : ¬(LocallyCompactSpace (sp66)) :=
  propLogic55 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact747 : ¬(PrespectralSpace (sp66)) :=
  propLogic55 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact748 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic62 _ _ _ fact651 Shared03.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact749 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic55 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact750 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic57 _ _ _ Shared02.fact527 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact751 : ¬(Finite (sp66)) :=
  propLogic57 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact752 : ¬(Countable (sp66)) :=
  propLogic55 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact753 : FirstCountableTopology (sp66) :=
  propLogic62 _ _ _ fact422 Shared03.fact357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact754 : ¬(SecondCountableTopology (sp66)) :=
  propLogic55 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact755 : ¬(BaireSpace (sp66)) :=
  propLogic57 _ _ _ Shared03.fact339 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact756 : T0Space (sp66) :=
  propLogic62 _ _ _ fact430 Shared03.fact367 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact757 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic76 _ _ fact636 («conditional_rule.open-extension-t-d» (X := (sp62)))
private theorem fact758 : ¬(T1Space (sp44)) :=
  have h1640 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1640
  have _h1639 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have h1644 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1644
  have _h1643 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact760 : ¬(T2Space (sp44)) :=
  have h1648 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1648
  have _h1647 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact761 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic76 _ _ fact640 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic76 _ _ fact641 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic76 _ _ fact642 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact764 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic76 _ _ fact643 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact765 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic76 _ _ fact644 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact766 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic76 _ _ fact645 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact767 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic76 _ _ fact646 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact768 : ¬(TopologyByExample.CoreCompactSpace (sp44)) :=
  propLogic76 _ _ fact647 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact769 : CompactSpace (sp44) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact770 : ¬(LocallyCompactSpace (sp44)) :=
  propLogic76 _ _ fact649 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact771 : ¬(PrespectralSpace (sp44)) :=
  propLogic76 _ _ fact650 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic71 _ _ fact652 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic76 _ _ fact653 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp44)) :=
  have h1678 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1678
  have _h1677 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact775 : ¬(Finite (sp44)) :=
  propLogic76 _ _ fact655 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact776 : ¬(Countable (sp44)) :=
  propLogic76 _ _ fact656 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact777 : FirstCountableTopology (sp44) :=
  propLogic71 _ _ fact657 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact778 : ¬(SecondCountableTopology (sp44)) :=
  propLogic76 _ _ fact658 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact779 : ¬(BaireSpace (sp44)) :=
  propLogic76 _ _ fact659 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact780 : T0Space (sp44) :=
  propLogic71 _ _ fact660 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact781 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic76 _ _ fact685 («conditional_rule.open-extension-t-d» (X := (sp50)))
private theorem fact782 : ¬(T1Space (sp30)) :=
  have h1696 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1696
  have _h1695 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp50)))
private theorem fact783 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h1700 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1700
  have _h1699 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp50)))
private theorem fact784 : ¬(T2Space (sp30)) :=
  have h1704 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1704
  have _h1703 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp50)))
private theorem fact785 : TopologyByExample.DSpace (sp30) :=
  propLogic71 _ _ fact689 («conditional_rule.open-extension-d-space» (X := (sp50)))
private theorem fact786 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic76 _ _ fact690 («conditional_rule.open-extension-well-filtered» (X := (sp50)))
private theorem fact787 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic76 _ _ fact691 («conditional_rule.open-extension-sober» (X := (sp50)))
private theorem fact788 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic76 _ _ fact692 («conditional_rule.open-extension-alexandrov» (X := (sp50)))
private theorem fact789 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic76 _ _ fact693 («conditional_rule.open-extension-scott» (X := (sp50)))
private theorem fact790 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic76 _ _ fact694 («conditional_rule.open-extension-b-space» (X := (sp50)))
private theorem fact791 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic76 _ _ fact695 («conditional_rule.open-extension-c-space» (X := (sp50)))
private theorem fact792 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic76 _ _ fact696 («conditional_rule.open-extension-core-compact» (X := (sp50)))
private theorem fact793 : CompactSpace (sp30) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp50)))
private theorem fact794 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic76 _ _ fact698 («conditional_rule.open-extension-locally-compact» (X := (sp50)))
private theorem fact795 : ¬(PrespectralSpace (sp30)) :=
  propLogic76 _ _ fact699 («conditional_rule.open-extension-compact-open-basis» (X := (sp50)))
private theorem fact796 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic71 _ _ fact700 («conditional_rule.open-extension-coherent» (X := (sp50)))
private theorem fact797 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic76 _ _ fact701 («conditional_rule.open-extension-noetherian» (X := (sp50)))
private theorem fact798 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h1734 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1734
  have _h1733 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact799 : ¬(Finite (sp30)) :=
  propLogic76 _ _ fact703 («conditional_rule.open-extension-finite» (X := (sp50)))
private theorem fact800 : ¬(Countable (sp30)) :=
  propLogic76 _ _ fact704 («conditional_rule.open-extension-countable» (X := (sp50)))
private theorem fact801 : FirstCountableTopology (sp30) :=
  propLogic71 _ _ fact705 («conditional_rule.open-extension-first-countable» (X := (sp50)))
private theorem fact802 : ¬(SecondCountableTopology (sp30)) :=
  propLogic76 _ _ fact706 («conditional_rule.open-extension-second-countable» (X := (sp50)))
private theorem fact803 : ¬(BaireSpace (sp30)) :=
  propLogic76 _ _ fact707 («conditional_rule.open-extension-baire» (X := (sp50)))
private theorem fact804 : T0Space (sp30) :=
  propLogic71 _ _ fact708 («conditional_rule.open-extension-t0» (X := (sp50)))
private theorem fact805 : TopologyByExample.TDSpace (sp54) :=
  propLogic71 _ _ fact733 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact806 : ¬(T1Space (sp54)) :=
  have h1752 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1752
  have _h1751 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact807 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have h1756 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1756
  have _h1755 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact808 : ¬(T2Space (sp54)) :=
  have h1760 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1760
  have _h1759 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact809 : TopologyByExample.DSpace (sp54) :=
  propLogic71 _ _ fact737 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact810 : ¬(TopologyByExample.WellFilteredSpace (sp54)) :=
  propLogic76 _ _ fact738 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact811 : ¬(TopologyByExample.SoberSpace (sp54)) :=
  propLogic76 _ _ fact739 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact812 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic76 _ _ fact740 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact813 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic76 _ _ fact741 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact814 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic76 _ _ fact742 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact815 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic76 _ _ fact743 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact816 : ¬(TopologyByExample.CoreCompactSpace (sp54)) :=
  propLogic76 _ _ fact744 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact817 : CompactSpace (sp54) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact818 : ¬(LocallyCompactSpace (sp54)) :=
  propLogic76 _ _ fact746 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact819 : ¬(PrespectralSpace (sp54)) :=
  propLogic76 _ _ fact747 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact820 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic71 _ _ fact748 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact821 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic76 _ _ fact749 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact822 : ¬(ZeroDimensionalSpace (sp54)) :=
  have h1790 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h1790
  have _h1789 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact823 : ¬(Finite (sp54)) :=
  propLogic76 _ _ fact751 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact824 : ¬(Countable (sp54)) :=
  propLogic76 _ _ fact752 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact825 : FirstCountableTopology (sp54) :=
  propLogic71 _ _ fact753 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact826 : ¬(SecondCountableTopology (sp54)) :=
  propLogic76 _ _ fact754 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact827 : ¬(BaireSpace (sp54)) :=
  propLogic76 _ _ fact755 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact828 : T0Space (sp54) :=
  propLogic71 _ _ fact756 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact829 : T2Space TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact830 : T1Space TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact831 : TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact832 : TopologyByExample.TDSpace (sp51) :=
  propLogic11 _ _ _ fact831 Shared03.fact541 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : ¬(T1Space (sp51)) :=
  have _h1811 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1812 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared02.fact521 («conditional_rule.product-t1» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact834 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1815 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1816 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ Shared00.fact159 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact835 : ¬(T2Space (sp51)) :=
  have _h1819 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared00.fact166 («conditional_rule.product-t2» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact837 : TopologyByExample.DSpace (sp51) :=
  propLogic11 _ _ _ fact836 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact839 : TopologyByExample.SoberSpace (sp51) :=
  propLogic11 _ _ _ fact838 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact841 : ¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_firstCountableTopology
private theorem fact842 : ¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1835 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1836 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact842 («conditional_rule.product-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic10 _ _ _ fact831 fact842 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact845 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1841 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic47 _ _ _ _ _ fact844 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : ¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic10 _ _ _ fact831 fact842 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact847 : ¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact846 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact848 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1849 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1850 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact847 («conditional_rule.product-b-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact849 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1853 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1854 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact846 («conditional_rule.product-c-space» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : LocallyCompactSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact851 : TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact852 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic11 _ _ _ fact851 Shared02.fact461 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_countablyParacompactSpace
private theorem fact854 : ¬(CountablyCompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact853 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact855 : ¬(CompactSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact854 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact856 : ¬(CompactSpace (sp51)) :=
  have _h1865 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1866 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact855 («conditional_rule.product-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : LocallyCompactSpace (sp51) :=
  propLogic11 _ _ _ fact850 Shared03.fact509 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact829 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact859 : PreconnectedSpace TopologyByExample.GillmanJerisonLambda := inferInstance
private theorem fact860 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
private theorem fact861 : ¬(IndiscreteTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact860 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact862 : ¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic22 _ _ _ fact859 fact861 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact863 : ¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic2 _ _ _ fact858 fact862 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact864 : ¬(PrespectralSpace (sp51)) :=
  have _h1879 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1880 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact863 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact865 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1883 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ _ _ Shared03.fact516 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact866 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact855 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1889 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1890 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact866 («conditional_rule.product-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1893 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact862 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact869 : ¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact870 : ¬(Finite TopologyByExample.GillmanJerisonLambda) :=
  propLogic0 _ _ fact869 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact871 : ¬(Finite (sp51)) :=
  have _h1901 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1902 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact870 («conditional_rule.product-finite» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact872 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.GillmanJerisonLambda) := TopologyByExample.GillmanJerisonLambda.not_totallyPathDisconnectedSpace
private theorem fact873 : ¬(Countable TopologyByExample.GillmanJerisonLambda) :=
  propLogic20 _ _ _ fact830 fact872 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact874 : ¬(Countable (sp51)) :=
  have _h1907 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1908 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact873 («conditional_rule.product-countable» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact875 : ¬(FirstCountableTopology (sp51)) :=
  have _h1911 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic30 _ _ fact841 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact876 : ¬(SecondCountableTopology (sp51)) :=
  have _h1914 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic30 _ _ fact869 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact877 : WeaklyLocallyCompactSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact878 : RegularSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic11 _ _ _ fact829 fact877 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact879 : BaireSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic11 _ _ _ fact878 fact877 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact880 : BaireSpace (sp51) :=
  have _h1923 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  have _h1924 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact879 Shared03.fact509 Shared03.fact514 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact881 : T0Space TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact830 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact882 : T0Space (sp51) :=
  propLogic11 _ _ _ fact881 Shared03.fact540 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.GillmanJerisonLambda)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact883 : TopologyByExample.TDSpace (sp58) :=
  propLogic26 _ _ fact831 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact884 : ¬(T1Space (sp58)) :=
  have _h1933 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact885 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1936 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact886 : ¬(T2Space (sp58)) :=
  have _h1939 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact887 : TopologyByExample.DSpace (sp58) :=
  propLogic26 _ _ fact836 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact888 : TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic4 _ _ fact858 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact889 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic26 _ _ fact888 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact890 : TopologyByExample.SoberSpace (sp58) :=
  propLogic26 _ _ fact838 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic30 _ _ fact842 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic95 _ _ _ fact844 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic37 _ _ fact847 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic37 _ _ fact846 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic26 _ _ fact851 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact896 : ¬(CompactSpace (sp58)) :=
  propLogic37 _ _ fact855 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact897 : LocallyCompactSpace (sp58) :=
  propLogic26 _ _ fact850 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact898 : ¬(PrespectralSpace (sp58)) :=
  propLogic37 _ _ fact863 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact899 : TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact900 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic26 _ _ fact899 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact901 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic37 _ _ fact866 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact902 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1972 : Nonempty TopologyByExample.GillmanJerisonLambda := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact903 : ¬(Finite (sp58)) :=
  propLogic37 _ _ fact870 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact904 : ¬(Countable (sp58)) :=
  propLogic37 _ _ fact873 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact905 : ¬(FirstCountableTopology (sp58)) :=
  propLogic37 _ _ fact841 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact906 : ¬(SecondCountableTopology (sp58)) :=
  propLogic37 _ _ fact869 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact907 : BaireSpace (sp58) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact908 : T0Space (sp58) :=
  propLogic26 _ _ fact881 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.GillmanJerisonLambda)))
private theorem fact909 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic76 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact910 : ¬(T1Space (sp3)) :=
  have h1991 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h1991
  have h1992 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1992
  have h1990 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h1990
  have _h1989 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h1997 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h1997
  have h1998 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1998
  have h1996 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h1996
  have _h1995 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact912 : ¬(T2Space (sp3)) :=
  have h2003 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2003
  have h2004 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2004
  have h2002 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2002
  have _h2001 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact913 : TopologyByExample.DSpace (sp3) :=
  propLogic71 _ _ fact220 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact914 : TopologyByExample.WellFilteredSpace (sp3) :=
  propLogic71 _ _ fact221 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact915 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic76 _ _ fact222 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact916 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact223 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact917 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic94 _ _ _ fact224 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact918 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic76 _ _ fact225 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact919 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic76 _ _ fact226 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact920 : ¬(TopologyByExample.CoreCompactSpace (sp3)) :=
  propLogic76 _ _ fact227 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact921 : ¬(CompactSpace (sp3)) :=
  propLogic76 _ _ fact228 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact922 : ¬(LocallyCompactSpace (sp3)) :=
  propLogic76 _ _ fact229 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact923 : ¬(PrespectralSpace (sp3)) :=
  propLogic76 _ _ fact230 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact924 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic76 _ _ fact231 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact925 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic76 _ _ fact232 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact926 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h2035 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2035
  have h2036 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2036
  have h2034 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2034
  have _h2033 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact927 : ¬(Finite (sp3)) :=
  propLogic76 _ _ fact234 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact928 : Countable (sp3) :=
  propLogic71 _ _ fact235 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact929 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ fact236 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact930 : ¬(SecondCountableTopology (sp3)) :=
  propLogic76 _ _ fact237 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact931 : BaireSpace (sp3) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact932 : T0Space (sp3) :=
  propLogic71 _ _ fact239 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact933 : TopologyByExample.TDSpace (sp20) :=
  propLogic71 _ _ fact240 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact934 : ¬(T1Space (sp20)) :=
  have h2054 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2054
  have _h2053 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp46)))
private theorem fact935 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h2058 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2058
  have _h2057 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp46)))
private theorem fact936 : ¬(T2Space (sp20)) :=
  have h2062 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2062
  have _h2061 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp46)))
private theorem fact937 : TopologyByExample.DSpace (sp20) :=
  propLogic71 _ _ fact244 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact938 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic71 _ _ fact245 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact939 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic76 _ _ fact246 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact940 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic93 _ _ fact247 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact941 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic94 _ _ _ fact248 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic76 _ _ fact249 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic76 _ _ fact250 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact944 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic76 _ _ fact251 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact945 : ¬(CompactSpace (sp20)) :=
  propLogic76 _ _ fact252 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact946 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic76 _ _ fact253 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact947 : ¬(PrespectralSpace (sp20)) :=
  propLogic76 _ _ fact254 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact948 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic76 _ _ fact255 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact949 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic76 _ _ fact256 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact950 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h2092 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2092
  have _h2091 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp46)))
private theorem fact951 : ¬(Finite (sp20)) :=
  propLogic76 _ _ fact258 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact952 : Countable (sp20) :=
  propLogic71 _ _ fact259 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact953 : ¬(FirstCountableTopology (sp20)) :=
  propLogic76 _ _ fact260 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact954 : ¬(SecondCountableTopology (sp20)) :=
  propLogic76 _ _ fact261 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact955 : BaireSpace (sp20) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact956 : T0Space (sp20) :=
  propLogic71 _ _ fact263 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact957 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic37 _ _ fact288 («conditional_rule.closed-extension-t-d» (X := (sp5)))
private theorem fact958 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact957 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact959 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic37 _ _ fact303 («conditional_rule.closed-extension-coherent» (X := (sp5)))
private theorem fact960 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact959 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact961 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp5)))
private theorem fact962 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp5)) :=
  have h2121 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2121
  have h2122 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2122
  have h2120 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2120
  have _h2119 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp14)))
private theorem fact963 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic30 _ _ fact962 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp5)))
private theorem fact964 : ¬(T2Space (sp0)) :=
  propLogic19 _ _ _ fact961 fact963 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact965 : TopologyByExample.DSpace (sp0) :=
  propLogic26 _ _ fact292 («conditional_rule.closed-extension-d-space» (X := (sp5)))
private theorem fact966 : TopologyByExample.WellFilteredSpace (sp0) :=
  propLogic26 _ _ fact293 («conditional_rule.closed-extension-well-filtered» (X := (sp5)))
private theorem fact967 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic37 _ _ fact294 («conditional_rule.closed-extension-sober» (X := (sp5)))
private theorem fact968 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic30 _ _ fact295 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp5)))
private theorem fact969 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic95 _ _ _ fact296 («conditional_rule.closed-extension-scott» (X := (sp5)))
private theorem fact970 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic37 _ _ fact297 («conditional_rule.closed-extension-b-space» (X := (sp5)))
private theorem fact971 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic37 _ _ fact298 («conditional_rule.closed-extension-c-space» (X := (sp5)))
private theorem fact972 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic37 _ _ fact299 («conditional_rule.closed-extension-core-compact» (X := (sp5)))
private theorem fact973 : CompactSpace (sp0) :=
  propLogic26 _ _ fact300 («conditional_rule.closed-extension-compact» (X := (sp5)))
private theorem fact974 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic37 _ _ fact301 («conditional_rule.closed-extension-locally-compact» (X := (sp5)))
private theorem fact975 : ¬(PrespectralSpace (sp0)) :=
  propLogic37 _ _ fact302 («conditional_rule.closed-extension-compact-open-basis» (X := (sp5)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic37 _ _ fact304 («conditional_rule.closed-extension-noetherian» (X := (sp5)))
private theorem fact977 : LocallyPathConnectedSpace (sp0) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp5)))
private theorem fact978 : LocallyConnectedSpace (sp0) :=
  propLogic3 _ _ fact977 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact979 : CountablyCompactSpace (sp5) :=
  propLogic28 _ («conditional_rule.open-extension-countably-compact» (X := (sp14)))
private theorem fact980 : CountablyCompactSpace (sp0) :=
  propLogic26 _ _ fact979 («conditional_rule.closed-extension-countably-compact» (X := (sp5)))
private theorem fact981 : ¬(FirstCountableTopology (sp0)) :=
  propLogic37 _ _ fact308 («conditional_rule.closed-extension-first-countable» (X := (sp5)))
private theorem fact982 : ¬(PerfectlyNormalSpace (sp0)) :=
  propLogic22 _ _ _ fact980 fact981 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp0)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic22 _ _ _ fact978 fact982 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp0)))
private theorem fact984 : ¬(Finite (sp0)) :=
  propLogic37 _ _ fact306 («conditional_rule.closed-extension-finite» (X := (sp5)))
private theorem fact985 : Countable (sp0) :=
  propLogic26 _ _ fact307 («conditional_rule.closed-extension-countable» (X := (sp5)))
private theorem fact986 : ¬(SecondCountableTopology (sp0)) :=
  propLogic37 _ _ fact309 («conditional_rule.closed-extension-second-countable» (X := (sp5)))
private theorem fact987 : BaireSpace (sp0) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp5)))
private theorem fact988 : T0Space (sp0) :=
  propLogic26 _ _ fact311 («conditional_rule.closed-extension-t0» (X := (sp5)))
private theorem fact989 : TopologyByExample.TDSpace (sp7) :=
  propLogic26 _ _ fact312 («conditional_rule.closed-extension-t-d» (X := (sp24)))
private theorem fact990 : Countable (sp7) :=
  propLogic26 _ _ fact331 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact991 : TopologyByExample.UltraconnectedSpace (sp24) :=
  propLogic28 _ («conditional_rule.open-extension-ultraconnected» (X := (sp46)))
private theorem fact992 : TopologyByExample.UltraconnectedSpace (sp7) :=
  propLogic26 _ _ fact991 («conditional_rule.closed-extension-ultraconnected» (X := (sp24)))
private theorem fact993 : NormalSpace (sp7) :=
  propLogic3 _ _ fact992 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (sp7)))
private theorem fact994 : CountablyCompactSpace (sp24) :=
  propLogic28 _ («conditional_rule.open-extension-countably-compact» (X := (sp46)))
private theorem fact995 : CountablyCompactSpace (sp7) :=
  propLogic26 _ _ fact994 («conditional_rule.closed-extension-countably-compact» (X := (sp24)))
private theorem fact996 : ¬(FirstCountableTopology (sp7)) :=
  propLogic37 _ _ fact332 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact997 : ¬(PerfectlyNormalSpace (sp7)) :=
  propLogic22 _ _ _ fact995 fact996 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (sp7)))
private theorem fact998 : ¬(T1Space (sp7)) :=
  propLogic40 _ _ _ _ fact990 fact993 fact997 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (sp7)))
private theorem fact999 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic37 _ _ fact327 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact1000 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp7)))
private theorem fact1001 : TopologyByExample.PathPreconnectedSpace (sp7) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp24)))
private theorem fact1002 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp24)) :=
  have h2204 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  let : Nonempty TopologyByExample.PosetTwoZeros := h2204
  have _h2203 : Nonempty (sp46) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp46)))
private theorem fact1003 : ¬(TopologyByExample.ArcConnectedSpace (sp7)) :=
  propLogic30 _ _ fact1002 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp24)))
private theorem fact1004 : ¬(T2Space (sp7)) :=
  propLogic19 _ _ _ fact1001 fact1003 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp7)))
private theorem fact1005 : TopologyByExample.DSpace (sp7) :=
  propLogic26 _ _ fact316 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact1006 : TopologyByExample.WellFilteredSpace (sp7) :=
  propLogic26 _ _ fact317 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact1007 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic37 _ _ fact318 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact1008 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic30 _ _ fact319 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact1009 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic95 _ _ _ fact320 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact1010 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic37 _ _ fact321 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact1011 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic37 _ _ fact322 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact1012 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic37 _ _ fact323 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact1013 : CompactSpace (sp7) :=
  propLogic26 _ _ fact324 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact1014 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic37 _ _ fact325 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact1015 : ¬(PrespectralSpace (sp7)) :=
  propLogic37 _ _ fact326 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic37 _ _ fact328 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact1017 : LocallyPathConnectedSpace (sp7) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp24)))
private theorem fact1018 : LocallyConnectedSpace (sp7) :=
  propLogic3 _ _ fact1017 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp7)))
private theorem fact1019 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic22 _ _ _ fact1018 fact997 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (sp7)))
private theorem fact1020 : ¬(Finite (sp7)) :=
  propLogic37 _ _ fact330 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact1021 : ¬(SecondCountableTopology (sp7)) :=
  propLogic37 _ _ fact333 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact1022 : BaireSpace (sp7) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact1023 : T0Space (sp7) :=
  propLogic26 _ _ fact335 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact1024 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic76 _ _ fact370 («conditional_rule.closed-extension-t-d» (X := (sp33)))
private theorem fact1025 : ¬(T1Space (sp12)) :=
  have h2250 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2250
  have _h2249 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1026 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h2254 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2254
  have _h2253 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1027 : ¬(T2Space (sp12)) :=
  have h2258 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2258
  have _h2257 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1028 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic76 _ _ fact374 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1029 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic76 _ _ fact375 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1030 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic76 _ _ fact376 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1031 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact383 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1032 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic94 _ _ _ fact391 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1033 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic76 _ _ fact399 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1034 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic76 _ _ fact403 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1035 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic76 _ _ fact406 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1036 : ¬(CompactSpace (sp12)) :=
  propLogic76 _ _ fact409 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1037 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic76 _ _ fact410 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1038 : ¬(PrespectralSpace (sp12)) :=
  propLogic76 _ _ fact411 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1039 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic76 _ _ fact412 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic76 _ _ fact414 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h2288 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2288
  have _h2287 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1042 : ¬(Finite (sp12)) :=
  propLogic76 _ _ fact417 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1043 : ¬(Countable (sp12)) :=
  propLogic76 _ _ fact421 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1044 : FirstCountableTopology (sp12) :=
  propLogic71 _ _ fact423 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1045 : ¬(SecondCountableTopology (sp12)) :=
  propLogic76 _ _ fact428 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1046 : BaireSpace (sp12) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1047 : T0Space (sp12) :=
  propLogic71 _ _ fact431 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1048 : TopologyByExample.TDSpace (sp29) :=
  propLogic64 _ _ _ fact389 Shared00.fact379 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1049 : ¬(T1Space (sp29)) :=
  propLogic65 _ _ _ Shared00.fact383 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic65 _ _ _ Shared00.fact364 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1051 : ¬(T2Space (sp29)) :=
  propLogic65 _ _ _ Shared00.fact385 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic65 _ _ _ Shared00.fact356 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic65 _ _ _ Shared00.fact386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic65 _ _ _ Shared00.fact376 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic66 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic66 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic66 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1058 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic66 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1059 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic66 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(CompactSpace (sp29)) :=
  propLogic66 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic66 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(PrespectralSpace (sp29)) :=
  propLogic66 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic65 _ _ _ Shared00.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic66 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic66 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : ¬(Finite (sp29)) :=
  propLogic66 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(Countable (sp29)) :=
  propLogic66 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : FirstCountableTopology (sp29) :=
  propLogic64 _ _ _ fact422 Shared00.fact362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(SecondCountableTopology (sp29)) :=
  propLogic66 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : BaireSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.baireSpace
private theorem fact1071 : BaireSpace (sp29) :=
  propLogic64 _ _ _ fact1070 Shared00.fact338 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : T0Space (sp29) :=
  propLogic64 _ _ _ fact430 Shared00.fact381 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic76 _ _ fact456 («conditional_rule.closed-extension-t-d» (X := (sp15)))
private theorem fact1074 : ¬(T1Space (sp4)) :=
  have h2355 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2355
  have h2356 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2356
  have h2354 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h2354
  have _h2353 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1075 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h2361 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2361
  have h2362 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2362
  have h2360 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h2360
  have _h2359 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1076 : ¬(T2Space (sp4)) :=
  have h2367 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2367
  have h2368 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2368
  have h2366 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h2366
  have _h2365 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1077 : TopologyByExample.DSpace (sp4) :=
  propLogic71 _ _ fact462 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1078 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic76 _ _ fact463 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1079 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic76 _ _ fact464 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1080 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic93 _ _ fact465 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1081 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact466 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1082 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic76 _ _ fact467 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1083 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic76 _ _ fact468 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1084 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic76 _ _ fact470 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1085 : ¬(CompactSpace (sp4)) :=
  propLogic76 _ _ fact472 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1086 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic76 _ _ fact474 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1087 : ¬(PrespectralSpace (sp4)) :=
  propLogic76 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1088 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic76 _ _ fact478 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1089 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic76 _ _ fact480 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1090 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h2399 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2399
  have h2400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2400
  have h2398 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h2398
  have _h2397 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1091 : ¬(Finite (sp4)) :=
  propLogic76 _ _ fact482 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1092 : ¬(Countable (sp4)) :=
  propLogic76 _ _ fact484 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1093 : FirstCountableTopology (sp4) :=
  propLogic71 _ _ fact486 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1094 : ¬(SecondCountableTopology (sp4)) :=
  propLogic76 _ _ fact488 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1095 : BaireSpace (sp4) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1096 : T0Space (sp4) :=
  propLogic71 _ _ fact491 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1097 : TopologyByExample.TDSpace (sp21) :=
  propLogic71 _ _ fact516 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1098 : ¬(T1Space (sp21)) :=
  have h2418 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2418
  have _h2417 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp48)))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have h2422 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2422
  have _h2421 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp48)))
private theorem fact1100 : ¬(T2Space (sp21)) :=
  have h2426 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2426
  have _h2425 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp48)))
private theorem fact1101 : TopologyByExample.DSpace (sp21) :=
  propLogic71 _ _ fact520 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic76 _ _ fact521 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic76 _ _ fact522 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic93 _ _ fact523 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic94 _ _ _ fact524 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic76 _ _ fact525 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic76 _ _ fact526 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1108 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic76 _ _ fact527 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1109 : ¬(CompactSpace (sp21)) :=
  propLogic76 _ _ fact528 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1110 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic76 _ _ fact529 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1111 : ¬(PrespectralSpace (sp21)) :=
  propLogic76 _ _ fact530 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic76 _ _ fact531 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic76 _ _ fact532 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp21)) :=
  have h2456 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2456
  have _h2455 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp48)))
private theorem fact1115 : ¬(Finite (sp21)) :=
  propLogic76 _ _ fact534 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1116 : ¬(Countable (sp21)) :=
  propLogic76 _ _ fact535 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1117 : FirstCountableTopology (sp21) :=
  propLogic71 _ _ fact536 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1118 : ¬(SecondCountableTopology (sp21)) :=
  propLogic76 _ _ fact537 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1119 : BaireSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1120 : T0Space (sp21) :=
  propLogic71 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1121 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic57 _ _ _ Shared00.fact666 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1122 : ¬(T1Space (sp39)) :=
  propLogic57 _ _ _ Shared00.fact669 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic57 _ _ _ Shared00.fact659 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1124 : ¬(T2Space (sp39)) :=
  propLogic57 _ _ _ Shared00.fact670 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1125 : TopologyByExample.DSpace (sp39) :=
  propLogic62 _ _ _ fact460 Shared00.fact655 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1126 : TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact392 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic62 _ _ _ fact1126 Shared00.fact671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1128 : TopologyByExample.SoberSpace (sp39) :=
  propLogic62 _ _ _ fact404 Shared00.fact665 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1129 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic55 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic55 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic55 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic55 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic55 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : ¬(CompactSpace (sp39)) :=
  propLogic55 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic55 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : ¬(PrespectralSpace (sp39)) :=
  propLogic55 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic57 _ _ _ Shared00.fact647 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic55 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic55 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : ¬(Finite (sp39)) :=
  propLogic55 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(Countable (sp39)) :=
  propLogic55 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : FirstCountableTopology (sp39) :=
  propLogic62 _ _ _ fact422 Shared00.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : ¬(SecondCountableTopology (sp39)) :=
  propLogic55 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : BaireSpace (sp39) :=
  propLogic62 _ _ _ fact1070 Shared00.fact640 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : T0Space (sp39) :=
  propLogic62 _ _ _ fact430 Shared00.fact668 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : TopologyByExample.TDSpace (sp56) :=
  propLogic11 _ _ _ fact389 Shared03.fact541 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1147 : ¬(T1Space (sp56)) :=
  have _h2523 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2524 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared02.fact521 («conditional_rule.product-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1148 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2527 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic45 _ _ _ Shared00.fact159 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1149 : ¬(T2Space (sp56)) :=
  have _h2531 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2532 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic41 _ _ _ Shared00.fact166 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1150 : TopologyByExample.DSpace (sp56) :=
  propLogic11 _ _ _ fact460 Shared03.fact512 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1151 : TopologyByExample.SoberSpace (sp56) :=
  propLogic11 _ _ _ fact404 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1152 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic4 _ _ fact1151 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp56)))
private theorem fact1153 : ¬(AlexandrovDiscrete (sp56)) :=
  have _h2541 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2542 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact382 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1154 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  have _h2545 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic47 _ _ _ _ _ fact390 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1155 : ¬(TopologyByExample.BSpace (sp56)) :=
  have _h2549 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2550 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact398 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1156 : ¬(TopologyByExample.CSpace (sp56)) :=
  have _h2553 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2554 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact402 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1157 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  have _h2557 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2558 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact405 («conditional_rule.product-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1158 : ¬(CompactSpace (sp56)) :=
  have _h2561 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2562 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact408 («conditional_rule.product-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1159 : ¬(LocallyCompactSpace (sp56)) :=
  have _h2565 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2566 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic48 _ _ _ fact401 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1160 : ¬(PrespectralSpace (sp56)) :=
  have _h2569 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2570 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact397 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1161 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  have _h2573 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2574 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic43 _ _ _ _ _ Shared03.fact516 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1162 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  have _h2577 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2578 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact413 («conditional_rule.product-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1163 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2581 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact396 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1164 : ¬(Finite (sp56)) :=
  have _h2585 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2586 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact416 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1165 : ¬(Countable (sp56)) :=
  have _h2589 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2590 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic44 _ _ _ fact420 («conditional_rule.product-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1166 : FirstCountableTopology (sp56) :=
  propLogic11 _ _ _ fact422 Shared03.fact530 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1167 : ¬(SecondCountableTopology (sp56)) :=
  have _h2595 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic30 _ _ fact427 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1168 : BaireSpace (sp56) :=
  have _h2598 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2599 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ fact1070 Shared03.fact509 Shared03.fact514 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1169 : T0Space (sp56) :=
  propLogic11 _ _ _ fact430 Shared03.fact540 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1170 : TopologyByExample.TDSpace (sp59) :=
  propLogic25 _ _ _ fact389 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1171 : T1Space (sp59) :=
  propLogic25 _ _ _ fact388 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1172 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h2608 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2609 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact678 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1173 : ¬(T2Space (sp59)) :=
  have _h2612 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2613 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact691 («conditional_rule.product-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1174 : TopologyByExample.SoberSpace (sp59) :=
  propLogic25 _ _ _ fact404 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1175 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic4 _ _ fact1174 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp59)))
private theorem fact1176 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h2620 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2621 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.product-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1177 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h2624 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2625 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic81 _ _ _ _ _ Shared03.fact683 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1178 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h2628 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2629 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact656 («conditional_rule.product-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1179 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h2632 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2633 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact655 («conditional_rule.product-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1180 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h2636 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2637 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact651 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1181 : ¬(Finite (sp59)) :=
  have _h2640 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact673 («conditional_rule.product-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1182 : BaireSpace (sp59) :=
  have _h2644 : Nonempty TopologyByExample.HalfDisc := inferInstance
  have _h2645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ fact1070 Shared03.fact666 Shared03.fact698 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1183 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic37 _ _ fact540 («conditional_rule.closed-extension-t-d» (X := (sp13)))
private theorem fact1184 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic37 _ _ fact544 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1185 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1184 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp2)))
private theorem fact1186 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic37 _ _ fact555 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic1 _ _ fact1186 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp2)))
private theorem fact1188 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp13)))
private theorem fact1189 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp13)) :=
  have h2663 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2663
  have _h2662 : Nonempty (sp33) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp33)))
private theorem fact1190 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic30 _ _ fact1189 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp13)))
private theorem fact1191 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1188 fact1190 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1192 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic37 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1193 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic37 _ _ fact546 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact547 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic95 _ _ _ fact548 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ fact549 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ fact550 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic37 _ _ fact551 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1199 : CompactSpace (sp2) :=
  propLogic26 _ _ fact552 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1200 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic37 _ _ fact553 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1201 : ¬(PrespectralSpace (sp2)) :=
  propLogic37 _ _ fact554 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1202 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ fact556 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1203 : PreconnectedSpace (sp2) :=
  propLogic3 _ _ fact1188 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1204 : ¬(SecondCountableTopology (sp2)) :=
  propLogic37 _ _ fact561 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1205 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1204 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp2)))
private theorem fact1206 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic22 _ _ _ fact1203 fact1205 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1207 : ¬(Finite (sp2)) :=
  propLogic37 _ _ fact558 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1208 : ¬(Countable (sp2)) :=
  propLogic37 _ _ fact559 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1209 : FirstCountableTopology (sp2) :=
  propLogic26 _ _ fact560 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1210 : BaireSpace (sp2) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1211 : T0Space (sp2) :=
  propLogic26 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1212 : TopologyByExample.TDSpace (sp11) :=
  propLogic71 _ _ fact1048 («conditional_rule.open-extension-t-d» (X := (sp29)))
private theorem fact1213 : ¬(T1Space (sp11)) :=
  have h2711 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2711
  have _h2710 : Nonempty (sp29) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have h2715 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2715
  have _h2714 : Nonempty (sp29) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact1215 : ¬(T2Space (sp11)) :=
  have h2719 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2719
  have _h2718 : Nonempty (sp29) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact1216 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic76 _ _ fact1052 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact1217 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic76 _ _ fact1053 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact1218 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic76 _ _ fact1054 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic76 _ _ fact1055 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic76 _ _ fact1056 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic76 _ _ fact1057 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic76 _ _ fact1058 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact1223 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic76 _ _ fact1059 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact1224 : CompactSpace (sp11) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact1225 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic76 _ _ fact1061 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact1226 : ¬(PrespectralSpace (sp11)) :=
  propLogic76 _ _ fact1062 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact1227 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic76 _ _ fact1063 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic76 _ _ fact1064 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp11)) :=
  have h2749 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2749
  have _h2748 : Nonempty (sp29) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1230 : ¬(Finite (sp11)) :=
  propLogic76 _ _ fact1066 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact1231 : ¬(Countable (sp11)) :=
  propLogic76 _ _ fact1067 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact1232 : FirstCountableTopology (sp11) :=
  propLogic71 _ _ fact1068 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact1233 : ¬(SecondCountableTopology (sp11)) :=
  propLogic76 _ _ fact1069 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact1234 : BaireSpace (sp11) :=
  propLogic71 _ _ fact1071 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact1235 : T0Space (sp11) :=
  propLogic71 _ _ fact1072 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact1236 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic37 _ _ fact588 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1237 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1236 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp1)))
private theorem fact1238 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic37 _ _ fact603 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1239 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1238 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1240 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1241 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h2778 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2778
  have h2779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2779
  have h2777 : Nonempty (sp59) := inferInstance
  let : Nonempty (sp59) := h2777
  have _h2776 : Nonempty (sp15) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp15)))
private theorem fact1242 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic30 _ _ fact1241 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1243 : ¬(T2Space (sp1)) :=
  propLogic19 _ _ _ fact1240 fact1242 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1244 : TopologyByExample.DSpace (sp1) :=
  propLogic26 _ _ fact592 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1245 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic37 _ _ fact593 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1246 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic37 _ _ fact594 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1247 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic30 _ _ fact595 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1248 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic95 _ _ _ fact596 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1249 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic37 _ _ fact597 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1250 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic37 _ _ fact598 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1251 : ¬(TopologyByExample.CoreCompactSpace (sp1)) :=
  propLogic37 _ _ fact599 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1252 : CompactSpace (sp1) :=
  propLogic26 _ _ fact600 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1253 : ¬(LocallyCompactSpace (sp1)) :=
  propLogic37 _ _ fact601 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1254 : ¬(PrespectralSpace (sp1)) :=
  propLogic37 _ _ fact602 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic37 _ _ fact604 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1256 : PreconnectedSpace (sp1) :=
  propLogic3 _ _ fact1240 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp1)))
private theorem fact1257 : ¬(SecondCountableTopology (sp1)) :=
  propLogic37 _ _ fact609 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1258 : ¬(IndiscreteTopology (sp1)) :=
  propLogic0 _ _ fact1257 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp1)))
private theorem fact1259 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic22 _ _ _ fact1256 fact1258 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp1)))
private theorem fact1260 : ¬(Finite (sp1)) :=
  propLogic37 _ _ fact606 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1261 : ¬(Countable (sp1)) :=
  propLogic37 _ _ fact607 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1262 : FirstCountableTopology (sp1) :=
  propLogic26 _ _ fact608 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1263 : BaireSpace (sp1) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1264 : T0Space (sp1) :=
  propLogic26 _ _ fact611 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1265 : TopologyByExample.TDSpace (sp8) :=
  propLogic26 _ _ fact612 («conditional_rule.closed-extension-t-d» (X := (sp26)))
private theorem fact1266 : TopologyByExample.PathPreconnectedSpace (sp8) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp26)))
private theorem fact1267 : PreconnectedSpace (sp8) :=
  propLogic3 _ _ fact1266 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp8)))
private theorem fact1268 : TopologyByExample.HasIsolatedPoint (sp8) :=
  propLogic28 _ («conditional_rule.closed-extension-isolated-point» (X := (sp26)))
private theorem fact1269 : PreconnectedSpace (sp26) :=
  propLogic28 _ («conditional_rule.open-extension-connected» (X := (sp48)))
private theorem fact1270 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact394 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
private theorem fact1271 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact1270 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1272 : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic22 _ _ _ fact378 fact1271 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
private theorem fact1273 : ¬(TotallyDisconnectedSpace (sp48)) :=
  propLogic66 _ _ _ fact1272 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1274 : ¬(TopologyByExample.HasDispersionPoint (sp26)) :=
  propLogic110 _ _ fact1273 («conditional_rule.open-extension-dispersion-point» (X := (sp48)))
private theorem fact1275 : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
private theorem fact1276 : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogic111 _ _ _ fact1275 fact424 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
private theorem fact1277 : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogic0 _ _ fact1276 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
private theorem fact1278 : ¬(CompletelyNormalSpace (sp48)) :=
  propLogic66 _ _ _ fact1277 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1279 : ¬(CompletelyNormalSpace (sp26)) :=
  propLogic76 _ _ fact1278 («conditional_rule.open-extension-completely-normal» (X := (sp48)))
private theorem fact1280 : ¬(TopologyByExample.BiconnectedSpace (sp26)) :=
  propLogic112 _ _ _ _ fact613 fact1274 fact1279 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp26)) (h1 := h1) (h3 := h3))
private theorem fact1281 : ¬(TopologyByExample.BiconnectedSpace (sp8)) :=
  propLogic90 _ _ _ fact1269 fact1280 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp26)))
private theorem fact1282 : ¬(Subsingleton (sp8)) :=
  propLogic1 _ _ fact1281 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp8)))
private theorem fact1283 : ¬(T1Space (sp8)) :=
  propLogic40 _ _ _ _ fact1267 fact1268 fact1282 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp8)))
private theorem fact1284 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic37 _ _ fact627 («conditional_rule.closed-extension-coherent» (X := (sp26)))
private theorem fact1285 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic1 _ _ fact1284 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp8)))
private theorem fact1286 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp26)) :=
  have h2869 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2869
  have _h2868 : Nonempty (sp48) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp48)))
private theorem fact1287 : ¬(TopologyByExample.ArcConnectedSpace (sp8)) :=
  propLogic30 _ _ fact1286 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp26)))
private theorem fact1288 : ¬(T2Space (sp8)) :=
  propLogic19 _ _ _ fact1266 fact1287 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp8)))
private theorem fact1289 : TopologyByExample.DSpace (sp8) :=
  propLogic26 _ _ fact616 («conditional_rule.closed-extension-d-space» (X := (sp26)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic37 _ _ fact617 («conditional_rule.closed-extension-well-filtered» (X := (sp26)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic37 _ _ fact618 («conditional_rule.closed-extension-sober» (X := (sp26)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic30 _ _ fact619 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp26)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic95 _ _ _ fact620 («conditional_rule.closed-extension-scott» (X := (sp26)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic37 _ _ fact621 («conditional_rule.closed-extension-b-space» (X := (sp26)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic37 _ _ fact622 («conditional_rule.closed-extension-c-space» (X := (sp26)))
private theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic37 _ _ fact623 («conditional_rule.closed-extension-core-compact» (X := (sp26)))
private theorem fact1297 : CompactSpace (sp8) :=
  propLogic26 _ _ fact624 («conditional_rule.closed-extension-compact» (X := (sp26)))
private theorem fact1298 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic37 _ _ fact625 («conditional_rule.closed-extension-locally-compact» (X := (sp26)))
private theorem fact1299 : ¬(PrespectralSpace (sp8)) :=
  propLogic37 _ _ fact626 («conditional_rule.closed-extension-compact-open-basis» (X := (sp26)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic37 _ _ fact628 («conditional_rule.closed-extension-noetherian» (X := (sp26)))
private theorem fact1301 : ¬(SecondCountableTopology (sp8)) :=
  propLogic37 _ _ fact633 («conditional_rule.closed-extension-second-countable» (X := (sp26)))
private theorem fact1302 : ¬(IndiscreteTopology (sp8)) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp8)))
private theorem fact1303 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic22 _ _ _ fact1267 fact1302 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp8)))
private theorem fact1304 : ¬(Finite (sp8)) :=
  propLogic37 _ _ fact630 («conditional_rule.closed-extension-finite» (X := (sp26)))
private theorem fact1305 : ¬(Countable (sp8)) :=
  propLogic37 _ _ fact631 («conditional_rule.closed-extension-countable» (X := (sp26)))
private theorem fact1306 : FirstCountableTopology (sp8) :=
  propLogic26 _ _ fact632 («conditional_rule.closed-extension-first-countable» (X := (sp26)))
private theorem fact1307 : BaireSpace (sp8) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp26)))
private theorem fact1308 : T0Space (sp8) :=
  propLogic26 _ _ fact635 («conditional_rule.closed-extension-t0» (X := (sp26)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic76 _ _ fact1121 («conditional_rule.open-extension-t-d» (X := (sp39)))
private theorem fact1310 : ¬(T1Space (sp18)) :=
  have h2917 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2917
  have _h2916 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2921 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2921
  have _h2920 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact1312 : ¬(T2Space (sp18)) :=
  have h2925 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2925
  have _h2924 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact1313 : TopologyByExample.DSpace (sp18) :=
  propLogic71 _ _ fact1125 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact1314 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic71 _ _ fact1127 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact1315 : TopologyByExample.SoberSpace (sp18) :=
  propLogic71 _ _ fact1128 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic76 _ _ fact1129 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic76 _ _ fact1130 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic76 _ _ fact1131 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic76 _ _ fact1132 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact1320 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic76 _ _ fact1133 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact1321 : CompactSpace (sp18) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact1322 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic76 _ _ fact1135 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact1323 : ¬(PrespectralSpace (sp18)) :=
  propLogic76 _ _ fact1136 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact1324 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic76 _ _ fact1137 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic76 _ _ fact1138 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2955 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2955
  have _h2954 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1327 : ¬(Finite (sp18)) :=
  propLogic76 _ _ fact1140 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact1328 : ¬(Countable (sp18)) :=
  propLogic76 _ _ fact1141 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact1329 : FirstCountableTopology (sp18) :=
  propLogic71 _ _ fact1142 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact1330 : ¬(SecondCountableTopology (sp18)) :=
  propLogic76 _ _ fact1143 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact1331 : BaireSpace (sp18) :=
  propLogic71 _ _ fact1144 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact1332 : T0Space (sp18) :=
  propLogic71 _ _ fact1145 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact1333 : TopologyByExample.TDSpace (sp35) :=
  propLogic71 _ _ fact1170 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact1334 : ¬(T1Space (sp35)) :=
  have h2973 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2973
  have h2974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2974
  have _h2972 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have h2978 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2978
  have h2979 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2979
  have _h2977 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1336 : ¬(T2Space (sp35)) :=
  have h2983 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h2983
  have h2984 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2984
  have _h2982 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1337 : TopologyByExample.DSpace (sp35) :=
  propLogic71 _ _ fact461 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1338 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic71 _ _ fact1175 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1339 : TopologyByExample.SoberSpace (sp35) :=
  propLogic71 _ _ fact1174 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic76 _ _ fact1176 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic76 _ _ fact1177 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic76 _ _ fact1178 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic76 _ _ fact1179 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1344 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic76 _ _ fact469 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1345 : CompactSpace (sp35) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1346 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic76 _ _ fact473 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1347 : ¬(PrespectralSpace (sp35)) :=
  propLogic76 _ _ fact475 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1348 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic76 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic76 _ _ fact479 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp35)) :=
  have h3014 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3014
  have h3015 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3015
  have _h3013 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1351 : ¬(Finite (sp35)) :=
  propLogic76 _ _ fact1181 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1352 : ¬(Countable (sp35)) :=
  propLogic76 _ _ fact483 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1353 : FirstCountableTopology (sp35) :=
  propLogic71 _ _ fact485 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1354 : ¬(SecondCountableTopology (sp35)) :=
  propLogic76 _ _ fact487 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1355 : BaireSpace (sp35) :=
  propLogic71 _ _ fact1182 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1356 : T0Space (sp35) :=
  propLogic71 _ _ fact490 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1357 : TopologyByExample.TDSpace (sp16) :=
  propLogic71 _ _ Shared03.fact1024 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1358 : ¬(T1Space (sp16)) :=
  have h3033 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3033
  have _h3032 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h3037 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3037
  have _h3036 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1360 : ¬(T2Space (sp16)) :=
  have h3041 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3041
  have _h3040 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1361 : TopologyByExample.DSpace (sp16) :=
  propLogic71 _ _ Shared03.fact1010 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1362 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact1027 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1363 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact1023 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ Shared03.fact985 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1365 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic94 _ _ _ Shared03.fact1021 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact989 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact990 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic71 _ _ Shared03.fact1007 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1369 : CompactSpace (sp16) :=
  propLogic71 _ _ Shared03.fact993 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1370 : LocallyCompactSpace (sp16) :=
  propLogic71 _ _ Shared03.fact1016 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1371 : ¬(PrespectralSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact1002 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact991 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic76 _ _ Shared03.fact1019 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h3071 : Nonempty TopologyByExample.Helly.Space := inferInstance
  let : Nonempty TopologyByExample.Helly.Space := h3071
  have _h3070 : Nonempty ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1375 : ¬(Finite (sp16)) :=
  propLogic76 _ _ Shared03.fact1013 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1376 : ¬(Countable (sp16)) :=
  propLogic76 _ _ Shared03.fact1008 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1377 : FirstCountableTopology (sp16) :=
  propLogic71 _ _ Shared03.fact1015 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1378 : ¬(SecondCountableTopology (sp16)) :=
  propLogic76 _ _ Shared03.fact1022 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1379 : BaireSpace (sp16) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1380 : T0Space (sp16) :=
  propLogic71 _ _ Shared03.fact1026 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1381 : TopologyByExample.TDSpace (sp57) :=
  propLogic25 _ _ _ Shared03.fact986 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1382 : T1Space (sp57) :=
  propLogic25 _ _ _ Shared03.fact978 Shared03.fact449 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h3090 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3091 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact678 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1384 : ¬(T2Space (sp57)) :=
  have _h3094 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3095 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact691 («conditional_rule.product-t2» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1385 : TopologyByExample.SoberSpace (sp57) :=
  propLogic25 _ _ _ Shared03.fact1017 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1386 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic4 _ _ fact1385 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp57)))
private theorem fact1387 : ¬(AlexandrovDiscrete (sp57)) :=
  have _h3102 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3103 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  have _h3106 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3107 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic81 _ _ _ _ _ Shared03.fact683 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1389 : ¬(TopologyByExample.BSpace (sp57)) :=
  have _h3110 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3111 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact656 («conditional_rule.product-b-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1390 : ¬(TopologyByExample.CSpace (sp57)) :=
  have _h3114 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3115 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact655 («conditional_rule.product-c-space» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1391 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h3118 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3119 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact651 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(Finite (sp57)) :=
  have _h3122 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3123 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact673 («conditional_rule.product-finite» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1393 : BaireSpace (sp57) :=
  have _h3126 : Nonempty TopologyByExample.Helly.Space := inferInstance
  have _h3127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared02.fact218 Shared03.fact666 Shared03.fact698 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Helly.Space)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic76 _ _ fact636 («conditional_rule.closed-extension-t-d» (X := (sp62)))
private theorem fact1395 : ¬(T1Space (sp42)) :=
  have h3133 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3133
  have _h3132 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp62)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h3137 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3137
  have _h3136 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp62)))
private theorem fact1397 : ¬(T2Space (sp42)) :=
  have h3141 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3141
  have _h3140 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp62)))
private theorem fact1398 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic76 _ _ fact640 («conditional_rule.closed-extension-d-space» (X := (sp62)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic76 _ _ fact641 («conditional_rule.closed-extension-well-filtered» (X := (sp62)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic76 _ _ fact642 («conditional_rule.closed-extension-sober» (X := (sp62)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic93 _ _ fact643 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp62)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic94 _ _ _ fact644 («conditional_rule.closed-extension-scott» (X := (sp62)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic76 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp62)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic76 _ _ fact646 («conditional_rule.closed-extension-c-space» (X := (sp62)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic76 _ _ fact647 («conditional_rule.closed-extension-core-compact» (X := (sp62)))
private theorem fact1406 : ¬(CompactSpace (sp42)) :=
  propLogic76 _ _ fact648 («conditional_rule.closed-extension-compact» (X := (sp62)))
private theorem fact1407 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic76 _ _ fact649 («conditional_rule.closed-extension-locally-compact» (X := (sp62)))
private theorem fact1408 : ¬(PrespectralSpace (sp42)) :=
  propLogic76 _ _ fact650 («conditional_rule.closed-extension-compact-open-basis» (X := (sp62)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic71 _ _ fact652 («conditional_rule.closed-extension-coherent» (X := (sp62)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic76 _ _ fact653 («conditional_rule.closed-extension-noetherian» (X := (sp62)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h3171 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3171
  have _h3170 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact1412 : ¬(Finite (sp42)) :=
  propLogic76 _ _ fact655 («conditional_rule.closed-extension-finite» (X := (sp62)))
private theorem fact1413 : ¬(Countable (sp42)) :=
  propLogic76 _ _ fact656 («conditional_rule.closed-extension-countable» (X := (sp62)))
private theorem fact1414 : FirstCountableTopology (sp42) :=
  propLogic71 _ _ fact657 («conditional_rule.closed-extension-first-countable» (X := (sp62)))
private theorem fact1415 : ¬(SecondCountableTopology (sp42)) :=
  propLogic76 _ _ fact658 («conditional_rule.closed-extension-second-countable» (X := (sp62)))
private theorem fact1416 : BaireSpace (sp42) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp62)))
private theorem fact1417 : T0Space (sp42) :=
  propLogic71 _ _ fact660 («conditional_rule.closed-extension-t0» (X := (sp62)))
private theorem fact1418 : TopologyByExample.TDSpace (sp55) :=
  propLogic62 _ _ _ fact389 Shared02.fact92 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1419 : ¬(T1Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact608 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact598 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1421 : ¬(T2Space (sp55)) :=
  propLogic57 _ _ _ Shared03.fact610 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1422 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact597 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact604 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic55 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact588 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic55 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic55 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1429 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic55 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1430 : ¬(CompactSpace (sp55)) :=
  propLogic55 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1431 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic55 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1432 : ¬(PrespectralSpace (sp55)) :=
  propLogic55 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1433 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic62 _ _ _ fact651 Shared02.fact71 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic55 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic57 _ _ _ Shared03.fact618 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1436 : ¬(Finite (sp55)) :=
  propLogic57 _ _ _ Shared03.fact589 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1437 : ¬(Countable (sp55)) :=
  propLogic57 _ _ _ Shared03.fact584 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1438 : FirstCountableTopology (sp55) :=
  propLogic62 _ _ _ fact422 Shared03.fact591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1439 : ¬(SecondCountableTopology (sp55)) :=
  propLogic57 _ _ _ Shared03.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1440 : BaireSpace (sp55) :=
  propLogic62 _ _ _ fact1070 Shared03.fact560 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1441 : T0Space (sp55) :=
  propLogic62 _ _ _ fact430 Shared03.fact596 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
private theorem fact1442 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic76 _ _ fact685 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact1443 : ¬(T1Space (sp27)) :=
  have h3237 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3237
  have _h3236 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h3241 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3241
  have _h3240 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1445 : ¬(T2Space (sp27)) :=
  have h3245 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3245
  have _h3244 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1446 : TopologyByExample.DSpace (sp27) :=
  propLogic71 _ _ fact689 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1447 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic76 _ _ fact690 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1448 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic76 _ _ fact691 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic93 _ _ fact692 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic94 _ _ _ fact693 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic76 _ _ fact694 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic76 _ _ fact695 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1453 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic76 _ _ fact696 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1454 : ¬(CompactSpace (sp27)) :=
  propLogic76 _ _ fact697 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1455 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic76 _ _ fact698 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1456 : ¬(PrespectralSpace (sp27)) :=
  propLogic76 _ _ fact699 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1457 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic71 _ _ fact700 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic76 _ _ fact701 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1459 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h3275 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3275
  have _h3274 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1460 : ¬(Finite (sp27)) :=
  propLogic76 _ _ fact703 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1461 : ¬(Countable (sp27)) :=
  propLogic76 _ _ fact704 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1462 : FirstCountableTopology (sp27) :=
  propLogic71 _ _ fact705 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1463 : ¬(SecondCountableTopology (sp27)) :=
  propLogic76 _ _ fact706 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1464 : BaireSpace (sp27) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1465 : T0Space (sp27) :=
  propLogic71 _ _ fact708 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1466 : TopologyByExample.TDSpace (sp52) :=
  propLogic71 _ _ fact733 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1467 : ¬(T1Space (sp52)) :=
  have h3293 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3293
  have _h3292 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h3297 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3297
  have _h3296 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1469 : ¬(T2Space (sp52)) :=
  have h3301 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3301
  have _h3300 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1470 : TopologyByExample.DSpace (sp52) :=
  propLogic71 _ _ fact737 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1471 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  propLogic76 _ _ fact738 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1472 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  propLogic76 _ _ fact739 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1473 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic93 _ _ fact740 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic94 _ _ _ fact741 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic76 _ _ fact742 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic76 _ _ fact743 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1477 : ¬(TopologyByExample.CoreCompactSpace (sp52)) :=
  propLogic76 _ _ fact744 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1478 : ¬(CompactSpace (sp52)) :=
  propLogic76 _ _ fact745 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1479 : ¬(LocallyCompactSpace (sp52)) :=
  propLogic76 _ _ fact746 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1480 : ¬(PrespectralSpace (sp52)) :=
  propLogic76 _ _ fact747 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp52) :=
  propLogic71 _ _ fact748 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic76 _ _ fact749 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h3331 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3331
  have _h3330 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1484 : ¬(Finite (sp52)) :=
  propLogic76 _ _ fact751 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1485 : ¬(Countable (sp52)) :=
  propLogic76 _ _ fact752 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1486 : FirstCountableTopology (sp52) :=
  propLogic71 _ _ fact753 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1487 : ¬(SecondCountableTopology (sp52)) :=
  propLogic76 _ _ fact754 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1488 : BaireSpace (sp52) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1489 : T0Space (sp52) :=
  propLogic71 _ _ fact756 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1490 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic41 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1491 : ¬(T1Space (sp61)) :=
  propLogic41 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1492 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic41 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1493 : ¬(T2Space (sp61)) :=
  propLogic41 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1494 : TopologyByExample.DSpace (sp61) :=
  propLogic63 _ _ _ fact460 Shared03.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1495 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic63 _ _ _ fact1126 Shared03.fact565 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1496 : TopologyByExample.SoberSpace (sp61) :=
  propLogic63 _ _ _ fact404 Shared03.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1497 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic44 _ _ _ fact382 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1498 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic44 _ _ _ fact390 («conditional_rule.sum-scott» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1499 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic44 _ _ _ fact398 («conditional_rule.sum-b-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1500 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic44 _ _ _ fact402 («conditional_rule.sum-c-space» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1501 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic44 _ _ _ fact405 («conditional_rule.sum-core-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1502 : ¬(CompactSpace (sp61)) :=
  propLogic44 _ _ _ fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1503 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic44 _ _ _ fact401 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1504 : ¬(PrespectralSpace (sp61)) :=
  propLogic44 _ _ _ fact397 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1505 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic63 _ _ _ fact651 Shared03.fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1506 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic44 _ _ _ fact413 («conditional_rule.sum-noetherian» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1507 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic44 _ _ _ fact396 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1508 : ¬(Finite (sp61)) :=
  propLogic44 _ _ _ fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1509 : ¬(Countable (sp61)) :=
  propLogic44 _ _ _ fact420 («conditional_rule.sum-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1510 : FirstCountableTopology (sp61) :=
  propLogic63 _ _ _ fact422 Shared03.fact594 («conditional_rule.sum-first-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1511 : ¬(SecondCountableTopology (sp61)) :=
  propLogic44 _ _ _ fact427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1512 : BaireSpace (sp61) :=
  propLogic63 _ _ _ fact1070 Shared00.fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1513 : T0Space (sp61) :=
  propLogic63 _ _ _ fact430 Shared03.fact552 («conditional_rule.sum-t0» (X := (TopologyByExample.HalfDisc)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1514 : TopologyByExample.TDSpace (sp64) :=
  propLogic26 _ _ fact389 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1515 : ¬(T1Space (sp64)) :=
  have _h3396 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1516 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3399 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1517 : ¬(T2Space (sp64)) :=
  have _h3402 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1518 : TopologyByExample.DSpace (sp64) :=
  propLogic26 _ _ fact460 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1519 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic26 _ _ fact1126 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1520 : TopologyByExample.SoberSpace (sp64) :=
  propLogic26 _ _ fact404 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1521 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic30 _ _ fact382 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.HalfDisc)))
private theorem fact1522 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic95 _ _ _ fact390 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1523 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic37 _ _ fact398 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1524 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic37 _ _ fact402 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1525 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic37 _ _ fact405 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1526 : ¬(CompactSpace (sp64)) :=
  propLogic37 _ _ fact408 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1527 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic37 _ _ fact401 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1528 : ¬(PrespectralSpace (sp64)) :=
  propLogic37 _ _ fact397 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1529 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic26 _ _ fact651 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1530 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic37 _ _ fact413 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1531 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3431 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1532 : ¬(Finite (sp64)) :=
  propLogic37 _ _ fact416 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1533 : ¬(Countable (sp64)) :=
  propLogic37 _ _ fact420 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1534 : FirstCountableTopology (sp64) :=
  propLogic26 _ _ fact422 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1535 : ¬(SecondCountableTopology (sp64)) :=
  propLogic37 _ _ fact427 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1536 : BaireSpace (sp64) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1537 : T0Space (sp64) :=
  propLogic26 _ _ fact430 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.HalfDisc)))
private theorem fact1538 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic37 _ _ fact757 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1539 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic37 _ _ fact761 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1540 : ¬(T1Space (sp17)) :=
  propLogic1 _ _ fact1539 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp17)))
private theorem fact1541 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic37 _ _ fact762 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1542 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic0 _ _ fact1541 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp17)))
private theorem fact1543 : TopologyByExample.PathPreconnectedSpace (sp17) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1544 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have h3461 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3461
  have _h3460 : Nonempty (sp62) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp62)))
private theorem fact1545 : ¬(TopologyByExample.ArcConnectedSpace (sp17)) :=
  propLogic30 _ _ fact1544 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1546 : ¬(T2Space (sp17)) :=
  propLogic19 _ _ _ fact1543 fact1545 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp17)))
private theorem fact1547 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic37 _ _ fact763 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1548 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ fact764 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1549 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic95 _ _ _ fact765 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1550 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic37 _ _ fact766 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1551 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic37 _ _ fact767 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1552 : ¬(TopologyByExample.CoreCompactSpace (sp17)) :=
  propLogic37 _ _ fact768 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1553 : CompactSpace (sp17) :=
  propLogic26 _ _ fact769 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1554 : ¬(LocallyCompactSpace (sp17)) :=
  propLogic37 _ _ fact770 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1555 : ¬(PrespectralSpace (sp17)) :=
  propLogic37 _ _ fact771 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1556 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic26 _ _ fact772 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1557 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic37 _ _ fact773 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1558 : PreconnectedSpace (sp17) :=
  propLogic3 _ _ fact1543 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp17)))
private theorem fact1559 : ¬(SecondCountableTopology (sp17)) :=
  propLogic37 _ _ fact778 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1560 : ¬(IndiscreteTopology (sp17)) :=
  propLogic0 _ _ fact1559 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp17)))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic22 _ _ _ fact1558 fact1560 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp17)))
private theorem fact1562 : ¬(Finite (sp17)) :=
  propLogic37 _ _ fact775 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1563 : ¬(Countable (sp17)) :=
  propLogic37 _ _ fact776 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1564 : FirstCountableTopology (sp17) :=
  propLogic26 _ _ fact777 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1565 : BaireSpace (sp17) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1566 : T0Space (sp17) :=
  propLogic26 _ _ fact780 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1567 : TopologyByExample.TDSpace (sp32) :=
  propLogic71 _ _ fact1418 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact1568 : ¬(T1Space (sp32)) :=
  have h3509 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3509
  have _h3508 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1569 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have h3513 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3513
  have _h3512 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1570 : ¬(T2Space (sp32)) :=
  have h3517 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3517
  have _h3516 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1571 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic76 _ _ fact1422 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1572 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic76 _ _ fact1423 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1573 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic76 _ _ fact1424 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1574 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic76 _ _ fact1425 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1575 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic76 _ _ fact1426 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1576 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic76 _ _ fact1427 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1577 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic76 _ _ fact1428 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1578 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic76 _ _ fact1429 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1579 : CompactSpace (sp32) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1580 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic76 _ _ fact1431 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1581 : ¬(PrespectralSpace (sp32)) :=
  propLogic76 _ _ fact1432 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1582 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic71 _ _ fact1433 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1583 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic76 _ _ fact1434 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1584 : ¬(ZeroDimensionalSpace (sp32)) :=
  have h3547 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3547
  have _h3546 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1585 : ¬(Finite (sp32)) :=
  propLogic76 _ _ fact1436 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1586 : ¬(Countable (sp32)) :=
  propLogic76 _ _ fact1437 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1587 : FirstCountableTopology (sp32) :=
  propLogic71 _ _ fact1438 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1588 : ¬(SecondCountableTopology (sp32)) :=
  propLogic76 _ _ fact1439 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1589 : BaireSpace (sp32) :=
  propLogic71 _ _ fact1440 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1590 : T0Space (sp32) :=
  propLogic71 _ _ fact1441 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1591 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic37 _ _ fact781 («conditional_rule.closed-extension-t-d» (X := (sp30)))
private theorem fact1592 : ¬(T1Space (sp10)) :=
  propLogic1 _ _ fact1591 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp10)))
private theorem fact1593 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic37 _ _ fact786 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1594 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic0 _ _ fact1593 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp10)))
private theorem fact1595 : TopologyByExample.PathPreconnectedSpace (sp10) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp30)))
private theorem fact1596 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp30)) :=
  have h3575 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3575
  have _h3574 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp50)))
private theorem fact1597 : ¬(TopologyByExample.ArcConnectedSpace (sp10)) :=
  propLogic30 _ _ fact1596 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp30)))
private theorem fact1598 : ¬(T2Space (sp10)) :=
  propLogic19 _ _ _ fact1595 fact1597 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp10)))
private theorem fact1599 : TopologyByExample.DSpace (sp10) :=
  propLogic26 _ _ fact785 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1600 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic37 _ _ fact787 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1601 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic30 _ _ fact788 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1602 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic95 _ _ _ fact789 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1603 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic37 _ _ fact790 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1604 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic37 _ _ fact791 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1605 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic37 _ _ fact792 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1606 : CompactSpace (sp10) :=
  propLogic26 _ _ fact793 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1607 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic37 _ _ fact794 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1608 : ¬(PrespectralSpace (sp10)) :=
  propLogic37 _ _ fact795 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1609 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic26 _ _ fact796 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1610 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic37 _ _ fact797 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1611 : PreconnectedSpace (sp10) :=
  propLogic3 _ _ fact1595 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp10)))
private theorem fact1612 : ¬(SecondCountableTopology (sp10)) :=
  propLogic37 _ _ fact802 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1613 : ¬(IndiscreteTopology (sp10)) :=
  propLogic0 _ _ fact1612 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp10)))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic22 _ _ _ fact1611 fact1613 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp10)))
private theorem fact1615 : ¬(Finite (sp10)) :=
  propLogic37 _ _ fact799 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1616 : ¬(Countable (sp10)) :=
  propLogic37 _ _ fact800 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1617 : FirstCountableTopology (sp10) :=
  propLogic26 _ _ fact801 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1618 : BaireSpace (sp10) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1619 : T0Space (sp10) :=
  propLogic26 _ _ fact804 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1620 : TopologyByExample.TDSpace (sp31) :=
  propLogic26 _ _ fact805 («conditional_rule.closed-extension-t-d» (X := (sp54)))
private theorem fact1621 : TopologyByExample.PathPreconnectedSpace (sp31) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp54)))
private theorem fact1622 : PreconnectedSpace (sp31) :=
  propLogic3 _ _ fact1621 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp31)))
private theorem fact1623 : TopologyByExample.HasIsolatedPoint (sp31) :=
  propLogic28 _ («conditional_rule.closed-extension-isolated-point» (X := (sp54)))
private theorem fact1624 : PreconnectedSpace (sp54) :=
  propLogic28 _ («conditional_rule.open-extension-connected» (X := (sp66)))
private theorem fact1625 : ¬(TotallyDisconnectedSpace (sp66)) :=
  propLogic57 _ _ _ Shared01.fact81 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1626 : ¬(TopologyByExample.HasDispersionPoint (sp54)) :=
  propLogic110 _ _ fact1625 («conditional_rule.open-extension-dispersion-point» (X := (sp66)))
private theorem fact1627 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic57 _ _ _ Shared01.fact66 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.HalfDisc)) (Y := (CofiniteTopology ℕ)))
private theorem fact1628 : ¬(CompletelyNormalSpace (sp54)) :=
  propLogic76 _ _ fact1627 («conditional_rule.open-extension-completely-normal» (X := (sp66)))
private theorem fact1629 : ¬(TopologyByExample.BiconnectedSpace (sp54)) :=
  propLogic112 _ _ _ _ fact806 fact1626 fact1628 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp54)) (h1 := h1) (h3 := h3))
private theorem fact1630 : ¬(TopologyByExample.BiconnectedSpace (sp31)) :=
  propLogic90 _ _ _ fact1624 fact1629 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp54)))
private theorem fact1631 : ¬(Subsingleton (sp31)) :=
  propLogic1 _ _ fact1630 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp31)))
private theorem fact1632 : ¬(T1Space (sp31)) :=
  propLogic40 _ _ _ _ fact1622 fact1623 fact1631 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp31)))
private theorem fact1633 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic37 _ _ fact810 («conditional_rule.closed-extension-well-filtered» (X := (sp54)))
private theorem fact1634 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic0 _ _ fact1633 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp31)))
private theorem fact1635 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp54)) :=
  have h3655 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3655
  have _h3654 : Nonempty (sp66) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1636 : ¬(TopologyByExample.ArcConnectedSpace (sp31)) :=
  propLogic30 _ _ fact1635 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp54)))
private theorem fact1637 : ¬(T2Space (sp31)) :=
  propLogic19 _ _ _ fact1621 fact1636 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp31)))
private theorem fact1638 : TopologyByExample.DSpace (sp31) :=
  propLogic26 _ _ fact809 («conditional_rule.closed-extension-d-space» (X := (sp54)))
private theorem fact1639 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic37 _ _ fact811 («conditional_rule.closed-extension-sober» (X := (sp54)))
private theorem fact1640 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic30 _ _ fact812 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp54)))
private theorem fact1641 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic95 _ _ _ fact813 («conditional_rule.closed-extension-scott» (X := (sp54)))
private theorem fact1642 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic37 _ _ fact814 («conditional_rule.closed-extension-b-space» (X := (sp54)))
private theorem fact1643 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic37 _ _ fact815 («conditional_rule.closed-extension-c-space» (X := (sp54)))
private theorem fact1644 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic37 _ _ fact816 («conditional_rule.closed-extension-core-compact» (X := (sp54)))
private theorem fact1645 : CompactSpace (sp31) :=
  propLogic26 _ _ fact817 («conditional_rule.closed-extension-compact» (X := (sp54)))
private theorem fact1646 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic37 _ _ fact818 («conditional_rule.closed-extension-locally-compact» (X := (sp54)))
private theorem fact1647 : ¬(PrespectralSpace (sp31)) :=
  propLogic37 _ _ fact819 («conditional_rule.closed-extension-compact-open-basis» (X := (sp54)))
private theorem fact1648 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic26 _ _ fact820 («conditional_rule.closed-extension-coherent» (X := (sp54)))
private theorem fact1649 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic37 _ _ fact821 («conditional_rule.closed-extension-noetherian» (X := (sp54)))
private theorem fact1650 : ¬(SecondCountableTopology (sp31)) :=
  propLogic37 _ _ fact826 («conditional_rule.closed-extension-second-countable» (X := (sp54)))
private theorem fact1651 : ¬(IndiscreteTopology (sp31)) :=
  propLogic0 _ _ fact1650 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (sp31)))
private theorem fact1652 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic22 _ _ _ fact1622 fact1651 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp31)))
private theorem fact1653 : ¬(Finite (sp31)) :=
  propLogic37 _ _ fact823 («conditional_rule.closed-extension-finite» (X := (sp54)))
private theorem fact1654 : ¬(Countable (sp31)) :=
  propLogic37 _ _ fact824 («conditional_rule.closed-extension-countable» (X := (sp54)))
private theorem fact1655 : FirstCountableTopology (sp31) :=
  propLogic26 _ _ fact825 («conditional_rule.closed-extension-first-countable» (X := (sp54)))
private theorem fact1656 : BaireSpace (sp31) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp54)))
private theorem fact1657 : T0Space (sp31) :=
  propLogic26 _ _ fact828 («conditional_rule.closed-extension-t0» (X := (sp54)))
private theorem fact1658 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic76 _ _ fact1490 («conditional_rule.open-extension-t-d» (X := (sp61)))
private theorem fact1659 : ¬(T1Space (sp43)) :=
  have h3703 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3703
  have _h3702 : Nonempty (sp61) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1660 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have h3707 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3707
  have _h3706 : Nonempty (sp61) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1661 : ¬(T2Space (sp43)) :=
  have h3711 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3711
  have _h3710 : Nonempty (sp61) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1662 : TopologyByExample.DSpace (sp43) :=
  propLogic71 _ _ fact1494 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1663 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic71 _ _ fact1495 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1664 : TopologyByExample.SoberSpace (sp43) :=
  propLogic71 _ _ fact1496 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1665 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic76 _ _ fact1497 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1666 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic76 _ _ fact1498 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1667 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic76 _ _ fact1499 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1668 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic76 _ _ fact1500 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1669 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  propLogic76 _ _ fact1501 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1670 : CompactSpace (sp43) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1671 : ¬(LocallyCompactSpace (sp43)) :=
  propLogic76 _ _ fact1503 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1672 : ¬(PrespectralSpace (sp43)) :=
  propLogic76 _ _ fact1504 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1673 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic71 _ _ fact1505 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1674 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic76 _ _ fact1506 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1675 : ¬(ZeroDimensionalSpace (sp43)) :=
  have h3741 : Nonempty TopologyByExample.HalfDisc := inferInstance
  let : Nonempty TopologyByExample.HalfDisc := h3741
  have _h3740 : Nonempty (sp61) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1676 : ¬(Finite (sp43)) :=
  propLogic76 _ _ fact1508 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1677 : ¬(Countable (sp43)) :=
  propLogic76 _ _ fact1509 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1678 : FirstCountableTopology (sp43) :=
  propLogic71 _ _ fact1510 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1679 : ¬(SecondCountableTopology (sp43)) :=
  propLogic76 _ _ fact1511 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1680 : BaireSpace (sp43) :=
  propLogic71 _ _ fact1512 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1681 : T0Space (sp43) :=
  propLogic71 _ _ fact1513 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1682 : TopologyByExample.TDSpace (sp65) :=
  propLogic71 _ _ fact389 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HalfDisc)))
private theorem fact1683 : ¬(T1Space (sp65)) :=
  have _h3758 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HalfDisc)))
private theorem fact1684 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h3761 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1685 : ¬(T2Space (sp65)) :=
  have _h3764 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HalfDisc)))
private theorem fact1686 : TopologyByExample.DSpace (sp65) :=
  propLogic71 _ _ fact460 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1687 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic71 _ _ fact1126 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HalfDisc)))
private theorem fact1688 : TopologyByExample.SoberSpace (sp65) :=
  propLogic71 _ _ fact404 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HalfDisc)))
private theorem fact1689 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic76 _ _ fact382 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HalfDisc)))
private theorem fact1690 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic76 _ _ fact390 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HalfDisc)))
private theorem fact1691 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic76 _ _ fact398 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1692 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic76 _ _ fact402 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HalfDisc)))
private theorem fact1693 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic76 _ _ fact405 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1694 : CompactSpace (sp65) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1695 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic76 _ _ fact401 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HalfDisc)))
private theorem fact1696 : ¬(PrespectralSpace (sp65)) :=
  propLogic76 _ _ fact397 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HalfDisc)))
private theorem fact1697 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic71 _ _ fact651 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HalfDisc)))
private theorem fact1698 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic76 _ _ fact413 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HalfDisc)))
private theorem fact1699 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h3793 : Nonempty TopologyByExample.HalfDisc := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HalfDisc)))
private theorem fact1700 : ¬(Finite (sp65)) :=
  propLogic76 _ _ fact416 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HalfDisc)))
private theorem fact1701 : ¬(Countable (sp65)) :=
  propLogic76 _ _ fact420 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1702 : FirstCountableTopology (sp65) :=
  propLogic71 _ _ fact422 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1703 : ¬(SecondCountableTopology (sp65)) :=
  propLogic76 _ _ fact427 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HalfDisc)))
private theorem fact1704 : BaireSpace (sp65) :=
  propLogic71 _ _ fact1070 («conditional_rule.open-extension-baire» (X := (TopologyByExample.HalfDisc)))
private theorem fact1705 : T0Space (sp65) :=
  propLogic71 _ _ fact430 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HalfDisc)))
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
theorem witness19 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) := ⟨fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58, fact59, fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises19 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4144 : Nat).testBit i.val) :=
  Core.mk_realises 4144 (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_false fact59) (dec_true fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow19 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact71, realises19⟩
-- 10001100000010000000000: open-extension(sum(telophase, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness20 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises20 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4145 : Nat).testBit i.val) :=
  Core.mk_realises 4145 (dec_true fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_true fact76) (dec_true fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82) (dec_false fact83) (dec_true fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow20 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact95, realises20⟩
-- 00001100000000010000000: sum(spec-reals, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness64 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises64 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32816 : Nat).testBit i.val) :=
  Core.mk_realises 32816 (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_true fact100) (dec_true fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow64 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact119, realises64⟩
-- 10001100000000010000000: sum(plane, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness65 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises65 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (32817 : Nat).testBit i.val) :=
  Core.mk_realises 32817 (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_true fact124) (dec_true fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_true fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow65 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32817 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact143, realises65⟩
-- 11101100000000010000000: sum(plane, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness67 : (TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.KCSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T2Space ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Countable ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises67 : Core.studyRow ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (32823 : Nat).testBit i.val) :=
  Core.mk_realises 32823 (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_true fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_true fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow67 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32823 : Nat).testBit i.val) :=
  ⟨((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact167, realises67⟩
-- 00001100000010010000000: open-extension(sum(spec-reals, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness81 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises81 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36912 : Nat).testBit i.val) :=
  Core.mk_realises 36912 (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_true fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow81 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.SpecRealSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact191, realises81⟩
-- 10001100000010010000000: open-extension(sum(plane, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness82 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises82 : Core.studyRow (TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (36913 : Nat).testBit i.val) :=
  Core.mk_realises 36913 (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_true fact204) (dec_false fact205) (dec_false fact206) (dec_true fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow82 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (36913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℝ × ℝ) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact215, realises82⟩
-- 00001100000000000001000: sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.TDSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (524336 : Nat).testBit i.val) :=
  Core.mk_realises 524336 (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_true fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact239, realises136⟩
-- 10001100000000000001000: sum(poset-two-zeros, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness137 : (TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises137 : Core.studyRow ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524337 : Nat).testBit i.val) :=
  Core.mk_realises 524337 (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_true fact244) (dec_true fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow137 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524337 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact263, realises137⟩
-- 11001100000000000001000: sum(two-limit-sequence, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness138 : (TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (T1Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises138 : Core.studyRow ((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (524339 : Nat).testBit i.val) :=
  Core.mk_realises 524339 (dec_true fact264) (dec_true fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow138 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (524339 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.TwoLimitSequence) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, fact287, realises138⟩
-- 00001100000010000001000: open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness149 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises149 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (528432 : Nat).testBit i.val) :=
  Core.mk_realises 528432 (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_true fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow149 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528432 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact311, realises149⟩
-- 10001100000010000001000: open-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness150 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises150 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (528433 : Nat).testBit i.val) :=
  Core.mk_realises 528433 (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_true fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow150 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (528433 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact335, realises150⟩
-- 00001100000000010001000: sum(nat-top-scott, free-ultrafilter-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness171 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨Shared03.fact1070, fact336, fact337, fact338, Shared03.fact1053, Shared03.fact1073, Shared03.fact1069, Shared03.fact1032, Shared03.fact1065, Shared03.fact1036, Shared03.fact1037, Shared03.fact1049, Shared03.fact1044, Shared03.fact1060, Shared03.fact1046, Shared03.fact1042, Shared03.fact1062, fact339, Shared03.fact1055, Shared03.fact1051, Shared03.fact1059, Shared03.fact1067, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises171 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) = (fun i ↦ (557104 : Nat).testBit i.val) :=
  Core.mk_realises 557104 (dec_false Shared03.fact1070) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true Shared03.fact1053) (dec_true Shared03.fact1073) (dec_false Shared03.fact1069) (dec_false Shared03.fact1032) (dec_false Shared03.fact1065) (dec_false Shared03.fact1036) (dec_false Shared03.fact1037) (dec_false Shared03.fact1049) (dec_false Shared03.fact1044) (dec_false Shared03.fact1060) (dec_false Shared03.fact1046) (dec_true Shared03.fact1042) (dec_false Shared03.fact1062) (dec_false fact339) (dec_false Shared03.fact1055) (dec_true Shared03.fact1051) (dec_false Shared03.fact1059) (dec_false Shared03.fact1067) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow171 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557104 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))), inferInstance, Shared03.fact1072, realises171⟩
-- 10001100000000010001000: sum(rationals, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness172 : (TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises172 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (557105 : Nat).testBit i.val) :=
  Core.mk_realises 557105 (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_true fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow172 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557105 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact364, realises172⟩
-- 00001100000010010001000: open-extension(sum(nat-top-scott, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness187 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨Shared01.fact387, fact365, fact366, fact367, Shared01.fact370, Shared01.fact396, Shared01.fact384, Shared01.fact351, Shared01.fact380, Shared01.fact353, Shared01.fact355, Shared01.fact364, Shared01.fact360, Shared01.fact376, Shared01.fact362, Shared01.fact359, Shared01.fact378, fact368, Shared01.fact372, Shared01.fact367, Shared01.fact374, Shared01.fact382, fact369⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises187 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (561200 : Nat).testBit i.val) :=
  Core.mk_realises 561200 (dec_false Shared01.fact387) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true Shared01.fact370) (dec_true Shared01.fact396) (dec_false Shared01.fact384) (dec_false Shared01.fact351) (dec_false Shared01.fact380) (dec_false Shared01.fact353) (dec_false Shared01.fact355) (dec_false Shared01.fact364) (dec_true Shared01.fact360) (dec_false Shared01.fact376) (dec_false Shared01.fact362) (dec_true Shared01.fact359) (dec_false Shared01.fact378) (dec_false fact368) (dec_false Shared01.fact372) (dec_true Shared01.fact367) (dec_false Shared01.fact374) (dec_false Shared01.fact382) (dec_false fact369)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow187 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (561200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, Shared01.fact390, realises187⟩
-- 00000000000000000000100: sum(half-disc, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness211 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact383, fact391, fact399, fact403, fact406, fact409, fact410, fact411, fact412, fact414, fact415, fact417, fact421, fact423, fact428, fact429⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises211 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  Core.mk_realises 1048576 (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact383) (dec_false fact391) (dec_false fact399) (dec_false fact403) (dec_false fact406) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact414) (dec_false fact415) (dec_false fact417) (dec_false fact421) (dec_true fact423) (dec_false fact428) (dec_false fact429)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow211 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048576 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact431, realises211⟩
-- 10000000000000000000100: sum(half-disc, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness212 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises212 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  Core.mk_realises 1048577 (dec_true fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_false fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow212 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048577 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact455, realises212⟩
-- 00001000000000000000100: sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness213 : (¬(TopologyByExample.TDSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact456, fact457, fact458, fact459, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact470, fact472, fact474, fact476, fact478, fact480, fact481, fact482, fact484, fact486, fact488, fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises213 : Core.studyRow (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  Core.mk_realises 1048592 (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact470) (dec_false fact472) (dec_false fact474) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact484) (dec_true fact486) (dec_false fact488) (dec_false fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow213 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048592 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact491, realises213⟩
-- 10001000000000000000100: sum(half-disc, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness214 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises214 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  Core.mk_realises 1048593 (dec_true fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_true fact512) (dec_false fact513) (dec_false fact514)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow214 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048593 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact515, realises214⟩
-- 11001000000000000000100: sum(half-disc, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness215 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises215 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  Core.mk_realises 1048595 (dec_true fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_true fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_true fact536) (dec_false fact537) (dec_false fact538)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow215 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048595 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact539, realises215⟩
-- 00000000000010000000100: open-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness220 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises220 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  Core.mk_realises 1052672 (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_false fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow220 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact563, realises220⟩
-- 10000000000010000000100: open-extension(sum(half-disc, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness221 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises221 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  Core.mk_realises 1052673 (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_false fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow221 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact587, realises221⟩
-- 00001000000010000000100: open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness222 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises222 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  Core.mk_realises 1052688 (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow222 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052688 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact611, realises222⟩
-- 10001000000010000000100: open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness223 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises223 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  Core.mk_realises 1052689 (dec_true fact612) (dec_false fact613) (dec_false fact614) (dec_false fact615) (dec_true fact616) (dec_false fact617) (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact632) (dec_false fact633) (dec_false fact634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow223 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052689 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact635, realises223⟩
-- 00000000000000010000100: sum(half-disc, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness263 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises263 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  Core.mk_realises 1081344 (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_true fact657) (dec_false fact658) (dec_false fact659)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow263 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081344 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact660, realises263⟩
-- 10000000000000010000100: sum(half-disc, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness264 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises264 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  Core.mk_realises 1081345 (dec_true fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_true fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_true fact681) (dec_false fact682) (dec_false fact683)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow264 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081345 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact684, realises264⟩
-- 00001000000000010000100: sum(half-disc, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness265 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises265 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  Core.mk_realises 1081360 (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_false fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_false fact706) (dec_false fact707)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow265 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081360 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact708, realises265⟩
-- 10001000000000010000100: sum(half-disc, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness266 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises266 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  Core.mk_realises 1081361 (dec_true fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow266 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081361 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact732, realises266⟩
-- 11001000000000010000100: sum(half-disc, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness267 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises267 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  Core.mk_realises 1081363 (dec_true fact733) (dec_true fact734) (dec_false fact735) (dec_false fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_true fact748) (dec_false fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_false fact754) (dec_false fact755)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow267 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081363 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)), inferInstance, fact756, realises267⟩
-- 00000000000010010000100: open-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness272 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises272 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  Core.mk_realises 1085440 (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_false fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow272 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact780, realises272⟩
-- 00001000000010010000100: open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness274 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises274 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  Core.mk_realises 1085456 (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_true fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_true fact793) (dec_false fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_true fact801) (dec_false fact802) (dec_false fact803)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow274 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085456 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact804, realises274⟩
-- 10001000000010010000100: open-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness275 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises275 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  Core.mk_realises 1085457 (dec_true fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825) (dec_false fact826) (dec_false fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow275 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085457 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact828, realises275⟩
-- 10001110000101000000001: product(gillman-jerison-lambda, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness532 : (TopologyByExample.TDSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact832, fact833, fact834, fact835, fact837, fact840, fact839, fact843, fact845, fact848, fact849, fact852, fact856, fact857, fact864, fact865, fact867, fact868, fact871, fact874, fact875, fact876, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises532 : Core.studyRow ((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  Core.mk_realises 4204657 (dec_true fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_true fact837) (dec_true fact840) (dec_true fact839) (dec_false fact843) (dec_false fact845) (dec_false fact848) (dec_false fact849) (dec_true fact852) (dec_false fact856) (dec_true fact857) (dec_false fact864) (dec_false fact865) (dec_false fact867) (dec_false fact868) (dec_false fact871) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_true fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow532 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204657 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.GillmanJerisonLambda) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact882, realises532⟩
-- 10001110000101010000001: closed-extension(gillman-jerison-lambda)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness615 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda))) := ⟨fact883, fact884, fact885, fact886, fact887, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises615 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)) = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  Core.mk_realises 4237425 (dec_true fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_true fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_true fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_true fact907)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow615 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.GillmanJerisonLambda)), inferInstance, fact908, realises615⟩
-- 11111110000101010000001: gillman-jerison-lambda
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness616 : (TopologyByExample.TDSpace TopologyByExample.GillmanJerisonLambda) ∧ (T1Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.KCSpace TopologyByExample.GillmanJerisonLambda) ∧ (T2Space TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.DSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.GillmanJerisonLambda) ∧ (TopologyByExample.SoberSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(AlexandrovDiscrete TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(CompactSpace TopologyByExample.GillmanJerisonLambda)) ∧ (LocallyCompactSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(PrespectralSpace TopologyByExample.GillmanJerisonLambda)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.GillmanJerisonLambda) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Finite TopologyByExample.GillmanJerisonLambda)) ∧ (¬(Countable TopologyByExample.GillmanJerisonLambda)) ∧ (¬(FirstCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (¬(SecondCountableTopology TopologyByExample.GillmanJerisonLambda)) ∧ (BaireSpace TopologyByExample.GillmanJerisonLambda) := ⟨fact831, fact830, fact858, fact829, fact836, fact888, fact838, fact842, fact844, fact847, fact846, fact851, fact855, fact850, fact863, fact899, fact866, fact862, fact870, fact873, fact841, fact869, fact879⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises616 : Core.studyRow (TopologyByExample.GillmanJerisonLambda) = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  Core.mk_realises 4237439 (dec_true fact831) (dec_true fact830) (dec_true fact858) (dec_true fact829) (dec_true fact836) (dec_true fact888) (dec_true fact838) (dec_false fact842) (dec_false fact844) (dec_false fact847) (dec_false fact846) (dec_true fact851) (dec_false fact855) (dec_true fact850) (dec_false fact863) (dec_true fact899) (dec_false fact866) (dec_false fact862) (dec_false fact870) (dec_false fact873) (dec_false fact841) (dec_false fact869) (dec_true fact879)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow616 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4237439 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.GillmanJerisonLambda), inferInstance, fact881, realises616⟩
-- 00001100000000000001001: closed-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness677 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises677 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  Core.mk_realises 4718640 (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow677 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718640 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact932, realises677⟩
-- 10001100000000000001001: closed-extension(sum(poset-two-zeros, free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness678 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) := ⟨fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises678 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  Core.mk_realises 4718641 (dec_true fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_true fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow678 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4718641 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact956, realises678⟩
-- 00001100000010000001001: closed-extension(open-extension(sum(free-ultrafilter-topology, product(poset-two-zeros, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness688 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact957, fact958, fact960, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact959, fact976, fact983, fact984, fact985, fact981, fact986, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises688 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  Core.mk_realises 4722736 (dec_false fact957) (dec_false fact958) (dec_false fact960) (dec_false fact964) (dec_true fact965) (dec_true fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact959) (dec_false fact976) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_false fact981) (dec_false fact986) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow688 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722736 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact988, realises688⟩
-- 10001100000010000001001: closed-extension(open-extension(sum(poset-two-zeros, free-ultrafilter-topology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness689 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact989, fact998, fact1000, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact999, fact1016, fact1019, fact1020, fact990, fact996, fact1021, fact1022⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises689 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  Core.mk_realises 4722737 (dec_true fact989) (dec_false fact998) (dec_false fact1000) (dec_false fact1004) (dec_true fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact999) (dec_false fact1016) (dec_false fact1019) (dec_false fact1020) (dec_true fact990) (dec_false fact996) (dec_false fact1021) (dec_true fact1022)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow689 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4722737 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))), inferInstance, fact1023, realises689⟩
-- 00000000000000000000101: closed-extension(sum(half-disc, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness741 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises741 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  Core.mk_realises 5242880 (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow741 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242880 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1047, realises741⟩
-- 10000000000000000000101: sum(half-disc, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness742 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1071⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises742 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  Core.mk_realises 5242881 (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1071)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow742 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1072, realises742⟩
-- 00001000000000000000101: closed-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness743 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises743 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  Core.mk_realises 5242896 (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_true fact1093) (dec_false fact1094) (dec_true fact1095)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow743 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242896 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1096, realises743⟩
-- 10001000000000000000101: closed-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness744 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises744 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  Core.mk_realises 5242897 (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_true fact1117) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow744 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1120, realises744⟩
-- 00001110000000000000101: sum(half-disc, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness745 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises745 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  Core.mk_realises 5242992 (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1127) (dec_true fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_true fact1144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow745 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1145, realises745⟩
-- 10001110000000000000101: product(half-disc, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness746 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1146, fact1147, fact1148, fact1149, fact1150, fact1152, fact1151, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises746 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  Core.mk_realises 5242993 (dec_true fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_true fact1150) (dec_true fact1152) (dec_true fact1151) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_true fact1166) (dec_false fact1167) (dec_true fact1168)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow746 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242993 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1169, realises746⟩
-- 11001110000000000000101: product(half-disc, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness747 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1170, fact1171, fact1172, fact1173, fact461, fact1175, fact1174, fact1176, fact1177, fact1178, fact1179, fact469, fact471, fact473, fact475, fact477, fact479, fact1180, fact1181, fact483, fact485, fact487, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises747 : Core.studyRow ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  Core.mk_realises 5242995 (dec_true fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_true fact461) (dec_true fact1175) (dec_true fact1174) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact469) (dec_false fact471) (dec_false fact473) (dec_false fact475) (dec_false fact477) (dec_false fact479) (dec_false fact1180) (dec_false fact1181) (dec_false fact483) (dec_true fact485) (dec_false fact487) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow747 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5242995 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact490, realises747⟩
-- 00000000000010000000101: closed-extension(open-extension(sum(half-disc, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness749 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1183, fact1185, fact1187, fact1191, fact1184, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1186, fact1202, fact1206, fact1207, fact1208, fact1209, fact1204, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises749 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  Core.mk_realises 5246976 (dec_false fact1183) (dec_false fact1185) (dec_false fact1187) (dec_false fact1191) (dec_false fact1184) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1186) (dec_false fact1202) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_false fact1204) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow749 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246976 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1211, realises749⟩
-- 10000000000010000000101: open-extension(sum(half-disc, product(closed-ray-omega-one, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness750 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises750 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  Core.mk_realises 5246977 (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow750 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246977 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1235, realises750⟩
-- 00001000000010000000101: closed-extension(open-extension(sum(product(half-disc, cantor-two-origins), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness751 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1236, fact1237, fact1239, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1238, fact1255, fact1259, fact1260, fact1261, fact1262, fact1257, fact1263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises751 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  Core.mk_realises 5246992 (dec_false fact1236) (dec_false fact1237) (dec_false fact1239) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1238) (dec_false fact1255) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_false fact1257) (dec_true fact1263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow751 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246992 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1264, realises751⟩
-- 10001000000010000000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness752 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1265, fact1283, fact1285, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1284, fact1300, fact1303, fact1304, fact1305, fact1306, fact1301, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises752 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  Core.mk_realises 5246993 (dec_true fact1265) (dec_false fact1283) (dec_false fact1285) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1284) (dec_false fact1300) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1301) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow752 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5246993 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1308, realises752⟩
-- 00001110000010000000101: open-extension(sum(half-disc, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness753 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises753 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  Core.mk_realises 5247088 (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow753 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247088 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1332, realises753⟩
-- 10001110000010000000101: open-extension(product(half-disc, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness754 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises754 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  Core.mk_realises 5247089 (dec_true fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_true fact1338) (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow754 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5247089 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1356, realises754⟩
-- 10001000000111000000101: closed-extension(sum(helly-space, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness771 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises771 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  Core.mk_realises 5257233 (dec_true fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_true fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow771 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257233 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1380, realises771⟩
-- 11001110000111000000101: product(helly-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness774 : (TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (CompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1381, fact1382, fact1383, fact1384, Shared01.fact692, fact1386, fact1385, fact1387, fact1388, fact1389, fact1390, Shared01.fact688, Shared01.fact673, Shared01.fact695, Shared01.fact683, Shared01.fact671, Shared01.fact696, fact1391, fact1392, Shared01.fact689, Shared01.fact694, Shared01.fact699, fact1393⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises774 : Core.studyRow ((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  Core.mk_realises 5257331 (dec_true fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true Shared01.fact692) (dec_true fact1386) (dec_true fact1385) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true Shared01.fact688) (dec_true Shared01.fact673) (dec_true Shared01.fact695) (dec_false Shared01.fact683) (dec_false Shared01.fact671) (dec_false Shared01.fact696) (dec_false fact1391) (dec_false fact1392) (dec_false Shared01.fact689) (dec_true Shared01.fact694) (dec_false Shared01.fact699) (dec_true fact1393)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow774 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257331 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Helly.Space) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared01.fact701, realises774⟩
-- 00000000000000010000101: closed-extension(sum(half-disc, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness810 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises810 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  Core.mk_realises 5275648 (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_false fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow810 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275648 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1417, realises810⟩
-- 10000000000000010000101: sum(half-disc, closed-ray-omega-one)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness811 : (TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises811 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)) = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  Core.mk_realises 5275649 (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow811 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275649 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)), inferInstance, fact1441, realises811⟩
-- 00001000000000010000101: closed-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness812 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises812 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  Core.mk_realises 5275664 (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_false fact1463) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow812 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275664 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1465, realises812⟩
-- 10001000000000010000101: closed-extension(sum(half-disc, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness813 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises813 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  Core.mk_realises 5275665 (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow813 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275665 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1489, realises813⟩
-- 00001110000000010000101: sum(half-disc, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness814 : (¬(TopologyByExample.TDSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises814 : Core.studyRow ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  Core.mk_realises 5275760 (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_false fact1511) (dec_true fact1512)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow814 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275760 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1513, realises814⟩
-- 10001110000000010000101: closed-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness815 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc))) := ⟨fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises815 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  Core.mk_realises 5275761 (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_true fact1536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow815 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.HalfDisc)), inferInstance, fact1537, realises815⟩
-- 11111110000000010000101: half-disc
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness816 : (TopologyByExample.TDSpace TopologyByExample.HalfDisc) ∧ (T1Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.KCSpace TopologyByExample.HalfDisc) ∧ (T2Space TopologyByExample.HalfDisc) ∧ (TopologyByExample.DSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.HalfDisc) ∧ (TopologyByExample.SoberSpace TopologyByExample.HalfDisc) ∧ (¬(AlexandrovDiscrete TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.HalfDisc)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(CompactSpace TopologyByExample.HalfDisc)) ∧ (¬(LocallyCompactSpace TopologyByExample.HalfDisc)) ∧ (¬(PrespectralSpace TopologyByExample.HalfDisc)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.HalfDisc) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.HalfDisc)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.HalfDisc)) ∧ (¬(Finite TopologyByExample.HalfDisc)) ∧ (¬(Countable TopologyByExample.HalfDisc)) ∧ (FirstCountableTopology TopologyByExample.HalfDisc) ∧ (¬(SecondCountableTopology TopologyByExample.HalfDisc)) ∧ (BaireSpace TopologyByExample.HalfDisc) := ⟨fact389, fact388, fact392, fact387, fact460, fact1126, fact404, fact382, fact390, fact398, fact402, fact405, fact408, fact401, fact397, fact651, fact413, fact396, fact416, fact420, fact422, fact427, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises816 : Core.studyRow (TopologyByExample.HalfDisc) = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  Core.mk_realises 5275775 (dec_true fact389) (dec_true fact388) (dec_true fact392) (dec_true fact387) (dec_true fact460) (dec_true fact1126) (dec_true fact404) (dec_false fact382) (dec_false fact390) (dec_false fact398) (dec_false fact402) (dec_false fact405) (dec_false fact408) (dec_false fact401) (dec_false fact397) (dec_true fact651) (dec_false fact413) (dec_false fact396) (dec_false fact416) (dec_false fact420) (dec_true fact422) (dec_false fact427) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow816 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5275775 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.HalfDisc), inferInstance, fact430, realises816⟩
-- 00000000000010010000101: closed-extension(open-extension(sum(half-disc, real-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness818 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact1538, fact1540, fact1542, fact1546, fact1539, fact1541, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1561, fact1562, fact1563, fact1564, fact1559, fact1565⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises818 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))) = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  Core.mk_realises 5279744 (dec_false fact1538) (dec_false fact1540) (dec_false fact1542) (dec_false fact1546) (dec_false fact1539) (dec_false fact1541) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_true fact1556) (dec_false fact1557) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1559) (dec_true fact1565)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow818 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279744 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.RealScottSpace)))), inferInstance, fact1566, realises818⟩
-- 10000000000010010000101: open-extension(sum(half-disc, closed-ray-omega-one))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness819 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne)))) := ⟨fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises819 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))) = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  Core.mk_realises 5279745 (dec_true fact1567) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_false fact1584) (dec_false fact1585) (dec_false fact1586) (dec_true fact1587) (dec_false fact1588) (dec_true fact1589)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow819 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (Topology.WithUpperSet TopologyByExample.OmegaOne))), inferInstance, fact1590, realises819⟩
-- 00001000000010010000101: closed-extension(open-extension(sum(half-disc, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness820 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1591, fact1592, fact1594, fact1598, fact1599, fact1593, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1614, fact1615, fact1616, fact1617, fact1612, fact1618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises820 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  Core.mk_realises 5279760 (dec_false fact1591) (dec_false fact1592) (dec_false fact1594) (dec_false fact1598) (dec_true fact1599) (dec_false fact1593) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_false fact1612) (dec_true fact1618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow820 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1619, realises820⟩
-- 10001000000010010000101: closed-extension(open-extension(sum(half-disc, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness821 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1620, fact1632, fact1634, fact1637, fact1638, fact1633, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1652, fact1653, fact1654, fact1655, fact1650, fact1656⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises821 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  Core.mk_realises 5279761 (dec_true fact1620) (dec_false fact1632) (dec_false fact1634) (dec_false fact1637) (dec_true fact1638) (dec_false fact1633) (dec_false fact1639) (dec_false fact1640) (dec_false fact1641) (dec_false fact1642) (dec_false fact1643) (dec_false fact1644) (dec_true fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_false fact1649) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_true fact1655) (dec_false fact1650) (dec_true fact1656)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow821 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279761 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1657, realises821⟩
-- 00001110000010010000101: open-extension(sum(half-disc, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness822 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises822 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  Core.mk_realises 5279856 (dec_false fact1658) (dec_false fact1659) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664) (dec_false fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_false fact1671) (dec_false fact1672) (dec_true fact1673) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_false fact1679) (dec_true fact1680)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow822 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279856 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.HalfDisc) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1681, realises822⟩
-- 10001110000010010000101: open-extension(half-disc)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness823 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc))) := ⟨fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises823 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)) = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  Core.mk_realises 5279857 (dec_true fact1682) (dec_false fact1683) (dec_false fact1684) (dec_false fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688) (dec_false fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_false fact1693) (dec_true fact1694) (dec_false fact1695) (dec_false fact1696) (dec_true fact1697) (dec_false fact1698) (dec_false fact1699) (dec_false fact1700) (dec_false fact1701) (dec_true fact1702) (dec_false fact1703) (dec_true fact1704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow823 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5279857 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.HalfDisc)), inferInstance, fact1705, realises823⟩
-- 11111110000111010000101: helly-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness843 : (TopologyByExample.TDSpace TopologyByExample.Helly.Space) ∧ (T1Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.KCSpace TopologyByExample.Helly.Space) ∧ (T2Space TopologyByExample.Helly.Space) ∧ (TopologyByExample.DSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Helly.Space) ∧ (TopologyByExample.SoberSpace TopologyByExample.Helly.Space) ∧ (¬(AlexandrovDiscrete TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Helly.Space)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space) ∧ (CompactSpace TopologyByExample.Helly.Space) ∧ (LocallyCompactSpace TopologyByExample.Helly.Space) ∧ (¬(PrespectralSpace TopologyByExample.Helly.Space)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Helly.Space) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Helly.Space)) ∧ (¬(Finite TopologyByExample.Helly.Space)) ∧ (¬(Countable TopologyByExample.Helly.Space)) ∧ (FirstCountableTopology TopologyByExample.Helly.Space) ∧ (¬(SecondCountableTopology TopologyByExample.Helly.Space)) ∧ (BaireSpace TopologyByExample.Helly.Space) := ⟨Shared03.fact986, Shared03.fact978, Shared03.fact994, Shared03.fact977, Shared03.fact1009, Shared02.fact238, Shared03.fact1017, Shared03.fact984, Shared03.fact1020, Shared03.fact988, Shared03.fact987, Shared03.fact1006, Shared03.fact992, Shared03.fact1005, Shared03.fact1001, Shared02.fact220, Shared03.fact1018, Shared03.fact1000, Shared03.fact1012, Shared03.fact982, Shared03.fact1014, Shared03.fact1011, Shared02.fact218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises843 : Core.studyRow (TopologyByExample.Helly.Space) = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  Core.mk_realises 5290111 (dec_true Shared03.fact986) (dec_true Shared03.fact978) (dec_true Shared03.fact994) (dec_true Shared03.fact977) (dec_true Shared03.fact1009) (dec_true Shared02.fact238) (dec_true Shared03.fact1017) (dec_false Shared03.fact984) (dec_false Shared03.fact1020) (dec_false Shared03.fact988) (dec_false Shared03.fact987) (dec_true Shared03.fact1006) (dec_true Shared03.fact992) (dec_true Shared03.fact1005) (dec_false Shared03.fact1001) (dec_true Shared02.fact220) (dec_false Shared03.fact1018) (dec_false Shared03.fact1000) (dec_false Shared03.fact1012) (dec_false Shared03.fact982) (dec_true Shared03.fact1014) (dec_false Shared03.fact1011) (dec_true Shared02.fact218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow843 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290111 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Helly.Space), inferInstance, Shared03.fact1025, realises843⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
