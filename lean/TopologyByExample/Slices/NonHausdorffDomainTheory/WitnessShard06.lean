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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
public import TopologyByExample.Theorems.LinesWithOrigins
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
Generated witness proof shard 06 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp21 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp29 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp55 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp57 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp63 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp66 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp69 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp10) :=
  propLogic61 _ _ _ Shared00.fact240 Shared00.fact396 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp10)) :=
  propLogic20 _ _ _ Shared00.fact385 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact255 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp10)) :=
  propLogic13 _ _ _ Shared00.fact259 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp10) :=
  propLogic61 _ _ _ Shared00.fact252 Shared00.fact380 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic5 _ _ Shared00.fact257 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp69)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic61 _ _ _ fact5 Shared00.fact399 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic20 _ _ _ Shared00.fact395 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ _ Shared00.fact236 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact256 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact235 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact241 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic20 _ _ _ Shared00.fact378 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact245 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic20 _ _ _ Shared00.fact388 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact234 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact242 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact253 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact260 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp10)) :=
  propLogic13 _ _ _ Shared00.fact254 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp10)) :=
  propLogic13 _ _ _ Shared00.fact251 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp10)) :=
  propLogic20 _ _ _ Shared00.fact382 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp10)) :=
  propLogic20 _ _ _ Shared00.fact394 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp10)) :=
  propLogic20 _ _ _ Shared00.fact372 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp10) :=
  propLogic61 _ _ _ Shared00.fact258 Shared00.fact397 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h56 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact25 h56
    exact h55
private theorem fact27 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp68) :=
  propLogic39 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp68) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp68)))
private theorem fact30 : TopologyByExample.TDSpace (sp51) :=
  propLogic18 _ _ _ Shared00.fact240 Shared03.fact564 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp21) :=
  propLogic19 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp69) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp69) := (by
    let I := Bool
    let h_nontrivial := h66
    let h_nonempty := h67
    exact (inferInstance))
  exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.NatUpperSpace := by
  have h69 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h69
private theorem fact34 : ¬(T1Space (sp51)) :=
  have _h68 : Nonempty (sp69) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact834 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp21)) :=
  propLogic14 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp51)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h75 : Nonempty (sp69) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ Shared00.fact255 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic14 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp51)))
private theorem fact38 : ¬(T2Space (sp51)) :=
  have _h81 : Nonempty (sp69) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact259 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp21)) :=
  propLogic14 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp51)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h87 : Nonempty (sp69) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact131 («conditional_rule.product-d-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic14 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp51)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h93 : Nonempty (sp69) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic43 _ _ _ _ _ Shared03.fact828 («conditional_rule.product-well-filtered-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic14 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp51)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h99 : Nonempty (sp69) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact829 («conditional_rule.product-sober» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic14 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp51)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp68)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp68)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp51)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic28 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp68)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic16 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp51)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp68) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic21 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp68)) :=
  propLogic51 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp68)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp68)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic16 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp51)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic28 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp68)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic16 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp51)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp68) :=
  propLogic102 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp68) :=
  propLogic3 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp68) :=
  propLogic5 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp68)))
private theorem fact68 : LocallyCompactSpace (sp68) :=
  propLogic18 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp68)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic6 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp68)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared00.fact249 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp51)))
private theorem fact72 : ¬(CompactSpace (sp51)) :=
  have _h147 : Nonempty (sp69) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact245 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp21)) :=
  propLogic14 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp51)))
private theorem fact74 : LocallyCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared00.fact248 Shared03.fact117 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp51)))
private theorem fact76 : ¬(PrespectralSpace (sp21)) :=
  propLogic16 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp51)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h159 : Nonempty (sp69) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic44 _ _ _ _ _ Shared00.fact242 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp51)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic21 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic16 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp51)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic16 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp51)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp68)) :=
  propLogic38 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp21)) :=
  propLogic16 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp51)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic10 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp68)) :=
  propLogic38 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp21)) :=
  propLogic16 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp51)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic64 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp68)) :=
  propLogic117 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp21)) :=
  propLogic16 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp51)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp68)) :=
  propLogic21 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp21)) :=
  propLogic16 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp51)))
private theorem fact101 : ¬(BaireSpace (sp51)) :=
  have _h201 : Nonempty (sp69) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic75 _ _ _ _ _ _ _ Shared03.fact524 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp21)) :=
  propLogic14 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp51)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp68) :=
  propLogic39 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp51) :=
  propLogic18 _ _ _ Shared00.fact258 Shared03.fact177 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp21) :=
  propLogic19 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp51)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic66 _ _ _ Shared03.fact701 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact108 : ¬(T1Space (sp18)) :=
  propLogic66 _ _ _ Shared03.fact704 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h220
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h219 : Nonempty (sp69) := condition32
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic56 _ _ _ Shared02.fact684 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic65 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact112 : ¬(T2Space (sp43)) :=
  have _h226 : Nonempty (sp69) := condition32
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared02.fact706 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(T2Space (sp18)) :=
  propLogic65 _ _ _ fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact114 : TopologyByExample.DSpace (sp43) :=
  propLogic17 _ _ _ Shared00.fact252 Shared02.fact678 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : TopologyByExample.DSpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact691 fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h236 : Nonempty (sp69) := condition32
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic78 _ _ _ _ _ Shared03.fact165 («conditional_rule.product-well-filtered-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic65 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h242 : Nonempty (sp69) := condition32
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared03.fact166 («conditional_rule.product-sober» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic65 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h248 : Nonempty (sp69) := condition32
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared02.fact26 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic65 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h254 : Nonempty (sp69) := condition32
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic78 _ _ _ _ _ Shared03.fact155 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic65 _ _ _ fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h260 : Nonempty (sp69) := condition32
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared03.fact78 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic65 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h266 : Nonempty (sp69) := condition32
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared03.fact77 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic65 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared00.fact249 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact687 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact130 : ¬(CompactSpace (sp43)) :=
  have _h276 : Nonempty (sp69) := condition32
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic16 _ _ _ Shared00.fact245 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(CompactSpace (sp18)) :=
  propLogic65 _ _ _ fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact132 : LocallyCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared00.fact248 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : LocallyCompactSpace (sp18) :=
  propLogic67 _ _ _ Shared03.fact676 fact132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact134 : ¬(PrespectralSpace (sp43)) :=
  have _h286 : Nonempty (sp69) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic16 _ _ _ Shared00.fact234 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(PrespectralSpace (sp18)) :=
  propLogic65 _ _ _ fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h292 : Nonempty (sp69) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic15 _ _ _ _ _ Shared00.fact242 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic65 _ _ _ fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h298 : Nonempty (sp69) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic16 _ _ _ Shared00.fact253 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic65 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h304 : Nonempty (sp69) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared02.fact710 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic65 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact142 : ¬(Finite (sp43)) :=
  have _h310 : Nonempty (sp69) := condition32
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic14 _ _ _ Shared02.fact680 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(Finite (sp18)) :=
  propLogic65 _ _ _ fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact144 : ¬(Countable (sp43)) :=
  have _h316 : Nonempty (sp69) := condition32
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic16 _ _ _ Shared00.fact251 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(Countable (sp18)) :=
  propLogic65 _ _ _ fact144 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact146 : ¬(FirstCountableTopology (sp43)) :=
  have _h322 : Nonempty (sp69) := condition32
  propLogic21 _ _ Shared03.fact139 («conditional_rule.product-first-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(FirstCountableTopology (sp18)) :=
  propLogic65 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact148 : ¬(SecondCountableTopology (sp43)) :=
  have _h327 : Nonempty (sp69) := condition32
  propLogic21 _ _ Shared03.fact160 («conditional_rule.product-second-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp18)) :=
  propLogic65 _ _ _ fact148 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact150 : ¬(BaireSpace (sp43)) :=
  have _h332 : Nonempty (sp69) := condition32
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic77 _ _ _ _ _ _ _ Shared02.fact663 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(BaireSpace (sp18)) :=
  propLogic65 _ _ _ fact150 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact152 : T0Space (sp43) :=
  propLogic17 _ _ _ Shared00.fact258 Shared03.fact176 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp18) :=
  propLogic67 _ _ _ Shared03.fact690 fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact154 : TopologyByExample.TDSpace (sp43) :=
  propLogic17 _ _ _ Shared00.fact240 Shared02.fact697 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : T1Space (sp43) :=
  propLogic17 _ _ _ Shared00.fact239 Shared03.fact175 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : T1Space TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.TDSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact27 fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T1Space (sp63) :=
  propLogic61 _ _ _ Shared03.fact23 fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact162 : TopologyByExample.KCSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact13 fact161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : T2Space (sp63) :=
  propLogic61 _ _ _ Shared03.fact12 fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : TopologyByExample.DSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact24 fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact29 fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact169 : TopologyByExample.SoberSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact21 fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ _ Shared03.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompactSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic61 _ _ _ Shared03.fact14 fact178 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact182 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic20 _ _ _ fact184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(Finite (sp63)) :=
  propLogic13 _ _ _ Shared03.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact188 : Countable (sp63) :=
  propLogic61 _ _ _ Shared03.fact3 fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp63)) :=
  propLogic13 _ _ _ Shared03.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ _ Shared03.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact192 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic37 _ _ _ _ fact187 fact157 fact191 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.KirchSpace := by
  have h412 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h412
private theorem fact194 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h413 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(BaireSpace (sp63)) :=
  propLogic20 _ _ _ fact194 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact196 : T0Space TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : T0Space (sp63) :=
  propLogic61 _ _ _ Shared03.fact10 fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : TopologyByExample.TDSpace (sp34) :=
  propLogic67 _ _ _ Shared02.fact300 Shared00.fact698 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : ¬(T1Space (sp34)) :=
  propLogic65 _ _ _ Shared00.fact701 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic65 _ _ _ Shared00.fact688 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(T2Space (sp34)) :=
  propLogic65 _ _ _ Shared00.fact703 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : TopologyByExample.DSpace (sp34) :=
  propLogic67 _ _ _ Shared02.fact309 Shared00.fact683 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic65 _ _ _ Shared00.fact704 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic65 _ _ _ Shared00.fact695 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic66 _ _ _ Shared02.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact313 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic67 _ _ _ Shared02.fact305 Shared00.fact679 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(CompactSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : LocallyCompactSpace (sp34) :=
  propLogic67 _ _ _ Shared02.fact304 Shared00.fact689 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(PrespectralSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic65 _ _ _ Shared00.fact672 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic66 _ _ _ Shared02.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact216 : ¬(Finite (sp34)) :=
  propLogic66 _ _ _ Shared02.fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact217 : ¬(Countable (sp34)) :=
  propLogic66 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact218 : FirstCountableTopology (sp34) :=
  propLogic67 _ _ _ Shared02.fact311 Shared00.fact686 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact219 : ¬(SecondCountableTopology (sp34)) :=
  propLogic66 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact220 : ¬(BaireSpace (sp34)) :=
  propLogic65 _ _ _ Shared00.fact669 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact221 : T0Space (sp34) :=
  propLogic67 _ _ _ Shared02.fact316 Shared00.fact699 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact222 : TopologyByExample.TDSpace (sp39) :=
  propLogic67 _ _ _ Shared02.fact300 Shared02.fact563 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : T1Space (sp39) :=
  propLogic67 _ _ _ Shared02.fact283 Shared02.fact566 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact554 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(T2Space (sp39)) :=
  propLogic65 _ _ _ Shared02.fact567 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : TopologyByExample.DSpace (sp39) :=
  propLogic67 _ _ _ Shared02.fact309 Shared02.fact549 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact568 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic66 _ _ _ Shared02.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact313 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic67 _ _ _ Shared02.fact305 Shared02.fact546 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(CompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : LocallyCompactSpace (sp39) :=
  propLogic67 _ _ _ Shared02.fact304 Shared02.fact555 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(PrespectralSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact538 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic66 _ _ _ Shared02.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(Finite (sp39)) :=
  propLogic66 _ _ _ Shared02.fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : ¬(Countable (sp39)) :=
  propLogic66 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : FirstCountableTopology (sp39) :=
  propLogic67 _ _ _ Shared02.fact311 Shared02.fact553 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(SecondCountableTopology (sp39)) :=
  propLogic66 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(BaireSpace (sp39)) :=
  propLogic65 _ _ _ Shared02.fact536 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : T0Space (sp39) :=
  propLogic67 _ _ _ Shared02.fact316 Shared02.fact565 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(T1Space (sp42)) :=
  propLogic65 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic65 _ _ _ Shared03.fact653 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(T2Space (sp42)) :=
  propLogic65 _ _ _ Shared03.fact666 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : TopologyByExample.DSpace (sp42) :=
  propLogic67 _ _ _ Shared02.fact309 Shared03.fact642 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic65 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic65 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic66 _ _ _ Shared02.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact313 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic67 _ _ _ Shared02.fact305 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(CompactSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : LocallyCompactSpace (sp42) :=
  propLogic67 _ _ _ Shared02.fact304 Shared03.fact654 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(PrespectralSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic67 _ _ _ Shared02.fact302 Shared03.fact630 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic66 _ _ _ Shared02.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : ¬(Finite (sp42)) :=
  propLogic66 _ _ _ Shared02.fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(Countable (sp42)) :=
  propLogic66 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : FirstCountableTopology (sp42) :=
  propLogic67 _ _ _ Shared02.fact311 Shared03.fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(SecondCountableTopology (sp42)) :=
  propLogic66 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(BaireSpace (sp42)) :=
  propLogic65 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : T0Space (sp42) :=
  propLogic67 _ _ _ Shared02.fact316 Shared03.fact662 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : TopologyByExample.TDSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact300 Shared00.fact363 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact271 : ¬(T1Space (sp47)) :=
  propLogic20 _ _ _ Shared00.fact366 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact272 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact356 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact273 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared00.fact367 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact274 : TopologyByExample.DSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact309 Shared00.fact348 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact275 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact368 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact276 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact277 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ _ Shared02.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact278 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact313 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact279 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact280 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact281 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact305 Shared00.fact346 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact282 : ¬(CompactSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact283 : LocallyCompactSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact304 Shared00.fact357 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact284 : ¬(PrespectralSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact285 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic61 _ _ _ Shared02.fact302 Shared00.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact287 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact288 : ¬(Finite (sp47)) :=
  propLogic13 _ _ _ Shared02.fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact289 : ¬(Countable (sp47)) :=
  propLogic13 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact290 : FirstCountableTopology (sp47) :=
  propLogic61 _ _ _ Shared02.fact311 Shared00.fact355 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact291 : ¬(SecondCountableTopology (sp47)) :=
  propLogic13 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact292 : ¬(BaireSpace (sp47)) :=
  propLogic20 _ _ _ Shared00.fact337 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact293 : T0Space (sp47) :=
  propLogic61 _ _ _ Shared02.fact316 Shared00.fact365 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact294 : TopologyByExample.TDSpace (sp67) :=
  propLogic19 _ _ _ Shared02.fact300 Shared03.fact655 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact295 : T1Space (sp67) :=
  propLogic19 _ _ _ Shared02.fact283 Shared03.fact615 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact296 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact297 : ¬(T2Space (sp67)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact298 : TopologyByExample.DSpace (sp67) :=
  propLogic19 _ _ _ Shared02.fact309 Shared03.fact616 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact299 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact300 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact301 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ Shared03.fact612 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact302 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact656 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact303 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact620 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact304 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact619 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact305 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared02.fact305 Shared03.fact638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact306 : ¬(CompactSpace (sp67)) :=
  propLogic16 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact307 : LocallyCompactSpace (sp67) :=
  propLogic19 _ _ _ Shared02.fact304 Shared03.fact637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact308 : ¬(PrespectralSpace (sp67)) :=
  propLogic16 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact309 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic19 _ _ _ Shared02.fact302 Shared01.fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact310 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic16 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact311 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact312 : ¬(Finite (sp67)) :=
  propLogic14 _ _ _ Shared03.fact645 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact313 : ¬(Countable (sp67)) :=
  propLogic16 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact314 : FirstCountableTopology (sp67) :=
  propLogic19 _ _ _ Shared02.fact311 Shared03.fact648 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact315 : ¬(SecondCountableTopology (sp67)) :=
  propLogic16 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact316 : ¬(BaireSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact625 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact317 : T0Space (sp67) :=
  propLogic19 _ _ _ Shared02.fact316 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact318 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1080 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition319 : Nonempty TopologyByExample.LongRay := by
  have h664 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h664
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition320 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := by
  have h665 : Nonempty TopologyByExample.LongRay := condition319
  let : Nonempty TopologyByExample.LongRay := h665
  have h663 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := inferInstance
  exact h663
private theorem fact321 : ¬(T1Space (sp37)) :=
  have _h666 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact322 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h669 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact323 : ¬(T2Space (sp37)) :=
  have _h672 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact324 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1071 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact325 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1082 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact326 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1078 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact327 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic2 _ _ Shared02.fact1058 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1076 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact329 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1059 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact330 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1062 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact331 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic4 _ _ Shared02.fact1069 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact332 : CompactSpace (sp37) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact333 : LocallyCompactSpace (sp37) :=
  propLogic4 _ _ Shared02.fact1074 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact334 : ¬(PrespectralSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1065 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact335 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic4 _ _ Shared02.fact1063 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1075 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h701 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact338 : ¬(Finite (sp37)) :=
  propLogic2 _ _ Shared02.fact1072 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact339 : ¬(Countable (sp37)) :=
  propLogic2 _ _ Shared02.fact1070 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact340 : FirstCountableTopology (sp37) :=
  propLogic4 _ _ Shared02.fact1073 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact341 : ¬(SecondCountableTopology (sp37)) :=
  propLogic2 _ _ Shared02.fact1077 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact342 : ¬(BaireSpace (sp37)) :=
  propLogic2 _ _ Shared02.fact1061 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact343 : T0Space (sp37) :=
  propLogic4 _ _ Shared02.fact1081 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact344 : TopologyByExample.TDSpace (sp48) :=
  propLogic4 _ _ fact294 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition345 : Nonempty (sp67) := by
  have h719 : Nonempty TopologyByExample.LongRay := condition319
  let : Nonempty TopologyByExample.LongRay := h719
  have h718 : Nonempty (sp67) := inferInstance
  exact h718
private theorem fact346 : ¬(T1Space (sp48)) :=
  have _h720 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact347 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h723 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact348 : ¬(T2Space (sp48)) :=
  have _h726 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact349 : TopologyByExample.DSpace (sp48) :=
  propLogic4 _ _ fact298 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact350 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic2 _ _ fact299 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact351 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic2 _ _ fact300 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact352 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic2 _ _ fact301 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact353 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic2 _ _ fact302 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact354 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic2 _ _ fact303 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact355 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic2 _ _ fact304 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact356 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic4 _ _ fact305 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact357 : CompactSpace (sp48) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact358 : LocallyCompactSpace (sp48) :=
  propLogic4 _ _ fact307 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact359 : ¬(PrespectralSpace (sp48)) :=
  propLogic2 _ _ fact308 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact360 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic4 _ _ fact309 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact361 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic2 _ _ fact310 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact362 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h755 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact363 : ¬(Finite (sp48)) :=
  propLogic2 _ _ fact312 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact364 : ¬(Countable (sp48)) :=
  propLogic2 _ _ fact313 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact365 : FirstCountableTopology (sp48) :=
  propLogic4 _ _ fact314 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact366 : ¬(SecondCountableTopology (sp48)) :=
  propLogic2 _ _ fact315 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact367 : ¬(BaireSpace (sp48)) :=
  propLogic2 _ _ fact316 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact368 : T0Space (sp48) :=
  propLogic4 _ _ fact317 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact369 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h770 : Nonempty (sp69) := condition32
  have _h771 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact236 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h774 : Nonempty (sp69) := condition32
  have _h775 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic22 _ _ _ _ _ Shared00.fact256 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h778 : Nonempty (sp69) := condition32
  have _h779 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact235 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h782 : Nonempty (sp69) := condition32
  have _h783 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact241 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(PrespectralSpace (sp51)) :=
  have _h786 : Nonempty (sp69) := condition32
  have _h787 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact234 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h790 : Nonempty (sp69) := condition32
  have _h791 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact253 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h794 : Nonempty (sp69) := condition32
  have _h795 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact260 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : ¬(Finite (sp51)) :=
  have _h798 : Nonempty (sp69) := condition32
  have _h799 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact254 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : ¬(Countable (sp51)) :=
  have _h802 : Nonempty (sp69) := condition32
  have _h803 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared00.fact251 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : FirstCountableTopology (sp69) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact379 : FirstCountableTopology (sp51) :=
  propLogic18 _ _ _ fact378 Shared03.fact551 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : SecondCountableTopology (sp69) :=
  have h810 : Finite Bool := inferInstance
  let : Finite Bool := h810
  have h811 : Countable Bool := (by
    let I := Bool
    let h_finite := h810
    exact (inferInstance))
  let : Countable Bool := h811
  (by
    let I := Bool
    let h_finite := h810
    let h_countable := h811
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact381 : SecondCountableTopology (sp51) :=
  propLogic18 _ _ _ fact380 Shared03.fact826 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : ¬(T1Space (sp29)) :=
  propLogic65 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact255 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : ¬(T2Space (sp29)) :=
  propLogic66 _ _ _ Shared00.fact259 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : TopologyByExample.DSpace (sp29) :=
  propLogic67 _ _ _ Shared00.fact252 Shared03.fact642 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact387 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic65 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact388 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic65 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact389 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic66 _ _ _ Shared00.fact236 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact390 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact256 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact391 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact235 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact392 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact241 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic67 _ _ _ Shared00.fact249 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(CompactSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact245 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : LocallyCompactSpace (sp29) :=
  propLogic67 _ _ _ Shared00.fact248 Shared03.fact654 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact396 : ¬(PrespectralSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact234 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact242 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact253 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic66 _ _ _ Shared00.fact260 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(Finite (sp29)) :=
  propLogic66 _ _ _ Shared00.fact254 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(Countable (sp29)) :=
  propLogic66 _ _ _ Shared00.fact251 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : FirstCountableTopology (sp29) :=
  propLogic67 _ _ _ fact378 Shared03.fact651 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : SecondCountableTopology (sp29) :=
  propLogic67 _ _ _ fact380 Shared03.fact658 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(BaireSpace (sp29)) :=
  propLogic65 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : T0Space (sp29) :=
  propLogic67 _ _ _ Shared00.fact258 Shared03.fact662 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact407 : ¬(T1Space (sp5)) :=
  propLogic66 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact408 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact409 : ¬(T2Space (sp5)) :=
  propLogic66 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact410 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact411 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic65 _ _ _ fact410 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact412 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact580 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact413 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic65 _ _ _ fact412 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact414 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact574 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic65 _ _ _ fact414 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact416 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic66 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact417 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact572 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic65 _ _ _ fact417 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact550 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic65 _ _ _ fact419 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact421 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact552 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact422 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic65 _ _ _ fact421 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact423 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact112 Shared01.fact557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact424 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact109 fact423 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact425 : ¬(CompactSpace (sp24)) :=
  propLogic66 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact426 : ¬(CompactSpace (sp5)) :=
  propLogic65 _ _ _ fact425 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact427 : LocallyCompactSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact111 Shared01.fact568 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact428 : LocallyCompactSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact108 fact427 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact429 : PrespectralSpace (sp24) :=
  propLogic67 _ _ _ Shared03.fact921 Shared01.fact556 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : PrespectralSpace (sp5) :=
  propLogic67 _ _ _ Shared03.fact635 fact429 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact431 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact553 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic65 _ _ _ fact431 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact433 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic66 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic65 _ _ _ fact433 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact435 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic66 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact436 : ¬(Finite (sp5)) :=
  propLogic66 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact437 : ¬(Countable (sp24)) :=
  propLogic65 _ _ _ Shared01.fact559 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact438 : ¬(Countable (sp5)) :=
  propLogic65 _ _ _ fact437 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact439 : FirstCountableTopology (sp24) :=
  propLogic67 _ _ _ Shared03.fact927 Shared01.fact565 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact440 : FirstCountableTopology (sp5) :=
  propLogic67 _ _ _ Shared03.fact650 fact439 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact441 : SecondCountableTopology (sp24) :=
  propLogic67 _ _ _ Shared03.fact942 Shared01.fact573 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact442 : SecondCountableTopology (sp5) :=
  propLogic67 _ _ _ Shared03.fact649 fact441 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact443 : ¬(BaireSpace (sp24)) :=
  propLogic65 _ _ _ Shared01.fact551 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact444 : ¬(BaireSpace (sp5)) :=
  propLogic65 _ _ _ fact443 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact445 : T0Space (sp24) :=
  propLogic67 _ _ _ Shared03.fact174 Shared01.fact576 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact446 : T0Space (sp5) :=
  propLogic67 _ _ _ Shared03.fact72 fact445 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact447 : TopologyByExample.TDSpace (sp24) :=
  propLogic67 _ _ _ Shared02.fact276 Shared01.fact575 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact448 : ¬(T1Space (sp24)) :=
  propLogic66 _ _ _ Shared03.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic66 _ _ _ Shared03.fact933 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact450 : ¬(T2Space (sp24)) :=
  propLogic66 _ _ _ Shared03.fact954 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic65 _ _ _ Shared01.fact547 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic66 _ _ _ Shared03.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(Finite (sp24)) :=
  propLogic66 _ _ _ Shared03.fact925 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact454 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact455 : ¬(T1Space (sp8)) :=
  propLogic13 _ _ _ Shared03.fact664 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact456 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact653 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact457 : ¬(T2Space (sp8)) :=
  propLogic13 _ _ _ Shared03.fact666 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact458 : TopologyByExample.DSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact938 Shared03.fact740 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact459 : TopologyByExample.DSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact642 fact458 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact462 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact657 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact465 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact627 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact466 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact112 Shared03.fact736 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact467 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact639 fact466 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition468 : Nonempty TopologyByExample.KhalimskyLine := by
  have h987 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h987
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition469 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h989 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h989
private theorem fact470 : ¬(CompactSpace (sp50)) :=
  have _h988 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h990 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact471 : ¬(CompactSpace (sp8)) :=
  propLogic20 _ _ _ fact470 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact472 : LocallyCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact111 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact473 : LocallyCompactSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact654 fact472 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact474 : PrespectralSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact921 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact475 : PrespectralSpace (sp8) :=
  propLogic61 _ _ _ Shared03.fact636 fact474 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact476 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1003 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h1004 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic58 _ _ _ _ _ Shared03.fact721 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact477 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic20 _ _ _ fact476 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1009 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h1010 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared03.fact743 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact479 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic20 _ _ _ fact478 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact480 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact670 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact481 : ¬(Finite (sp8)) :=
  propLogic13 _ _ _ Shared03.fact646 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact482 : ¬(Countable (sp50)) :=
  have _h1019 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h1020 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact483 : ¬(Countable (sp8)) :=
  propLogic20 _ _ _ fact482 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact484 : FirstCountableTopology (sp50) :=
  propLogic17 _ _ _ Shared03.fact927 Shared02.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact485 : FirstCountableTopology (sp8) :=
  propLogic61 _ _ _ Shared03.fact651 fact484 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact486 : SecondCountableTopology (sp50) :=
  propLogic17 _ _ _ Shared03.fact942 Shared02.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact487 : SecondCountableTopology (sp8) :=
  propLogic61 _ _ _ Shared03.fact658 fact486 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact488 : ¬(BaireSpace (sp8)) :=
  propLogic13 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact489 : T0Space (sp50) :=
  propLogic17 _ _ _ Shared03.fact174 Shared03.fact746 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : T0Space (sp8) :=
  propLogic61 _ _ _ Shared03.fact662 fact489 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact491 : TopologyByExample.TDSpace (sp32) :=
  propLogic67 _ _ _ Shared02.fact276 Shared02.fact563 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact492 : ¬(T1Space (sp32)) :=
  propLogic66 _ _ _ Shared03.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact493 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact933 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact494 : ¬(T2Space (sp32)) :=
  propLogic66 _ _ _ Shared03.fact954 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact495 : TopologyByExample.DSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact938 Shared02.fact549 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact496 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact568 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact497 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact561 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact498 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic65 _ _ _ Shared02.fact529 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact499 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact557 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact500 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact530 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact501 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact537 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact502 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact112 Shared02.fact546 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact503 : ¬(CompactSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact504 : LocallyCompactSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact111 Shared02.fact555 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact505 : PrespectralSpace (sp32) :=
  propLogic67 _ _ _ Shared03.fact921 Shared02.fact543 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact506 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact538 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact507 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact508 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic66 _ _ _ Shared03.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact509 : ¬(Finite (sp32)) :=
  propLogic66 _ _ _ Shared03.fact925 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact510 : ¬(Countable (sp32)) :=
  propLogic65 _ _ _ Shared02.fact547 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : FirstCountableTopology (sp32) :=
  propLogic67 _ _ _ Shared03.fact927 Shared02.fact553 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : SecondCountableTopology (sp32) :=
  propLogic67 _ _ _ Shared03.fact942 Shared02.fact558 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(BaireSpace (sp32)) :=
  propLogic65 _ _ _ Shared02.fact536 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : T0Space (sp32) :=
  propLogic67 _ _ _ Shared03.fact174 Shared02.fact565 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : TopologyByExample.TDSpace (sp61) :=
  propLogic61 _ _ _ Shared01.fact359 Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact516 : ¬(T1Space (sp61)) :=
  propLogic20 _ _ _ Shared03.fact834 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact517 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic20 _ _ _ Shared03.fact819 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact518 : ¬(T2Space (sp61)) :=
  propLogic20 _ _ _ Shared03.fact836 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact519 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic20 _ _ _ Shared03.fact131 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact520 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic20 _ _ _ Shared03.fact828 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact521 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic20 _ _ _ Shared03.fact829 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact522 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic13 _ _ _ Shared01.fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact523 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact525 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact337 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact526 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact349 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact527 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact528 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact529 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact530 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic61 _ _ _ Shared01.fact341 Shared03.fact1092 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact532 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic13 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact533 : ¬(Finite (sp61)) :=
  propLogic13 _ _ _ Shared01.fact355 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact534 : ¬(Countable (sp61)) :=
  propLogic13 _ _ _ Shared01.fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : FirstCountableTopology (sp61) :=
  propLogic61 _ _ _ Shared01.fact357 Shared03.fact551 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : SecondCountableTopology (sp61) :=
  propLogic61 _ _ _ Shared01.fact356 Shared03.fact826 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(BaireSpace (sp61)) :=
  propLogic20 _ _ _ Shared03.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : T0Space (sp61) :=
  propLogic61 _ _ _ Shared01.fact361 Shared03.fact177 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : TopologyByExample.TDSpace (sp36) :=
  propLogic4 _ _ fact515 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition540 : Nonempty (sp61) := by
  have h1137 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h1137
  have h1136 : Nonempty (sp61) := inferInstance
  exact h1136
private theorem fact541 : ¬(T1Space (sp36)) :=
  have _h1138 : Nonempty (sp61) := condition540
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1141 : Nonempty (sp61) := condition540
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact543 : ¬(T2Space (sp36)) :=
  have _h1144 : Nonempty (sp61) := condition540
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact544 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic2 _ _ fact519 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic2 _ _ fact520 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic2 _ _ fact521 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic2 _ _ fact522 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic2 _ _ fact523 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic2 _ _ fact524 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic2 _ _ fact525 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic2 _ _ fact526 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact552 : CompactSpace (sp36) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact553 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic2 _ _ fact528 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact554 : ¬(PrespectralSpace (sp36)) :=
  propLogic2 _ _ fact529 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic4 _ _ fact530 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic2 _ _ fact531 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1173 : Nonempty (sp61) := condition540
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact558 : ¬(Finite (sp36)) :=
  propLogic2 _ _ fact533 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact559 : ¬(Countable (sp36)) :=
  propLogic2 _ _ fact534 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact560 : FirstCountableTopology (sp36) :=
  propLogic4 _ _ fact535 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact561 : SecondCountableTopology (sp36) :=
  propLogic4 _ _ fact536 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact562 : ¬(BaireSpace (sp36)) :=
  propLogic2 _ _ fact537 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact563 : T0Space (sp36) :=
  propLogic4 _ _ fact538 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact564 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact565 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1190 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic10 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact566 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic64 _ _ _ fact564 fact565 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact567 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact157 fact566 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic28 _ _ _ fact158 fact567 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact569 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact156 fact182 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact570 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact571 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact572 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact573 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact168 fact570 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact574 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact575 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact574 fact156 fact182 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact576 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact577 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ fact576 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact579 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact191 fact565 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact580 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic8 _ _ _ fact196 fact579 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact581 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic32 _ _ _ fact187 fact574 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact582 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact583 : ¬(T1Space (sp13)) :=
  propLogic66 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact585 : ¬(T2Space (sp13)) :=
  propLogic66 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact595 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic65 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact608 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic65 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic65 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic66 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact600 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic65 _ _ _ fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact578 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic65 _ _ _ fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact580 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic65 _ _ _ fact597 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic67 _ _ _ Shared03.fact112 Shared02.fact591 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared03.fact109 fact599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact601 : ¬(CompactSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact602 : ¬(CompactSpace (sp13)) :=
  propLogic65 _ _ _ fact601 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact603 : LocallyCompactSpace (sp40) :=
  propLogic67 _ _ _ Shared03.fact111 Shared02.fact598 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact604 : LocallyCompactSpace (sp13) :=
  propLogic67 _ _ _ Shared03.fact108 fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact605 : PrespectralSpace (sp40) :=
  propLogic67 _ _ _ Shared03.fact921 Shared02.fact587 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact606 : PrespectralSpace (sp13) :=
  propLogic67 _ _ _ Shared03.fact635 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact607 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic67 _ _ _ Shared03.fact92 Shared02.fact583 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact608 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic67 _ _ _ Shared03.fact91 fact607 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic65 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic66 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact612 : ¬(Finite (sp13)) :=
  propLogic66 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact613 : Countable (sp40) :=
  propLogic67 _ _ _ Shared03.fact124 Shared02.fact593 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : Countable (sp13) :=
  propLogic67 _ _ _ Shared03.fact123 fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact615 : FirstCountableTopology (sp40) :=
  propLogic67 _ _ _ Shared03.fact927 Shared02.fact597 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : FirstCountableTopology (sp13) :=
  propLogic67 _ _ _ Shared03.fact650 fact615 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact617 : SecondCountableTopology (sp40) :=
  propLogic67 _ _ _ Shared03.fact942 Shared02.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : SecondCountableTopology (sp13) :=
  propLogic67 _ _ _ Shared03.fact649 fact617 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact619 : ¬(BaireSpace (sp40)) :=
  propLogic65 _ _ _ Shared02.fact579 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : ¬(BaireSpace (sp13)) :=
  propLogic65 _ _ _ fact619 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact621 : T0Space (sp40) :=
  propLogic67 _ _ _ Shared03.fact174 Shared02.fact607 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : T0Space (sp13) :=
  propLogic67 _ _ _ Shared03.fact72 fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact623 : TopologyByExample.TDSpace (sp40) :=
  propLogic67 _ _ _ Shared02.fact276 Shared02.fact606 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(T1Space (sp40)) :=
  propLogic66 _ _ _ Shared03.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact933 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(T2Space (sp40)) :=
  propLogic66 _ _ _ Shared03.fact954 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic65 _ _ _ Shared02.fact575 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(Finite (sp40)) :=
  propLogic66 _ _ _ Shared03.fact925 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : ¬(T1Space (sp38)) :=
  propLogic66 _ _ _ Shared03.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact933 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(T2Space (sp38)) :=
  propLogic66 _ _ _ Shared03.fact954 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : TopologyByExample.DSpace (sp38) :=
  propLogic67 _ _ _ Shared03.fact938 Shared03.fact642 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact667 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact659 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic65 _ _ _ Shared03.fact614 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact657 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact621 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact627 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic67 _ _ _ Shared03.fact112 Shared03.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : ¬(CompactSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : LocallyCompactSpace (sp38) :=
  propLogic67 _ _ _ Shared03.fact111 Shared03.fact654 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : PrespectralSpace (sp38) :=
  propLogic67 _ _ _ Shared03.fact921 Shared03.fact636 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic67 _ _ _ Shared03.fact92 Shared03.fact630 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic66 _ _ _ Shared03.fact932 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(Finite (sp38)) :=
  propLogic66 _ _ _ Shared03.fact925 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : Countable (sp38) :=
  propLogic67 _ _ _ Shared03.fact124 Shared03.fact640 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : FirstCountableTopology (sp38) :=
  propLogic67 _ _ _ Shared03.fact927 Shared03.fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : SecondCountableTopology (sp38) :=
  propLogic67 _ _ _ Shared03.fact942 Shared03.fact658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(BaireSpace (sp38)) :=
  propLogic65 _ _ _ Shared03.fact626 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : T0Space (sp38) :=
  propLogic67 _ _ _ Shared03.fact174 Shared03.fact662 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : TopologyByExample.TDSpace (sp66) :=
  propLogic19 _ _ _ Shared02.fact276 Shared03.fact655 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(T1Space (sp66)) :=
  propLogic16 _ _ _ Shared03.fact949 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact652 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(T2Space (sp66)) :=
  propLogic14 _ _ _ Shared03.fact665 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : TopologyByExample.DSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact938 Shared03.fact616 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic14 _ _ _ Shared03.fact612 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact656 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact620 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact619 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact112 Shared03.fact638 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : ¬(CompactSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : LocallyCompactSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact111 Shared03.fact637 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : PrespectralSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact921 Shared03.fact634 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic19 _ _ _ Shared03.fact92 Shared01.fact243 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic16 _ _ _ Shared03.fact151 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact669 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : ¬(Finite (sp66)) :=
  propLogic14 _ _ _ Shared03.fact645 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : Countable (sp66) :=
  propLogic19 _ _ _ Shared03.fact124 Shared03.fact622 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : FirstCountableTopology (sp66) :=
  propLogic19 _ _ _ Shared03.fact927 Shared03.fact648 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : SecondCountableTopology (sp66) :=
  propLogic19 _ _ _ Shared03.fact942 Shared03.fact647 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(BaireSpace (sp66)) :=
  propLogic14 _ _ _ Shared03.fact625 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : T0Space (sp66) :=
  propLogic19 _ _ _ Shared03.fact174 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact679 : ¬(T1Space (sp26)) :=
  propLogic66 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic66 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact681 : ¬(T2Space (sp26)) :=
  propLogic66 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact682 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact924 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact956 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact944 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact685 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic66 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact686 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic67 _ _ _ Shared02.fact329 Shared03.fact941 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact687 : TopologyByExample.BSpace (sp58) :=
  propLogic61 _ _ _ Shared03.fact920 Shared03.fact522 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : TopologyByExample.BSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact106 fact687 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact689 : TopologyByExample.CSpace (sp58) :=
  propLogic61 _ _ _ Shared03.fact937 Shared03.fact528 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : TopologyByExample.CSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact107 fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact691 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact109 Shared03.fact923 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact692 : ¬(CompactSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact919 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact693 : LocallyCompactSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact108 Shared03.fact935 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact694 : PrespectralSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact635 Shared03.fact922 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic61 _ _ _ Shared03.fact92 Shared03.fact1092 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic67 _ _ _ Shared03.fact91 fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact936 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact698 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic66 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact699 : ¬(Finite (sp26)) :=
  propLogic66 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact700 : Countable (sp58) :=
  propLogic61 _ _ _ Shared03.fact124 Shared03.fact126 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact701 : Countable (sp26) :=
  propLogic67 _ _ _ Shared03.fact123 fact700 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact702 : FirstCountableTopology (sp26) :=
  propLogic67 _ _ _ Shared03.fact650 Shared03.fact928 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact703 : SecondCountableTopology (sp26) :=
  propLogic67 _ _ _ Shared03.fact649 Shared03.fact943 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact704 : ¬(BaireSpace (sp26)) :=
  propLogic65 _ _ _ Shared03.fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact705 : T0Space (sp26) :=
  propLogic67 _ _ _ Shared03.fact72 Shared03.fact945 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact706 : TopologyByExample.TDSpace (sp58) :=
  propLogic61 _ _ _ Shared02.fact276 Shared03.fact564 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : AlexandrovDiscrete (sp58) :=
  propLogic61 _ _ _ Shared03.fact110 Shared03.fact116 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact708 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic2 _ _ fact630 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition709 : Nonempty (sp38) := by
  have h1476 : Nonempty TopologyByExample.KhalimskyLine := condition468
  let : Nonempty TopologyByExample.KhalimskyLine := h1476
  have h1475 : Nonempty (sp38) := inferInstance
  exact h1475
private theorem fact710 : ¬(T1Space (sp16)) :=
  have _h1477 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1480 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact712 : ¬(T2Space (sp16)) :=
  have _h1483 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact713 : TopologyByExample.DSpace (sp16) :=
  propLogic4 _ _ fact634 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic2 _ _ fact635 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic2 _ _ fact636 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact716 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic2 _ _ fact637 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact717 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic2 _ _ fact638 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic2 _ _ fact639 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact719 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic2 _ _ fact640 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic4 _ _ fact641 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact721 : CompactSpace (sp16) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact722 : LocallyCompactSpace (sp16) :=
  propLogic4 _ _ fact643 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact723 : PrespectralSpace (sp16) :=
  propLogic4 _ _ fact644 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact724 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic4 _ _ fact645 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic2 _ _ fact646 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1512 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact727 : ¬(Finite (sp16)) :=
  propLogic2 _ _ fact648 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact728 : Countable (sp16) :=
  propLogic4 _ _ fact649 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact729 : FirstCountableTopology (sp16) :=
  propLogic4 _ _ fact650 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact730 : SecondCountableTopology (sp16) :=
  propLogic4 _ _ fact651 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact731 : ¬(BaireSpace (sp16)) :=
  propLogic2 _ _ fact652 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact732 : T0Space (sp16) :=
  propLogic4 _ _ fact653 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact733 : TopologyByExample.TDSpace (sp44) :=
  propLogic4 _ _ fact654 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition734 : Nonempty (sp66) := by
  have h1530 : Nonempty TopologyByExample.KhalimskyLine := condition468
  let : Nonempty TopologyByExample.KhalimskyLine := h1530
  have h1529 : Nonempty (sp66) := inferInstance
  exact h1529
private theorem fact735 : ¬(T1Space (sp44)) :=
  have _h1531 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1534 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact737 : ¬(T2Space (sp44)) :=
  have _h1537 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact738 : TopologyByExample.DSpace (sp44) :=
  propLogic4 _ _ fact658 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic2 _ _ fact659 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic2 _ _ fact660 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic2 _ _ fact661 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic2 _ _ fact662 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic2 _ _ fact663 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic2 _ _ fact664 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact745 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic4 _ _ fact665 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact746 : CompactSpace (sp44) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact747 : LocallyCompactSpace (sp44) :=
  propLogic4 _ _ fact667 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact748 : PrespectralSpace (sp44) :=
  propLogic4 _ _ fact668 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact749 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic4 _ _ fact669 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic2 _ _ fact670 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1566 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact752 : ¬(Finite (sp44)) :=
  propLogic2 _ _ fact672 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact753 : Countable (sp44) :=
  propLogic4 _ _ fact673 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact754 : FirstCountableTopology (sp44) :=
  propLogic4 _ _ fact674 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact755 : SecondCountableTopology (sp44) :=
  propLogic4 _ _ fact675 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact756 : ¬(BaireSpace (sp44)) :=
  propLogic2 _ _ fact676 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact757 : T0Space (sp44) :=
  propLogic4 _ _ fact677 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic2 _ _ fact678 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition759 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1584 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1584
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition760 : Nonempty (sp26) := by
  have h1585 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h1585
  have h1583 : Nonempty (sp26) := inferInstance
  exact h1583
private theorem fact761 : ¬(T1Space (sp7)) :=
  have _h1586 : Nonempty (sp26) := condition760
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact762 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1589 : Nonempty (sp26) := condition760
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact763 : ¬(T2Space (sp7)) :=
  have _h1592 : Nonempty (sp26) := condition760
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact764 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic2 _ _ fact682 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact765 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic2 _ _ fact683 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact766 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic2 _ _ fact684 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact767 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic2 _ _ fact685 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact768 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic4 _ _ fact686 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact769 : TopologyByExample.BSpace (sp7) :=
  propLogic4 _ _ fact688 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact770 : TopologyByExample.CSpace (sp7) :=
  propLogic4 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact771 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic4 _ _ fact691 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact772 : CompactSpace (sp7) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact773 : LocallyCompactSpace (sp7) :=
  propLogic4 _ _ fact693 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact774 : PrespectralSpace (sp7) :=
  propLogic4 _ _ fact694 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact775 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic4 _ _ fact696 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact776 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic2 _ _ fact697 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact777 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1621 : Nonempty (sp26) := condition760
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact778 : ¬(Finite (sp7)) :=
  propLogic2 _ _ fact699 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact779 : Countable (sp7) :=
  propLogic4 _ _ fact701 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact780 : FirstCountableTopology (sp7) :=
  propLogic4 _ _ fact702 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact781 : SecondCountableTopology (sp7) :=
  propLogic4 _ _ fact703 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact782 : ¬(BaireSpace (sp7)) :=
  propLogic2 _ _ fact704 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact783 : T0Space (sp7) :=
  propLogic4 _ _ fact705 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact784 : TopologyByExample.TDSpace (sp30) :=
  propLogic4 _ _ fact706 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition785 : Nonempty (sp58) := by
  have h1639 : Nonempty TopologyByExample.KhalimskyLine := condition468
  let : Nonempty TopologyByExample.KhalimskyLine := h1639
  have h1638 : Nonempty (sp58) := inferInstance
  exact h1638
private theorem fact786 : ¬(T1Space (sp30)) :=
  have _h1640 : Nonempty (sp58) := condition785
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact787 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1643 : Nonempty (sp58) := condition785
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact788 : ¬(T2Space (sp30)) :=
  have _h1646 : Nonempty (sp58) := condition785
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact789 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic2 _ _ Shared03.fact924 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact790 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic2 _ _ Shared03.fact956 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact791 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic2 _ _ Shared03.fact944 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact792 : AlexandrovDiscrete (sp30) :=
  propLogic4 _ _ fact707 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact793 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic4 _ _ Shared03.fact941 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact794 : TopologyByExample.BSpace (sp30) :=
  propLogic4 _ _ fact687 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact795 : TopologyByExample.CSpace (sp30) :=
  propLogic4 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact796 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic4 _ _ Shared03.fact923 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact797 : CompactSpace (sp30) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact798 : LocallyCompactSpace (sp30) :=
  propLogic4 _ _ Shared03.fact935 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact799 : PrespectralSpace (sp30) :=
  propLogic4 _ _ Shared03.fact922 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact800 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic4 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact801 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic2 _ _ Shared03.fact936 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact802 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1675 : Nonempty (sp58) := condition785
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact803 : ¬(Finite (sp30)) :=
  propLogic2 _ _ Shared03.fact926 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact804 : Countable (sp30) :=
  propLogic4 _ _ fact700 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact805 : FirstCountableTopology (sp30) :=
  propLogic4 _ _ Shared03.fact928 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact806 : SecondCountableTopology (sp30) :=
  propLogic4 _ _ Shared03.fact943 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact807 : ¬(BaireSpace (sp30)) :=
  propLogic2 _ _ Shared03.fact918 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact808 : T0Space (sp30) :=
  propLogic4 _ _ Shared03.fact945 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact809 : TopologyByExample.TDSpace (sp4) :=
  propLogic4 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition810 : Nonempty (sp68) := by
  have h1693 : Nonempty (sp68) := inferInstance
  exact h1693
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition811 : Nonempty (sp21) := by
  have h1694 : Nonempty (sp68) := condition810
  let : Nonempty (sp68) := h1694
  have h1692 : Nonempty (sp21) := inferInstance
  exact h1692
private theorem fact812 : ¬(T1Space (sp4)) :=
  have _h1695 : Nonempty (sp21) := condition811
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact813 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1698 : Nonempty (sp21) := condition811
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact814 : ¬(T2Space (sp4)) :=
  have _h1701 : Nonempty (sp21) := condition811
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact815 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic2 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact816 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic2 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact817 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic2 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact818 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic1 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact819 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic23 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact820 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic2 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact821 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic2 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact822 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic4 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact823 : ¬(CompactSpace (sp4)) :=
  propLogic2 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact824 : LocallyCompactSpace (sp4) :=
  propLogic4 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact825 : ¬(PrespectralSpace (sp4)) :=
  propLogic2 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact826 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic2 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact827 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic2 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact828 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1730 : Nonempty (sp21) := condition811
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact829 : ¬(Finite (sp4)) :=
  propLogic2 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact830 : ¬(Countable (sp4)) :=
  propLogic2 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact831 : ¬(FirstCountableTopology (sp4)) :=
  propLogic2 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact832 : ¬(SecondCountableTopology (sp4)) :=
  propLogic2 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact833 : BaireSpace (sp4) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact834 : T0Space (sp4) :=
  propLogic4 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact835 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic2 _ _ fact107 («conditional_rule.closed-extension-t-d» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition836 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1748 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1748
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition837 : Nonempty (sp18) := by
  have h1749 : Nonempty TopologyByExample.SpecRealSpace := condition836
  let : Nonempty TopologyByExample.SpecRealSpace := h1749
  have h1747 : Nonempty (sp18) := inferInstance
  exact h1747
private theorem fact838 : ¬(T1Space (sp3)) :=
  have _h1750 : Nonempty (sp18) := condition837
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp18)))
private theorem fact839 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1753 : Nonempty (sp18) := condition837
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp18)))
private theorem fact840 : ¬(T2Space (sp3)) :=
  have _h1756 : Nonempty (sp18) := condition837
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp18)))
private theorem fact841 : TopologyByExample.DSpace (sp3) :=
  propLogic4 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact842 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic2 _ _ fact117 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact843 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic2 _ _ fact119 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact844 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic1 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact845 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic23 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact846 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic2 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact847 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic2 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact848 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic4 _ _ fact129 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact849 : ¬(CompactSpace (sp3)) :=
  propLogic2 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact850 : LocallyCompactSpace (sp3) :=
  propLogic4 _ _ fact133 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact851 : ¬(PrespectralSpace (sp3)) :=
  propLogic2 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact852 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic2 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic2 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1785 : Nonempty (sp18) := condition837
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp18)))
private theorem fact855 : ¬(Finite (sp3)) :=
  propLogic2 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact856 : ¬(Countable (sp3)) :=
  propLogic2 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact857 : ¬(FirstCountableTopology (sp3)) :=
  propLogic2 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact858 : ¬(SecondCountableTopology (sp3)) :=
  propLogic2 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact859 : BaireSpace (sp3) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact860 : T0Space (sp3) :=
  propLogic4 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact861 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1800 : Nonempty (sp69) := condition32
  have _h1801 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic20 _ _ _ Shared03.fact701 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact862 : ¬(T1Space (sp52)) :=
  have _h1804 : Nonempty (sp69) := condition32
  have _h1805 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic20 _ _ _ Shared03.fact704 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact863 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1808 : Nonempty (sp69) := condition32
  have _h1809 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic49 _ _ _ Shared00.fact255 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact864 : ¬(T2Space (sp52)) :=
  have _h1812 : Nonempty (sp69) := condition32
  have _h1813 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact259 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact865 : TopologyByExample.DSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact252 Shared03.fact691 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact866 : TopologyByExample.SoberSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact257 Shared03.fact677 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact867 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic5 _ _ fact866 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact868 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1822 : Nonempty (sp69) := condition32
  have _h1823 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact236 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact869 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1826 : Nonempty (sp69) := condition32
  have _h1827 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic22 _ _ _ _ _ Shared00.fact256 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact870 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1830 : Nonempty (sp69) := condition32
  have _h1831 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact235 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact871 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1834 : Nonempty (sp69) := condition32
  have _h1835 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact241 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact872 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact249 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact873 : ¬(CompactSpace (sp52)) :=
  have _h1840 : Nonempty (sp69) := condition32
  have _h1841 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact245 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact874 : LocallyCompactSpace (sp52) :=
  propLogic18 _ _ _ Shared00.fact248 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact875 : ¬(PrespectralSpace (sp52)) :=
  have _h1846 : Nonempty (sp69) := condition32
  have _h1847 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact234 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact876 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1850 : Nonempty (sp69) := condition32
  have _h1851 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic44 _ _ _ _ _ Shared00.fact242 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact877 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1854 : Nonempty (sp69) := condition32
  have _h1855 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact253 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact878 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1858 : Nonempty (sp69) := condition32
  have _h1859 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact260 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact879 : ¬(Finite (sp52)) :=
  have _h1862 : Nonempty (sp69) := condition32
  have _h1863 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact254 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact880 : ¬(Countable (sp52)) :=
  have _h1866 : Nonempty (sp69) := condition32
  have _h1867 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic13 _ _ _ Shared00.fact251 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : ¬(FirstCountableTopology (sp52)) :=
  have _h1870 : Nonempty (sp69) := condition32
  propLogic21 _ _ Shared01.fact669 («conditional_rule.product-first-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : ¬(SecondCountableTopology (sp52)) :=
  have _h1873 : Nonempty (sp69) := condition32
  propLogic21 _ _ Shared01.fact674 («conditional_rule.product-second-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : BaireSpace (sp52) :=
  have _h1876 : Nonempty (sp69) := condition32
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition836
  propLogic47 _ _ _ _ _ _ _ Shared00.fact238 Shared03.fact676 Shared03.fact678 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact884 : T0Space (sp52) :=
  propLogic18 _ _ _ Shared00.fact258 Shared03.fact690 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : TopologyByExample.TDSpace (sp45) :=
  propLogic18 _ _ _ fact29 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition886 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1885 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1885
private theorem fact887 : ¬(T1Space (sp45)) :=
  have _h1884 : Nonempty (sp68) := condition810
  have _h1886 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic20 _ _ _ Shared03.fact367 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1889 : Nonempty (sp68) := condition810
  have _h1890 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact889 : ¬(T2Space (sp45)) :=
  have _h1893 : Nonempty (sp68) := condition810
  have _h1894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic20 _ _ _ Shared03.fact368 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact890 : TopologyByExample.DSpace (sp68) :=
  propLogic6 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp68)))
private theorem fact891 : TopologyByExample.DSpace (sp45) :=
  propLogic18 _ _ _ fact890 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact892 : TopologyByExample.SoberSpace (sp68) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact893 : TopologyByExample.SoberSpace (sp45) :=
  propLogic18 _ _ _ fact892 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact894 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic5 _ _ fact893 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact895 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1907 : Nonempty (sp68) := condition810
  have _h1908 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact896 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1911 : Nonempty (sp68) := condition810
  have _h1912 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic22 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact897 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1915 : Nonempty (sp68) := condition810
  have _h1916 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact898 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1919 : Nonempty (sp68) := condition810
  have _h1920 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact899 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic18 _ _ _ fact69 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact900 : CompactSpace (sp45) :=
  propLogic18 _ _ _ fact66 Shared03.fact353 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact901 : LocallyCompactSpace (sp45) :=
  propLogic18 _ _ _ fact68 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact902 : ¬(PrespectralSpace (sp45)) :=
  have _h1929 : Nonempty (sp68) := condition810
  have _h1930 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact903 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1933 : Nonempty (sp68) := condition810
  have _h1934 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic42 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact904 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1937 : Nonempty (sp68) := condition810
  have _h1938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact905 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1941 : Nonempty (sp68) := condition810
  have _h1942 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact906 : ¬(Finite (sp45)) :=
  have _h1945 : Nonempty (sp68) := condition810
  have _h1946 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(Countable (sp45)) :=
  have _h1949 : Nonempty (sp68) := condition810
  have _h1950 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : ¬(FirstCountableTopology (sp45)) :=
  have _h1953 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic21 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : ¬(SecondCountableTopology (sp45)) :=
  have _h1956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic21 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact911 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ fact910 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact912 : BaireSpace (sp68) :=
  propLogic79 _ _ fact911 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact913 : BaireSpace (sp45) :=
  have _h1965 : Nonempty (sp68) := condition810
  have _h1966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic47 _ _ _ _ _ _ _ fact912 Shared03.fact355 Shared03.fact370 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : T0Space (sp45) :=
  propLogic18 _ _ _ fact104 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : TopologyByExample.TDSpace (sp56) :=
  propLogic4 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp68)))
private theorem fact916 : ¬(T1Space (sp56)) :=
  have _h1973 : Nonempty (sp68) := condition810
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact917 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1976 : Nonempty (sp68) := condition810
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact918 : ¬(T2Space (sp56)) :=
  have _h1979 : Nonempty (sp68) := condition810
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact919 : TopologyByExample.DSpace (sp56) :=
  propLogic4 _ _ fact890 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact920 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact921 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic4 _ _ fact920 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact922 : TopologyByExample.SoberSpace (sp56) :=
  propLogic4 _ _ fact892 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact923 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic2 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact924 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic2 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact925 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic2 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact926 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic2 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact927 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic4 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact928 : CompactSpace (sp56) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact929 : LocallyCompactSpace (sp56) :=
  propLogic4 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact930 : ¬(PrespectralSpace (sp56)) :=
  propLogic2 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact931 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact932 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic4 _ _ fact931 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact933 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic2 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact934 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2012 : Nonempty (sp68) := condition810
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact935 : ¬(Finite (sp56)) :=
  propLogic2 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact936 : ¬(Countable (sp56)) :=
  propLogic2 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact937 : ¬(FirstCountableTopology (sp56)) :=
  propLogic2 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact938 : ¬(SecondCountableTopology (sp56)) :=
  propLogic2 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact939 : BaireSpace (sp56) :=
  propLogic4 _ _ fact912 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact940 : T0Space (sp56) :=
  propLogic4 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact941 : T2Space (sp68) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact942 : TopologyByExample.TDSpace (sp15) :=
  propLogic4 _ _ fact222 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition943 : Nonempty (sp39) := by
  have h2032 : Nonempty TopologyByExample.LongRay := condition319
  let : Nonempty TopologyByExample.LongRay := h2032
  have h2031 : Nonempty (sp39) := inferInstance
  exact h2031
private theorem fact944 : ¬(T1Space (sp15)) :=
  have _h2033 : Nonempty (sp39) := condition943
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2036 : Nonempty (sp39) := condition943
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact946 : ¬(T2Space (sp15)) :=
  have _h2039 : Nonempty (sp39) := condition943
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact947 : TopologyByExample.DSpace (sp15) :=
  propLogic4 _ _ fact226 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact948 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic2 _ _ fact227 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact949 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic2 _ _ fact228 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact950 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic1 _ _ fact229 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic23 _ _ _ fact230 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic2 _ _ fact231 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic2 _ _ fact232 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact954 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic4 _ _ fact233 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact955 : ¬(CompactSpace (sp15)) :=
  propLogic2 _ _ fact234 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact956 : LocallyCompactSpace (sp15) :=
  propLogic4 _ _ fact235 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact957 : ¬(PrespectralSpace (sp15)) :=
  propLogic2 _ _ fact236 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic2 _ _ fact237 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic2 _ _ fact238 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2068 : Nonempty (sp39) := condition943
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact961 : ¬(Finite (sp15)) :=
  propLogic2 _ _ fact240 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact962 : ¬(Countable (sp15)) :=
  propLogic2 _ _ fact241 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact963 : FirstCountableTopology (sp15) :=
  propLogic4 _ _ fact242 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact964 : ¬(SecondCountableTopology (sp15)) :=
  propLogic2 _ _ fact243 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact965 : BaireSpace (sp15) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact966 : T0Space (sp15) :=
  propLogic4 _ _ fact245 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact967 : TopologyByExample.TDSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact300 Shared03.fact366 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact968 : ¬(T1Space (sp53)) :=
  have _h2085 : Nonempty TopologyByExample.LongRay := condition319
  have _h2086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic20 _ _ _ Shared03.fact367 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2089 : Nonempty TopologyByExample.LongRay := condition319
  have _h2090 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic45 _ _ _ Shared03.fact361 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact970 : ¬(T2Space (sp53)) :=
  have _h2093 : Nonempty TopologyByExample.LongRay := condition319
  have _h2094 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic20 _ _ _ Shared03.fact368 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact971 : TopologyByExample.DSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact309 Shared03.fact358 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact972 : TopologyByExample.SoberSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact315 Shared03.fact364 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact973 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic5 _ _ fact972 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h2103 : Nonempty TopologyByExample.LongRay := condition319
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact287 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h2107 : Nonempty TopologyByExample.LongRay := condition319
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic22 _ _ _ _ _ Shared02.fact313 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h2111 : Nonempty TopologyByExample.LongRay := condition319
  have _h2112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact294 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h2115 : Nonempty TopologyByExample.LongRay := condition319
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact301 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact305 Shared03.fact356 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact979 : ¬(CompactSpace (sp53)) :=
  have _h2121 : Nonempty TopologyByExample.LongRay := condition319
  have _h2122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact303 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact980 : LocallyCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact304 Shared03.fact355 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact981 : ¬(PrespectralSpace (sp53)) :=
  have _h2127 : Nonempty TopologyByExample.LongRay := condition319
  have _h2128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact293 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h2131 : Nonempty TopologyByExample.LongRay := condition319
  have _h2132 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic42 _ _ _ _ _ Shared03.fact352 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h2135 : Nonempty TopologyByExample.LongRay := condition319
  have _h2136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact312 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2139 : Nonempty TopologyByExample.LongRay := condition319
  have _h2140 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact292 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact985 : ¬(Finite (sp53)) :=
  have _h2143 : Nonempty TopologyByExample.LongRay := condition319
  have _h2144 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact310 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact986 : ¬(Countable (sp53)) :=
  have _h2147 : Nonempty TopologyByExample.LongRay := condition319
  have _h2148 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic13 _ _ _ Shared02.fact308 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact987 : FirstCountableTopology (sp53) :=
  propLogic18 _ _ _ Shared02.fact311 Shared03.fact360 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact988 : ¬(SecondCountableTopology (sp53)) :=
  have _h2153 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic21 _ _ Shared02.fact314 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact989 : BaireSpace (sp53) :=
  have _h2156 : Nonempty TopologyByExample.LongRay := condition319
  have _h2157 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition886
  propLogic47 _ _ _ _ _ _ _ Shared02.fact299 Shared03.fact355 Shared03.fact370 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact990 : T0Space (sp53) :=
  propLogic18 _ _ _ Shared02.fact316 Shared03.fact365 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1080 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact992 : ¬(T1Space (sp35)) :=
  have _h2164 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2167 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact994 : ¬(T2Space (sp35)) :=
  have _h2170 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact995 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1071 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1082 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1078 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic1 _ _ Shared02.fact1058 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic23 _ _ _ Shared02.fact1076 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1059 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1062 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1002 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic4 _ _ Shared02.fact1069 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1003 : ¬(CompactSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1064 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1004 : LocallyCompactSpace (sp35) :=
  propLogic4 _ _ Shared02.fact1074 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1005 : ¬(PrespectralSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1065 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1006 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic4 _ _ Shared02.fact1063 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic2 _ _ Shared02.fact1075 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2199 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition320
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1009 : ¬(Finite (sp35)) :=
  propLogic2 _ _ Shared02.fact1072 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1010 : ¬(Countable (sp35)) :=
  propLogic2 _ _ Shared02.fact1070 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1011 : FirstCountableTopology (sp35) :=
  propLogic4 _ _ Shared02.fact1073 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1012 : ¬(SecondCountableTopology (sp35)) :=
  propLogic2 _ _ Shared02.fact1077 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1013 : BaireSpace (sp35) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1014 : T0Space (sp35) :=
  propLogic4 _ _ Shared02.fact1081 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic2 _ _ fact246 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1016 : Nonempty (sp42) := by
  have h2217 : Nonempty TopologyByExample.LongRay := condition319
  let : Nonempty TopologyByExample.LongRay := h2217
  have h2216 : Nonempty (sp42) := inferInstance
  exact h2216
private theorem fact1017 : ¬(T1Space (sp19)) :=
  have _h2218 : Nonempty (sp42) := condition1016
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2221 : Nonempty (sp42) := condition1016
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1019 : ¬(T2Space (sp19)) :=
  have _h2224 : Nonempty (sp42) := condition1016
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1020 : TopologyByExample.DSpace (sp19) :=
  propLogic4 _ _ fact250 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic2 _ _ fact251 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic2 _ _ fact252 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic1 _ _ fact253 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic23 _ _ _ fact254 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1025 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic2 _ _ fact255 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1026 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic2 _ _ fact256 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1027 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic4 _ _ fact257 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1028 : ¬(CompactSpace (sp19)) :=
  propLogic2 _ _ fact258 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1029 : LocallyCompactSpace (sp19) :=
  propLogic4 _ _ fact259 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1030 : ¬(PrespectralSpace (sp19)) :=
  propLogic2 _ _ fact260 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1031 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic4 _ _ fact261 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic2 _ _ fact262 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2253 : Nonempty (sp42) := condition1016
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1034 : ¬(Finite (sp19)) :=
  propLogic2 _ _ fact264 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1035 : ¬(Countable (sp19)) :=
  propLogic2 _ _ fact265 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1036 : FirstCountableTopology (sp19) :=
  propLogic4 _ _ fact266 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1037 : ¬(SecondCountableTopology (sp19)) :=
  propLogic2 _ _ fact267 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1038 : BaireSpace (sp19) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1039 : T0Space (sp19) :=
  propLogic4 _ _ fact269 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1040 : TopologyByExample.TDSpace (sp46) :=
  propLogic4 _ _ fact294 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1041 : ¬(T1Space (sp46)) :=
  have _h2270 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2273 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1043 : ¬(T2Space (sp46)) :=
  have _h2276 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1044 : TopologyByExample.DSpace (sp46) :=
  propLogic4 _ _ fact298 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1045 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic2 _ _ fact299 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1046 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic2 _ _ fact300 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic1 _ _ fact301 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic23 _ _ _ fact302 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic2 _ _ fact303 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic2 _ _ fact304 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic4 _ _ fact305 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1052 : ¬(CompactSpace (sp46)) :=
  propLogic2 _ _ fact306 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1053 : LocallyCompactSpace (sp46) :=
  propLogic4 _ _ fact307 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1054 : ¬(PrespectralSpace (sp46)) :=
  propLogic2 _ _ fact308 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1055 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic4 _ _ fact309 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic2 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2305 : Nonempty (sp67) := condition345
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1058 : ¬(Finite (sp46)) :=
  propLogic2 _ _ fact312 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1059 : ¬(Countable (sp46)) :=
  propLogic2 _ _ fact313 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1060 : FirstCountableTopology (sp46) :=
  propLogic4 _ _ fact314 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1061 : ¬(SecondCountableTopology (sp46)) :=
  propLogic2 _ _ fact315 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1062 : BaireSpace (sp46) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1063 : T0Space (sp46) :=
  propLogic4 _ _ fact317 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1064 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic20 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1065 : ¬(T1Space (sp60)) :=
  propLogic20 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1066 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic20 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1067 : ¬(T2Space (sp60)) :=
  propLogic20 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1068 : TopologyByExample.DSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact309 Shared03.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1069 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact317 Shared03.fact996 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1070 : TopologyByExample.SoberSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact315 Shared03.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1071 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic13 _ _ _ Shared02.fact287 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1072 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact313 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1073 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact294 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1074 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact301 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1075 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact305 Shared03.fact109 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1076 : ¬(CompactSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact303 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1077 : LocallyCompactSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact304 Shared03.fact108 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1078 : ¬(PrespectralSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact293 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1079 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact302 Shared03.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1080 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1081 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ Shared02.fact292 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1082 : ¬(Finite (sp60)) :=
  propLogic13 _ _ _ Shared02.fact310 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1083 : ¬(Countable (sp60)) :=
  propLogic13 _ _ _ Shared02.fact308 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1084 : FirstCountableTopology (sp60) :=
  propLogic61 _ _ _ Shared02.fact311 Shared03.fact650 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1085 : ¬(SecondCountableTopology (sp60)) :=
  propLogic13 _ _ _ Shared02.fact314 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1086 : BaireSpace (sp60) :=
  propLogic61 _ _ _ Shared02.fact299 Shared02.fact322 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1087 : T0Space (sp60) :=
  propLogic61 _ _ _ Shared02.fact316 Shared03.fact72 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1088 : TopologyByExample.TDSpace (sp64) :=
  propLogic39 _ _ Shared02.fact300 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1089 : ¬(T1Space (sp64)) :=
  have _h2370 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1090 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2373 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1091 : ¬(T2Space (sp64)) :=
  have _h2376 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1092 : TopologyByExample.DSpace (sp64) :=
  propLogic39 _ _ Shared02.fact309 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1093 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic39 _ _ Shared02.fact317 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1094 : TopologyByExample.SoberSpace (sp64) :=
  propLogic39 _ _ Shared02.fact315 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1095 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic21 _ _ Shared02.fact287 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1096 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic98 _ _ _ Shared02.fact313 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1097 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact294 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1098 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact301 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1099 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic39 _ _ Shared02.fact305 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1100 : ¬(CompactSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact303 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1101 : LocallyCompactSpace (sp64) :=
  propLogic39 _ _ Shared02.fact304 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1102 : ¬(PrespectralSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact293 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1103 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic39 _ _ Shared02.fact302 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic38 _ _ Shared02.fact312 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1105 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2405 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1106 : ¬(Finite (sp64)) :=
  propLogic38 _ _ Shared02.fact310 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1107 : ¬(Countable (sp64)) :=
  propLogic38 _ _ Shared02.fact308 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1108 : FirstCountableTopology (sp64) :=
  propLogic39 _ _ Shared02.fact311 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1109 : ¬(SecondCountableTopology (sp64)) :=
  propLogic38 _ _ Shared02.fact314 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1110 : BaireSpace (sp64) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1111 : T0Space (sp64) :=
  propLogic39 _ _ Shared02.fact316 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1112 : TopologyByExample.TDSpace (sp65) :=
  propLogic4 _ _ Shared02.fact300 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1113 : ¬(T1Space (sp65)) :=
  have _h2422 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2425 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1115 : ¬(T2Space (sp65)) :=
  have _h2428 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1116 : TopologyByExample.DSpace (sp65) :=
  propLogic4 _ _ Shared02.fact309 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1117 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic4 _ _ Shared02.fact317 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1118 : TopologyByExample.SoberSpace (sp65) :=
  propLogic4 _ _ Shared02.fact315 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic2 _ _ Shared02.fact287 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic2 _ _ Shared02.fact313 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic2 _ _ Shared02.fact294 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic2 _ _ Shared02.fact301 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1123 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic4 _ _ Shared02.fact305 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1124 : CompactSpace (sp65) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1125 : LocallyCompactSpace (sp65) :=
  propLogic4 _ _ Shared02.fact304 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1126 : ¬(PrespectralSpace (sp65)) :=
  propLogic2 _ _ Shared02.fact293 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic4 _ _ Shared02.fact302 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic2 _ _ Shared02.fact312 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2457 : Nonempty TopologyByExample.LongRay := condition319
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1130 : ¬(Finite (sp65)) :=
  propLogic2 _ _ Shared02.fact310 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1131 : ¬(Countable (sp65)) :=
  propLogic2 _ _ Shared02.fact308 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1132 : FirstCountableTopology (sp65) :=
  propLogic4 _ _ Shared02.fact311 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1133 : ¬(SecondCountableTopology (sp65)) :=
  propLogic2 _ _ Shared02.fact314 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1134 : BaireSpace (sp65) :=
  propLogic4 _ _ Shared02.fact299 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1135 : T0Space (sp65) :=
  propLogic4 _ _ Shared02.fact316 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1136 : TopologyByExample.TDSpace (sp23) :=
  propLogic19 _ _ _ Shared01.fact359 Shared02.fact654 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1137 : ¬(T1Space (sp23)) :=
  propLogic14 _ _ _ Shared02.fact657 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1138 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic14 _ _ _ Shared02.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1139 : ¬(T2Space (sp23)) :=
  propLogic14 _ _ _ Shared02.fact658 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1140 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic14 _ _ _ Shared02.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1141 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ _ Shared02.fact659 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1142 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ _ Shared02.fact652 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1143 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic16 _ _ _ Shared01.fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1144 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1145 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1146 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact337 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1147 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact349 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1148 : ¬(CompactSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1149 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1150 : ¬(PrespectralSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1151 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic14 _ _ _ Shared02.fact639 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1152 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1153 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic16 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1154 : ¬(Finite (sp23)) :=
  propLogic16 _ _ _ Shared01.fact355 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1155 : ¬(Countable (sp23)) :=
  propLogic16 _ _ _ Shared01.fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1156 : FirstCountableTopology (sp23) :=
  propLogic19 _ _ _ Shared01.fact357 Shared02.fact644 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1157 : SecondCountableTopology (sp23) :=
  propLogic19 _ _ _ Shared01.fact356 Shared02.fact648 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1158 : BaireSpace (sp23) :=
  propLogic19 _ _ _ Shared01.fact339 Shared02.fact638 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1159 : T0Space (sp23) :=
  propLogic19 _ _ _ Shared01.fact361 Shared02.fact655 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1160 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact810 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1161 : ¬(T1Space (sp31)) :=
  propLogic14 _ _ _ Shared02.fact813 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1162 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact801 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1163 : ¬(T2Space (sp31)) :=
  propLogic14 _ _ _ Shared02.fact814 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1164 : TopologyByExample.DSpace (sp31) :=
  propLogic19 _ _ _ Shared01.fact353 Shared02.fact796 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1165 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic19 _ _ _ Shared01.fact362 Shared02.fact815 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1166 : TopologyByExample.SoberSpace (sp31) :=
  propLogic19 _ _ _ Shared01.fact348 Shared02.fact809 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1167 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic16 _ _ _ Shared01.fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1168 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1169 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1170 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact337 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1171 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact349 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1172 : ¬(CompactSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1173 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1174 : ¬(PrespectralSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1175 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1177 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic16 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1178 : ¬(Finite (sp31)) :=
  propLogic16 _ _ _ Shared01.fact355 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1179 : ¬(Countable (sp31)) :=
  propLogic16 _ _ _ Shared01.fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1180 : FirstCountableTopology (sp31) :=
  propLogic19 _ _ _ Shared01.fact357 Shared02.fact800 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1181 : SecondCountableTopology (sp31) :=
  propLogic19 _ _ _ Shared01.fact356 Shared02.fact807 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1182 : BaireSpace (sp31) :=
  propLogic19 _ _ _ Shared01.fact339 Shared02.fact776 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1183 : T0Space (sp31) :=
  propLogic19 _ _ _ Shared01.fact361 Shared02.fact812 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1184 : TopologyByExample.TDSpace (sp6) :=
  propLogic4 _ _ fact1136 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1185 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2572 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1186 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2573 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1185
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2573
  have h2574 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2574
  have h2571 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1187 : Nonempty (sp23) := by
  have h2575 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1186
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2575
  have h2570 : Nonempty (sp23) := inferInstance
  exact h2570
private theorem fact1188 : ¬(T1Space (sp6)) :=
  have _h2576 : Nonempty (sp23) := condition1187
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2579 : Nonempty (sp23) := condition1187
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1190 : ¬(T2Space (sp6)) :=
  have _h2582 : Nonempty (sp23) := condition1187
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1191 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic2 _ _ fact1140 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1192 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic2 _ _ fact1141 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1193 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic2 _ _ fact1142 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic2 _ _ fact1143 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic2 _ _ fact1144 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic2 _ _ fact1145 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic2 _ _ fact1146 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1198 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic2 _ _ fact1147 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1199 : CompactSpace (sp6) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1200 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic2 _ _ fact1149 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1201 : ¬(PrespectralSpace (sp6)) :=
  propLogic2 _ _ fact1150 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1202 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic2 _ _ fact1151 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1203 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic2 _ _ fact1152 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2611 : Nonempty (sp23) := condition1187
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1205 : ¬(Finite (sp6)) :=
  propLogic2 _ _ fact1154 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1206 : ¬(Countable (sp6)) :=
  propLogic2 _ _ fact1155 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1207 : FirstCountableTopology (sp6) :=
  propLogic4 _ _ fact1156 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1208 : SecondCountableTopology (sp6) :=
  propLogic4 _ _ fact1157 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1209 : BaireSpace (sp6) :=
  propLogic4 _ _ fact1158 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1210 : T0Space (sp6) :=
  propLogic4 _ _ fact1159 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1211 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic2 _ _ fact1160 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1212 : Nonempty TopologyByExample.Telophase := by
  have h2630 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2630
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1213 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2631 : Nonempty TopologyByExample.Telophase := condition1212
  let : Nonempty TopologyByExample.Telophase := h2631
  have h2632 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h2632
  have h2629 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2629
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1214 : Nonempty (sp31) := by
  have h2633 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1213
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2633
  have h2628 : Nonempty (sp31) := inferInstance
  exact h2628
private theorem fact1215 : ¬(T1Space (sp12)) :=
  have _h2634 : Nonempty (sp31) := condition1214
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1216 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2637 : Nonempty (sp31) := condition1214
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1217 : ¬(T2Space (sp12)) :=
  have _h2640 : Nonempty (sp31) := condition1214
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1218 : TopologyByExample.DSpace (sp12) :=
  propLogic4 _ _ fact1164 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1219 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic4 _ _ fact1165 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1220 : TopologyByExample.SoberSpace (sp12) :=
  propLogic4 _ _ fact1166 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1221 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic2 _ _ fact1167 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1222 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic2 _ _ fact1168 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1223 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic2 _ _ fact1169 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1224 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic2 _ _ fact1170 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1225 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic2 _ _ fact1171 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1226 : CompactSpace (sp12) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1227 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic2 _ _ fact1173 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1228 : ¬(PrespectralSpace (sp12)) :=
  propLogic2 _ _ fact1174 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1229 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic2 _ _ fact1175 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1230 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic2 _ _ fact1176 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1231 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2669 : Nonempty (sp31) := condition1214
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1232 : ¬(Finite (sp12)) :=
  propLogic2 _ _ fact1178 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1233 : ¬(Countable (sp12)) :=
  propLogic2 _ _ fact1179 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1234 : FirstCountableTopology (sp12) :=
  propLogic4 _ _ fact1180 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1235 : SecondCountableTopology (sp12) :=
  propLogic4 _ _ fact1181 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1236 : BaireSpace (sp12) :=
  propLogic4 _ _ fact1182 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1237 : T0Space (sp12) :=
  propLogic4 _ _ fact1183 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1238 : TopologyByExample.TDSpace (sp25) :=
  propLogic4 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1239 : Nonempty (sp51) := by
  have h2687 : Nonempty (sp69) := condition32
  let : Nonempty (sp69) := h2687
  have h2688 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2688
  have h2686 : Nonempty (sp51) := inferInstance
  exact h2686
private theorem fact1240 : ¬(T1Space (sp25)) :=
  have _h2689 : Nonempty (sp51) := condition1239
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1241 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2692 : Nonempty (sp51) := condition1239
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1242 : ¬(T2Space (sp25)) :=
  have _h2695 : Nonempty (sp51) := condition1239
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1243 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic2 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1244 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic2 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1245 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic2 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1246 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic1 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1247 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic23 _ _ _ fact370 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1248 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic2 _ _ fact371 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1249 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic2 _ _ fact372 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1250 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic4 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1251 : ¬(CompactSpace (sp25)) :=
  propLogic2 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1252 : LocallyCompactSpace (sp25) :=
  propLogic4 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1253 : ¬(PrespectralSpace (sp25)) :=
  propLogic2 _ _ fact373 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1254 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic2 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1255 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic2 _ _ fact374 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2724 : Nonempty (sp51) := condition1239
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1257 : ¬(Finite (sp25)) :=
  propLogic2 _ _ fact376 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1258 : ¬(Countable (sp25)) :=
  propLogic2 _ _ fact377 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1259 : FirstCountableTopology (sp25) :=
  propLogic4 _ _ fact379 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1260 : SecondCountableTopology (sp25) :=
  propLogic4 _ _ fact381 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1261 : BaireSpace (sp25) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1262 : T0Space (sp25) :=
  propLogic4 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1263 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic2 _ _ fact382 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1264 : Nonempty (sp29) := by
  have h2742 : Nonempty (sp69) := condition32
  let : Nonempty (sp69) := h2742
  have h2741 : Nonempty (sp29) := inferInstance
  exact h2741
private theorem fact1265 : ¬(T1Space (sp9)) :=
  have _h2743 : Nonempty (sp29) := condition1264
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1266 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2746 : Nonempty (sp29) := condition1264
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1267 : ¬(T2Space (sp9)) :=
  have _h2749 : Nonempty (sp29) := condition1264
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1268 : TopologyByExample.DSpace (sp9) :=
  propLogic4 _ _ fact386 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1269 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic2 _ _ fact387 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1270 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic2 _ _ fact388 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1271 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic1 _ _ fact389 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1272 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic23 _ _ _ fact390 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1273 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic2 _ _ fact391 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1274 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic2 _ _ fact392 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1275 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic4 _ _ fact393 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1276 : ¬(CompactSpace (sp9)) :=
  propLogic2 _ _ fact394 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1277 : LocallyCompactSpace (sp9) :=
  propLogic4 _ _ fact395 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1278 : ¬(PrespectralSpace (sp9)) :=
  propLogic2 _ _ fact396 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1279 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic2 _ _ fact397 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1280 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic2 _ _ fact398 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1281 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2778 : Nonempty (sp29) := condition1264
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1282 : ¬(Finite (sp9)) :=
  propLogic2 _ _ fact400 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1283 : ¬(Countable (sp9)) :=
  propLogic2 _ _ fact401 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1284 : FirstCountableTopology (sp9) :=
  propLogic4 _ _ fact402 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1285 : SecondCountableTopology (sp9) :=
  propLogic4 _ _ fact403 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1286 : BaireSpace (sp9) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1287 : T0Space (sp9) :=
  propLogic4 _ _ fact405 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1288 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2793 : Nonempty (sp69) := condition32
  have _h2794 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic20 _ _ _ Shared03.fact73 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1289 : ¬(T1Space (sp49)) :=
  have _h2797 : Nonempty (sp69) := condition32
  have _h2798 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic20 _ _ _ Shared03.fact663 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1290 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2801 : Nonempty (sp69) := condition32
  have _h2802 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic49 _ _ _ Shared00.fact255 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1291 : ¬(T2Space (sp49)) :=
  have _h2805 : Nonempty (sp69) := condition32
  have _h2806 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact259 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1292 : TopologyByExample.DSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact252 Shared03.fact641 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1293 : TopologyByExample.SoberSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact257 Shared03.fact995 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1294 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic5 _ _ fact1293 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1295 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2815 : Nonempty (sp69) := condition32
  have _h2816 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact236 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1296 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2819 : Nonempty (sp69) := condition32
  have _h2820 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic22 _ _ _ _ _ Shared00.fact256 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1297 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2823 : Nonempty (sp69) := condition32
  have _h2824 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact235 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1298 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2827 : Nonempty (sp69) := condition32
  have _h2828 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact241 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1299 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact249 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1300 : ¬(CompactSpace (sp49)) :=
  have _h2833 : Nonempty (sp69) := condition32
  have _h2834 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact245 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1301 : LocallyCompactSpace (sp49) :=
  propLogic18 _ _ _ Shared00.fact248 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1302 : ¬(PrespectralSpace (sp49)) :=
  have _h2839 : Nonempty (sp69) := condition32
  have _h2840 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact234 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1303 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2843 : Nonempty (sp69) := condition32
  have _h2844 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic44 _ _ _ _ _ Shared00.fact242 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1304 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2847 : Nonempty (sp69) := condition32
  have _h2848 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact253 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1305 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2851 : Nonempty (sp69) := condition32
  have _h2852 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact260 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1306 : ¬(Finite (sp49)) :=
  have _h2855 : Nonempty (sp69) := condition32
  have _h2856 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact254 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(Countable (sp49)) :=
  have _h2859 : Nonempty (sp69) := condition32
  have _h2860 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic13 _ _ _ Shared00.fact251 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : FirstCountableTopology (sp49) :=
  propLogic18 _ _ _ fact378 Shared03.fact650 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : SecondCountableTopology (sp49) :=
  propLogic18 _ _ _ fact380 Shared03.fact649 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : BaireSpace (sp49) :=
  have _h2867 : Nonempty (sp69) := condition32
  have _h2868 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  propLogic47 _ _ _ _ _ _ _ Shared00.fact238 Shared03.fact108 Shared03.fact996 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : T0Space (sp49) :=
  propLogic18 _ _ _ Shared00.fact258 Shared03.fact72 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : TopologyByExample.TDSpace (sp54) :=
  propLogic39 _ _ Shared00.fact240 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1313 : ¬(T1Space (sp54)) :=
  have _h2875 : Nonempty (sp69) := condition32
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1314 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2878 : Nonempty (sp69) := condition32
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1315 : ¬(T2Space (sp54)) :=
  have _h2881 : Nonempty (sp69) := condition32
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1316 : TopologyByExample.DSpace (sp54) :=
  propLogic39 _ _ Shared00.fact252 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1317 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic39 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1318 : TopologyByExample.SoberSpace (sp54) :=
  propLogic39 _ _ Shared00.fact257 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1319 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic21 _ _ Shared00.fact236 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic98 _ _ _ Shared00.fact256 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact235 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1322 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact241 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1323 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic39 _ _ Shared00.fact249 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1324 : ¬(CompactSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact245 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1325 : LocallyCompactSpace (sp54) :=
  propLogic39 _ _ Shared00.fact248 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1326 : ¬(PrespectralSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact234 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1327 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact242 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1328 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact253 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2910 : Nonempty (sp69) := condition32
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1330 : ¬(Finite (sp54)) :=
  propLogic38 _ _ Shared00.fact254 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1331 : ¬(Countable (sp54)) :=
  propLogic38 _ _ Shared00.fact251 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1332 : FirstCountableTopology (sp54) :=
  propLogic39 _ _ fact378 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1333 : SecondCountableTopology (sp54) :=
  propLogic39 _ _ fact380 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1334 : BaireSpace (sp54) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1335 : T0Space (sp54) :=
  propLogic39 _ _ Shared00.fact258 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic2 _ _ fact454 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1337 : Nonempty (CofiniteTopology ℕ) := by
  have h2930 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2930
  have h2929 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2930
    exact (inferInstance))
  exact h2929
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1338 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2931 : Nonempty (CofiniteTopology ℕ) := condition1337
  let : Nonempty (CofiniteTopology ℕ) := h2931
  have h2932 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h2932
  have h2928 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2928
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1339 : Nonempty (sp8) := by
  have h2933 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1338
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2933
  have h2927 : Nonempty (sp8) := inferInstance
  exact h2927
private theorem fact1340 : ¬(T1Space (sp0)) :=
  have _h2934 : Nonempty (sp8) := condition1339
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2937 : Nonempty (sp8) := condition1339
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1342 : ¬(T2Space (sp0)) :=
  have _h2940 : Nonempty (sp8) := condition1339
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1343 : TopologyByExample.DSpace (sp0) :=
  propLogic4 _ _ fact459 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic2 _ _ fact460 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic2 _ _ fact461 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic1 _ _ fact462 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic23 _ _ _ fact463 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic2 _ _ fact464 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic2 _ _ fact465 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1350 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic4 _ _ fact467 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1351 : ¬(CompactSpace (sp0)) :=
  propLogic2 _ _ fact471 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1352 : LocallyCompactSpace (sp0) :=
  propLogic4 _ _ fact473 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1353 : PrespectralSpace (sp0) :=
  propLogic4 _ _ fact475 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1354 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic2 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic2 _ _ fact479 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2969 : Nonempty (sp8) := condition1339
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1357 : ¬(Finite (sp0)) :=
  propLogic2 _ _ fact481 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1358 : ¬(Countable (sp0)) :=
  propLogic2 _ _ fact483 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1359 : FirstCountableTopology (sp0) :=
  propLogic4 _ _ fact485 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1360 : SecondCountableTopology (sp0) :=
  propLogic4 _ _ fact487 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1361 : BaireSpace (sp0) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1362 : T0Space (sp0) :=
  propLogic4 _ _ fact490 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1363 : TopologyByExample.TDSpace (sp11) :=
  propLogic4 _ _ fact491 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1364 : Nonempty (sp32) := by
  have h2987 : Nonempty TopologyByExample.KhalimskyLine := condition468
  let : Nonempty TopologyByExample.KhalimskyLine := h2987
  have h2986 : Nonempty (sp32) := inferInstance
  exact h2986
private theorem fact1365 : ¬(T1Space (sp11)) :=
  have _h2988 : Nonempty (sp32) := condition1364
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2991 : Nonempty (sp32) := condition1364
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1367 : ¬(T2Space (sp11)) :=
  have _h2994 : Nonempty (sp32) := condition1364
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1368 : TopologyByExample.DSpace (sp11) :=
  propLogic4 _ _ fact495 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1369 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic2 _ _ fact496 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1370 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic2 _ _ fact497 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1371 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic1 _ _ fact498 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1372 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic23 _ _ _ fact499 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1373 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic2 _ _ fact500 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1374 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic2 _ _ fact501 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1375 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic4 _ _ fact502 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1376 : ¬(CompactSpace (sp11)) :=
  propLogic2 _ _ fact503 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1377 : LocallyCompactSpace (sp11) :=
  propLogic4 _ _ fact504 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1378 : PrespectralSpace (sp11) :=
  propLogic4 _ _ fact505 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1379 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic2 _ _ fact506 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic2 _ _ fact507 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1381 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h3023 : Nonempty (sp32) := condition1364
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1382 : ¬(Finite (sp11)) :=
  propLogic2 _ _ fact509 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1383 : ¬(Countable (sp11)) :=
  propLogic2 _ _ fact510 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1384 : FirstCountableTopology (sp11) :=
  propLogic4 _ _ fact511 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1385 : SecondCountableTopology (sp11) :=
  propLogic4 _ _ fact512 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1386 : BaireSpace (sp11) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1387 : T0Space (sp11) :=
  propLogic4 _ _ fact514 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1388 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic66 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1389 : ¬(T1Space (sp22)) :=
  propLogic66 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1390 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic66 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1391 : ¬(T2Space (sp22)) :=
  propLogic66 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1392 : TopologyByExample.DSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact641 fact458 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1393 : TopologyByExample.SoberSpace (sp50) :=
  propLogic17 _ _ _ Shared02.fact273 Shared03.fact716 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic5 _ _ fact1393 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1395 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact996 fact1394 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1396 : TopologyByExample.SoberSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact995 fact1393 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1397 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic66 _ _ _ Shared03.fact74 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1398 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h3059 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3060 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic78 _ _ _ _ _ Shared02.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1399 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic65 _ _ _ fact1398 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1400 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h3065 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3066 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1401 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic65 _ _ _ fact1400 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1402 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h3071 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3072 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic65 _ _ _ fact1402 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact109 fact466 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1405 : ¬(CompactSpace (sp22)) :=
  propLogic65 _ _ _ fact470 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1406 : LocallyCompactSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact108 fact472 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1407 : PrespectralSpace (sp22) :=
  propLogic67 _ _ _ Shared03.fact635 fact474 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic65 _ _ _ fact476 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic65 _ _ _ fact478 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic66 _ _ _ Shared02.fact333 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1411 : ¬(Finite (sp22)) :=
  propLogic66 _ _ _ Shared03.fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1412 : ¬(Countable (sp22)) :=
  propLogic65 _ _ _ fact482 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1413 : FirstCountableTopology (sp22) :=
  propLogic67 _ _ _ Shared03.fact650 fact484 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1414 : SecondCountableTopology (sp22) :=
  propLogic67 _ _ _ Shared03.fact649 fact486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1415 : BaireSpace (sp50) :=
  have _h3099 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3100 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic55 _ _ _ _ _ _ _ Shared03.fact958 Shared03.fact715 Shared03.fact717 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1416 : BaireSpace (sp22) :=
  propLogic67 _ _ _ Shared02.fact322 fact1415 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1417 : T0Space (sp22) :=
  propLogic67 _ _ _ Shared03.fact72 fact489 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1418 : TopologyByExample.TDSpace (sp50) :=
  propLogic17 _ _ _ Shared02.fact276 Shared02.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1419 : ¬(T1Space (sp50)) :=
  have _h3108 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3109 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic16 _ _ _ Shared03.fact949 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3112 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3113 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic56 _ _ _ Shared02.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1421 : ¬(T2Space (sp50)) :=
  have _h3116 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3117 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1422 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h3120 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3121 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3124 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3125 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1424 : ¬(Finite (sp50)) :=
  have _h3128 : Nonempty TopologyByExample.KhalimskyLine := condition468
  have _h3129 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition469
  propLogic14 _ _ _ Shared02.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1425 : TopologyByExample.TDSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact359 Shared03.fact344 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1426 : ¬(T1Space (sp57)) :=
  propLogic20 _ _ _ Shared03.fact345 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1427 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1428 : ¬(T2Space (sp57)) :=
  propLogic20 _ _ _ Shared03.fact346 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1429 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact335 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1430 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1431 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic20 _ _ _ Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1432 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic13 _ _ _ Shared01.fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1433 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1434 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1435 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact337 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1436 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact349 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1437 : ¬(CompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1438 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1439 : ¬(PrespectralSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1440 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact341 Shared03.fact329 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1441 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1442 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic13 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1443 : ¬(Finite (sp57)) :=
  propLogic13 _ _ _ Shared01.fact355 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1444 : ¬(Countable (sp57)) :=
  propLogic13 _ _ _ Shared01.fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1445 : FirstCountableTopology (sp57) :=
  propLogic61 _ _ _ Shared01.fact357 Shared03.fact337 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1446 : SecondCountableTopology (sp57) :=
  propLogic61 _ _ _ Shared01.fact356 Shared03.fact340 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1447 : BaireSpace (sp57) :=
  propLogic61 _ _ _ Shared01.fact339 Shared03.fact326 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1448 : T0Space (sp57) :=
  propLogic61 _ _ _ Shared01.fact361 Shared03.fact341 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1449 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact73 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1450 : ¬(T1Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact663 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1451 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic20 _ _ _ Shared02.fact328 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1452 : ¬(T2Space (sp59)) :=
  propLogic20 _ _ _ Shared02.fact331 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1453 : TopologyByExample.DSpace (sp59) :=
  propLogic61 _ _ _ Shared01.fact353 Shared03.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1454 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic61 _ _ _ Shared01.fact362 Shared03.fact996 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1455 : TopologyByExample.SoberSpace (sp59) :=
  propLogic61 _ _ _ Shared01.fact348 Shared03.fact995 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1456 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ Shared01.fact332 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1457 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact360 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1458 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact338 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1459 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact337 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1460 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact349 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1461 : ¬(CompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1462 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact336 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1463 : ¬(PrespectralSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1464 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic61 _ _ _ Shared01.fact341 Shared03.fact91 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1465 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact358 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1466 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact363 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1467 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared01.fact355 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1468 : ¬(Countable (sp59)) :=
  propLogic13 _ _ _ Shared01.fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1469 : FirstCountableTopology (sp59) :=
  propLogic61 _ _ _ Shared01.fact357 Shared03.fact650 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1470 : SecondCountableTopology (sp59) :=
  propLogic61 _ _ _ Shared01.fact356 Shared03.fact649 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1471 : BaireSpace (sp59) :=
  propLogic61 _ _ _ Shared01.fact339 Shared02.fact322 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1472 : T0Space (sp59) :=
  propLogic61 _ _ _ Shared01.fact361 Shared03.fact72 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1473 : TopologyByExample.TDSpace (sp28) :=
  propLogic4 _ _ fact1425 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1474 : Nonempty (sp57) := by
  have h3231 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1185
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3231
  have h3230 : Nonempty (sp57) := inferInstance
  exact h3230
private theorem fact1475 : ¬(T1Space (sp28)) :=
  have _h3232 : Nonempty (sp57) := condition1474
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1476 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3235 : Nonempty (sp57) := condition1474
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1477 : ¬(T2Space (sp28)) :=
  have _h3238 : Nonempty (sp57) := condition1474
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1478 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic2 _ _ fact1429 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1479 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic2 _ _ fact1430 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1480 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic2 _ _ fact1431 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1481 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic2 _ _ fact1432 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1482 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic2 _ _ fact1433 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1483 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic2 _ _ fact1434 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1484 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic2 _ _ fact1435 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1485 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic2 _ _ fact1436 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1486 : CompactSpace (sp28) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1487 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic2 _ _ fact1438 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1488 : ¬(PrespectralSpace (sp28)) :=
  propLogic2 _ _ fact1439 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1489 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic4 _ _ fact1440 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1490 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic2 _ _ fact1441 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1491 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3267 : Nonempty (sp57) := condition1474
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1492 : ¬(Finite (sp28)) :=
  propLogic2 _ _ fact1443 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1493 : ¬(Countable (sp28)) :=
  propLogic2 _ _ fact1444 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1494 : FirstCountableTopology (sp28) :=
  propLogic4 _ _ fact1445 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1495 : SecondCountableTopology (sp28) :=
  propLogic4 _ _ fact1446 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1496 : BaireSpace (sp28) :=
  propLogic4 _ _ fact1447 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1497 : T0Space (sp28) :=
  propLogic4 _ _ fact1448 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1498 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic2 _ _ fact1449 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1499 : Nonempty (sp59) := by
  have h3285 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h3285
  have h3284 : Nonempty (sp59) := inferInstance
  exact h3284
private theorem fact1500 : ¬(T1Space (sp33)) :=
  have _h3286 : Nonempty (sp59) := condition1499
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1501 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3289 : Nonempty (sp59) := condition1499
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1502 : ¬(T2Space (sp33)) :=
  have _h3292 : Nonempty (sp59) := condition1499
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1503 : TopologyByExample.DSpace (sp33) :=
  propLogic4 _ _ fact1453 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1504 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic4 _ _ fact1454 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1505 : TopologyByExample.SoberSpace (sp33) :=
  propLogic4 _ _ fact1455 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1506 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic2 _ _ fact1456 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1507 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic2 _ _ fact1457 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1508 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic2 _ _ fact1458 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1509 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic2 _ _ fact1459 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1510 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic2 _ _ fact1460 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1511 : CompactSpace (sp33) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1512 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic2 _ _ fact1462 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1513 : ¬(PrespectralSpace (sp33)) :=
  propLogic2 _ _ fact1463 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1514 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic4 _ _ fact1464 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1515 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic2 _ _ fact1465 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1516 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3321 : Nonempty (sp59) := condition1499
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1517 : ¬(Finite (sp33)) :=
  propLogic2 _ _ fact1467 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1518 : ¬(Countable (sp33)) :=
  propLogic2 _ _ fact1468 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1519 : FirstCountableTopology (sp33) :=
  propLogic4 _ _ fact1469 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1520 : SecondCountableTopology (sp33) :=
  propLogic4 _ _ fact1470 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1521 : BaireSpace (sp33) :=
  propLogic4 _ _ fact1471 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1522 : T0Space (sp33) :=
  propLogic4 _ _ fact1472 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1523 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic2 _ _ fact582 («conditional_rule.closed-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1524 : Nonempty (sp13) := by
  have h3339 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h3339
  have h3338 : Nonempty (sp13) := inferInstance
  exact h3338
private theorem fact1525 : ¬(T1Space (sp1)) :=
  have _h3340 : Nonempty (sp13) := condition1524
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3343 : Nonempty (sp13) := condition1524
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact1527 : ¬(T2Space (sp1)) :=
  have _h3346 : Nonempty (sp13) := condition1524
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact1528 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic2 _ _ fact587 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1529 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic2 _ _ fact589 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1530 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic2 _ _ fact591 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1531 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic1 _ _ fact592 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1532 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic23 _ _ _ fact594 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1533 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic2 _ _ fact596 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1534 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic2 _ _ fact598 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1535 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic4 _ _ fact600 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1536 : ¬(CompactSpace (sp1)) :=
  propLogic2 _ _ fact602 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1537 : LocallyCompactSpace (sp1) :=
  propLogic4 _ _ fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1538 : PrespectralSpace (sp1) :=
  propLogic4 _ _ fact606 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1539 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic4 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1540 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic2 _ _ fact610 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1541 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3375 : Nonempty (sp13) := condition1524
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact1542 : ¬(Finite (sp1)) :=
  propLogic2 _ _ fact612 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1543 : Countable (sp1) :=
  propLogic4 _ _ fact614 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1544 : FirstCountableTopology (sp1) :=
  propLogic4 _ _ fact616 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1545 : SecondCountableTopology (sp1) :=
  propLogic4 _ _ fact618 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1546 : BaireSpace (sp1) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1547 : T0Space (sp1) :=
  propLogic4 _ _ fact622 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1548 : TopologyByExample.TDSpace (sp17) :=
  propLogic4 _ _ fact623 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1549 : Nonempty (sp40) := by
  have h3393 : Nonempty TopologyByExample.KhalimskyLine := condition468
  let : Nonempty TopologyByExample.KhalimskyLine := h3393
  have h3392 : Nonempty (sp40) := inferInstance
  exact h3392
private theorem fact1550 : ¬(T1Space (sp17)) :=
  have _h3394 : Nonempty (sp40) := condition1549
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1551 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3397 : Nonempty (sp40) := condition1549
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1552 : ¬(T2Space (sp17)) :=
  have _h3400 : Nonempty (sp40) := condition1549
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1553 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic2 _ _ fact586 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1554 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic2 _ _ fact588 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1555 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic2 _ _ fact590 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1556 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic1 _ _ fact627 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1557 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic23 _ _ _ fact593 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1558 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic2 _ _ fact595 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1559 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic2 _ _ fact597 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1560 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic4 _ _ fact599 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1561 : ¬(CompactSpace (sp17)) :=
  propLogic2 _ _ fact601 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1562 : LocallyCompactSpace (sp17) :=
  propLogic4 _ _ fact603 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1563 : PrespectralSpace (sp17) :=
  propLogic4 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1564 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic4 _ _ fact607 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1565 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic2 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1566 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3429 : Nonempty (sp40) := condition1549
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1567 : ¬(Finite (sp17)) :=
  propLogic2 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1568 : Countable (sp17) :=
  propLogic4 _ _ fact613 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1569 : FirstCountableTopology (sp17) :=
  propLogic4 _ _ fact615 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1570 : SecondCountableTopology (sp17) :=
  propLogic4 _ _ fact617 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1571 : BaireSpace (sp17) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1572 : T0Space (sp17) :=
  propLogic4 _ _ fact621 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1573 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic2 _ _ fact630 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1574 : ¬(T1Space (sp14)) :=
  have _h3446 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1575 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3449 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1576 : ¬(T2Space (sp14)) :=
  have _h3452 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1577 : TopologyByExample.DSpace (sp14) :=
  propLogic4 _ _ fact634 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1578 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic2 _ _ fact635 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1579 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic2 _ _ fact636 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1580 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic1 _ _ fact637 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1581 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic23 _ _ _ fact638 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1582 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic2 _ _ fact639 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1583 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic2 _ _ fact640 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1584 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic4 _ _ fact641 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1585 : ¬(CompactSpace (sp14)) :=
  propLogic2 _ _ fact642 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1586 : LocallyCompactSpace (sp14) :=
  propLogic4 _ _ fact643 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1587 : PrespectralSpace (sp14) :=
  propLogic4 _ _ fact644 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1588 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic4 _ _ fact645 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1589 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic2 _ _ fact646 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1590 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3481 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1591 : ¬(Finite (sp14)) :=
  propLogic2 _ _ fact648 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1592 : Countable (sp14) :=
  propLogic4 _ _ fact649 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1593 : FirstCountableTopology (sp14) :=
  propLogic4 _ _ fact650 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1594 : SecondCountableTopology (sp14) :=
  propLogic4 _ _ fact651 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1595 : BaireSpace (sp14) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1596 : T0Space (sp14) :=
  propLogic4 _ _ fact653 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1597 : TopologyByExample.TDSpace (sp41) :=
  propLogic4 _ _ fact654 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1598 : ¬(T1Space (sp41)) :=
  have _h3498 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1599 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3501 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1600 : ¬(T2Space (sp41)) :=
  have _h3504 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1601 : TopologyByExample.DSpace (sp41) :=
  propLogic4 _ _ fact658 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic2 _ _ fact659 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1603 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic2 _ _ fact660 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1604 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic1 _ _ fact661 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1605 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic23 _ _ _ fact662 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1606 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic2 _ _ fact663 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1607 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic2 _ _ fact664 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1608 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic4 _ _ fact665 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1609 : ¬(CompactSpace (sp41)) :=
  propLogic2 _ _ fact666 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1610 : LocallyCompactSpace (sp41) :=
  propLogic4 _ _ fact667 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1611 : PrespectralSpace (sp41) :=
  propLogic4 _ _ fact668 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1612 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic4 _ _ fact669 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1613 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic2 _ _ fact670 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1614 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3533 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1615 : ¬(Finite (sp41)) :=
  propLogic2 _ _ fact672 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1616 : Countable (sp41) :=
  propLogic4 _ _ fact673 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1617 : FirstCountableTopology (sp41) :=
  propLogic4 _ _ fact674 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1618 : SecondCountableTopology (sp41) :=
  propLogic4 _ _ fact675 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1619 : BaireSpace (sp41) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1620 : T0Space (sp41) :=
  propLogic4 _ _ fact677 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1621 : TopologyByExample.DSpace (sp55) :=
  propLogic19 _ _ _ Shared03.fact641 Shared03.fact938 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic19 _ _ _ Shared03.fact996 Shared02.fact280 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : TopologyByExample.SoberSpace (sp55) :=
  propLogic19 _ _ _ Shared03.fact995 Shared02.fact273 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1624 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic19 _ _ _ Shared02.fact329 Shared03.fact939 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1625 : BaireSpace (sp55) :=
  propLogic19 _ _ _ Shared02.fact322 Shared03.fact958 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1626 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic38 _ _ fact708 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1627 : ¬(T1Space (sp2)) :=
  propLogic10 _ _ fact1626 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1628 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic38 _ _ fact714 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1629 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1628 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1630 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic3 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1631 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3570 : Nonempty (sp38) := condition709
  propLogic9 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1632 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic21 _ _ fact1631 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1633 : ¬(T2Space (sp2)) :=
  propLogic12 _ _ _ fact1630 fact1632 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1634 : TopologyByExample.DSpace (sp2) :=
  propLogic39 _ _ fact713 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1635 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic38 _ _ fact715 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1636 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic21 _ _ fact716 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1637 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact717 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1638 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic38 _ _ fact718 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1639 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic38 _ _ fact719 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1640 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic39 _ _ fact720 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1641 : CompactSpace (sp2) :=
  propLogic39 _ _ fact721 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1642 : LocallyCompactSpace (sp2) :=
  propLogic39 _ _ fact722 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1643 : PrespectralSpace (sp2) :=
  propLogic39 _ _ fact723 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1644 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic39 _ _ fact724 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1645 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic38 _ _ fact725 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1646 : PreconnectedSpace (sp2) :=
  propLogic6 _ _ fact1630 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1647 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1645 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1648 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic33 _ _ _ fact1646 fact1647 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1649 : ¬(Finite (sp2)) :=
  propLogic38 _ _ fact727 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1650 : Countable (sp2) :=
  propLogic39 _ _ fact728 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1651 : FirstCountableTopology (sp2) :=
  propLogic39 _ _ fact729 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1652 : SecondCountableTopology (sp2) :=
  propLogic39 _ _ fact730 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1653 : BaireSpace (sp2) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1654 : T0Space (sp2) :=
  propLogic39 _ _ fact732 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1655 : TopologyByExample.TDSpace (sp20) :=
  propLogic39 _ _ fact733 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1656 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic3 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1657 : PreconnectedSpace (sp20) :=
  propLogic6 _ _ fact1656 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1658 : TopologyByExample.HasIsolatedPoint (sp20) :=
  propLogic3 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1659 : PreconnectedSpace (sp44) :=
  propLogic3 _ («conditional_rule.open-extension-connected» (X := (sp66)))
private theorem fact1660 : ¬(TotallyDisconnectedSpace (sp66)) :=
  propLogic14 _ _ _ Shared01.fact265 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1661 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic114 _ _ fact1660 («conditional_rule.open-extension-dispersion-point» (X := (sp66)))
private theorem fact1662 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic14 _ _ _ Shared01.fact250 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1663 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic2 _ _ fact1662 («conditional_rule.open-extension-completely-normal» (X := (sp66)))
private theorem fact1664 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic116 _ _ _ _ fact735 fact1661 fact1663 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1665 : ¬(TopologyByExample.BiconnectedSpace (sp20)) :=
  propLogic117 _ _ _ fact1659 fact1664 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1666 : ¬(Subsingleton (sp20)) :=
  propLogic10 _ _ fact1665 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp20)))
private theorem fact1667 : ¬(T1Space (sp20)) :=
  propLogic40 _ _ _ _ fact1657 fact1658 fact1666 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp20)))
private theorem fact1668 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic38 _ _ fact739 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1669 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic0 _ _ fact1668 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1670 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3649 : Nonempty (sp66) := condition734
  propLogic9 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1671 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic21 _ _ fact1670 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1672 : ¬(T2Space (sp20)) :=
  propLogic12 _ _ _ fact1656 fact1671 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1673 : TopologyByExample.DSpace (sp20) :=
  propLogic39 _ _ fact738 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1674 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic38 _ _ fact740 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1675 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic21 _ _ fact741 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1676 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic98 _ _ _ fact742 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1677 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic38 _ _ fact743 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1678 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic38 _ _ fact744 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1679 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic39 _ _ fact745 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1680 : CompactSpace (sp20) :=
  propLogic39 _ _ fact746 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1681 : LocallyCompactSpace (sp20) :=
  propLogic39 _ _ fact747 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1682 : PrespectralSpace (sp20) :=
  propLogic39 _ _ fact748 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1683 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic39 _ _ fact749 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic38 _ _ fact750 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1685 : ¬(IndiscreteTopology (sp20)) :=
  propLogic0 _ _ fact1684 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp20)))
private theorem fact1686 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic33 _ _ _ fact1657 fact1685 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1687 : ¬(Finite (sp20)) :=
  propLogic38 _ _ fact752 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1688 : Countable (sp20) :=
  propLogic39 _ _ fact753 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1689 : FirstCountableTopology (sp20) :=
  propLogic39 _ _ fact754 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1690 : SecondCountableTopology (sp20) :=
  propLogic39 _ _ fact755 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1691 : BaireSpace (sp20) :=
  propLogic3 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1692 : T0Space (sp20) :=
  propLogic39 _ _ fact757 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1693 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic2 _ _ Shared02.fact1097 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1694 : Nonempty (sp55) := by
  have h3697 : Nonempty TopologyByExample.NatTopScottSpace := condition759
  let : Nonempty TopologyByExample.NatTopScottSpace := h3697
  have h3696 : Nonempty (sp55) := inferInstance
  exact h3696
private theorem fact1695 : ¬(T1Space (sp27)) :=
  have _h3698 : Nonempty (sp55) := condition1694
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1696 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3701 : Nonempty (sp55) := condition1694
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1697 : ¬(T2Space (sp27)) :=
  have _h3704 : Nonempty (sp55) := condition1694
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1698 : TopologyByExample.DSpace (sp27) :=
  propLogic4 _ _ fact1621 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1699 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic4 _ _ fact1622 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1700 : TopologyByExample.SoberSpace (sp27) :=
  propLogic4 _ _ fact1623 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1701 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic2 _ _ Shared02.fact1083 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1702 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic4 _ _ fact1624 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1703 : TopologyByExample.BSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1084 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1704 : TopologyByExample.CSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1085 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1705 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1089 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1706 : CompactSpace (sp27) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1707 : LocallyCompactSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1094 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1708 : PrespectralSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1088 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1709 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic4 _ _ Shared02.fact1086 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1710 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic2 _ _ Shared02.fact1095 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1711 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3733 : Nonempty (sp55) := condition1694
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1712 : ¬(Finite (sp27)) :=
  propLogic2 _ _ Shared02.fact1091 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1713 : Countable (sp27) :=
  propLogic4 _ _ Shared02.fact1090 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1714 : FirstCountableTopology (sp27) :=
  propLogic4 _ _ Shared02.fact1092 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1715 : SecondCountableTopology (sp27) :=
  propLogic4 _ _ Shared02.fact1096 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1716 : BaireSpace (sp27) :=
  propLogic4 _ _ fact1625 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1717 : T0Space (sp27) :=
  propLogic4 _ _ Shared02.fact1098 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1718 : TopologyByExample.TDSpace (sp62) :=
  propLogic4 _ _ Shared02.fact276 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : ¬(T1Space (sp62)) :=
  have _h3750 : Nonempty TopologyByExample.KhalimskyLine := condition468
  propLogic9 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3753 : Nonempty TopologyByExample.KhalimskyLine := condition468
  propLogic9 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1721 : ¬(T2Space (sp62)) :=
  have _h3756 : Nonempty TopologyByExample.KhalimskyLine := condition468
  propLogic9 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1722 : TopologyByExample.DSpace (sp62) :=
  propLogic4 _ _ Shared03.fact938 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1723 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic4 _ _ Shared02.fact280 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1724 : TopologyByExample.SoberSpace (sp62) :=
  propLogic4 _ _ Shared02.fact273 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1725 : AlexandrovDiscrete (sp62) :=
  propLogic4 _ _ Shared03.fact110 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1726 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic4 _ _ Shared03.fact939 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1727 : TopologyByExample.BSpace (sp62) :=
  propLogic4 _ _ Shared03.fact920 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1728 : TopologyByExample.CSpace (sp62) :=
  propLogic4 _ _ Shared03.fact937 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1729 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic4 _ _ Shared03.fact112 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1730 : CompactSpace (sp62) :=
  propLogic3 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1731 : LocallyCompactSpace (sp62) :=
  propLogic4 _ _ Shared03.fact111 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : PrespectralSpace (sp62) :=
  propLogic4 _ _ Shared03.fact921 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic4 _ _ Shared03.fact92 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic2 _ _ Shared03.fact151 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3785 : Nonempty TopologyByExample.KhalimskyLine := condition468
  propLogic9 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : ¬(Finite (sp62)) :=
  propLogic2 _ _ Shared03.fact925 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : Countable (sp62) :=
  propLogic4 _ _ Shared03.fact124 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : FirstCountableTopology (sp62) :=
  propLogic4 _ _ Shared03.fact927 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : SecondCountableTopology (sp62) :=
  propLogic4 _ _ Shared03.fact942 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : BaireSpace (sp62) :=
  propLogic4 _ _ Shared03.fact958 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : T0Space (sp62) :=
  propLogic4 _ _ Shared03.fact174 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact24, realises6⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact31, fact35, fact37, fact39, fact41, fact43, fact45, fact48, fact50, fact61, fact63, fact71, fact73, fact75, fact76, fact78, fact83, fact84, fact87, fact92, fact97, fact100, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact31) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact48) (dec_false fact50) (dec_false fact61) (dec_false fact63) (dec_true fact71) (dec_false fact73) (dec_true fact75) (dec_false fact76) (dec_false fact78) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact92) (dec_false fact97) (dec_false fact100) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact106, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact107, fact108, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact113) (dec_true fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_false fact131) (dec_true fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact153, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact154, fact155, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact154) (dec_true fact155) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_false fact130) (dec_true fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact152, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact159, fact160, fact162, fact163, fact165, fact167, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact179, fact180, fact185, fact186, fact188, fact189, fact190, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact159) (dec_true fact160) (dec_true fact162) (dec_true fact163) (dec_true fact165) (dec_true fact167) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_false fact180) (dec_false fact185) (dec_false fact186) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact197, realises179⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact221, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact245, realises231⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true fact266) (dec_false fact267) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact269, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_true fact290) (dec_false fact291) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact293, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact297) (dec_true fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_true fact314) (dec_false fact315) (dec_false fact316)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact317, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact318, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact318) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_true fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact343, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact344, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact344) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_true fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_true fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact368, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact369, fact370, fact371, fact372, fact70, fact72, fact74, fact373, fact77, fact374, fact375, fact376, fact377, fact379, fact381, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact373) (dec_false fact77) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_true fact379) (dec_true fact381) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_false fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_true fact402) (dec_true fact403) (dec_false fact404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact405, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact406, fact407, fact408, fact409, fact411, fact413, fact415, fact416, fact418, fact420, fact422, fact424, fact426, fact428, fact430, fact432, fact434, fact435, fact436, fact438, fact440, fact442, fact444⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact411) (dec_false fact413) (dec_false fact415) (dec_false fact416) (dec_false fact418) (dec_false fact420) (dec_false fact422) (dec_true fact424) (dec_false fact426) (dec_true fact428) (dec_true fact430) (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact438) (dec_true fact440) (dec_true fact442) (dec_false fact444)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact446, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact447, fact448, fact449, fact450, fact410, fact412, fact414, fact451, fact417, fact419, fact421, fact423, fact425, fact427, fact429, fact431, fact433, fact452, fact453, fact437, fact439, fact441, fact443⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact410) (dec_false fact412) (dec_false fact414) (dec_false fact451) (dec_false fact417) (dec_false fact419) (dec_false fact421) (dec_true fact423) (dec_false fact425) (dec_true fact427) (dec_true fact429) (dec_false fact431) (dec_false fact433) (dec_false fact452) (dec_false fact453) (dec_false fact437) (dec_true fact439) (dec_true fact441) (dec_false fact443)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact445, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact454, fact455, fact456, fact457, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact467, fact471, fact473, fact475, fact477, fact479, fact480, fact481, fact483, fact485, fact487, fact488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_true fact467) (dec_false fact471) (dec_true fact473) (dec_true fact475) (dec_false fact477) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact483) (dec_true fact485) (dec_true fact487) (dec_false fact488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact490, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_true fact504) (dec_true fact505) (dec_false fact506) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_true fact511) (dec_true fact512) (dec_false fact513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact514, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_true fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact538, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact539, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact539) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact563, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact158, fact157, fact161, fact156, fact164, fact166, fact168, fact567, fact568, fact572, fact571, fact573, fact576, fact570, fact577, fact178, fact578, fact184, fact580, fact187, fact574, fact581, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact158) (dec_true fact157) (dec_true fact161) (dec_true fact156) (dec_true fact164) (dec_true fact166) (dec_true fact168) (dec_false fact567) (dec_false fact568) (dec_false fact572) (dec_false fact571) (dec_false fact573) (dec_false fact576) (dec_false fact570) (dec_false fact577) (dec_true fact178) (dec_false fact578) (dec_false fact184) (dec_false fact580) (dec_true fact187) (dec_true fact574) (dec_true fact581) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact196, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact582, fact583, fact584, fact585, fact587, fact589, fact591, fact592, fact594, fact596, fact598, fact600, fact602, fact604, fact606, fact608, fact610, fact611, fact612, fact614, fact616, fact618, fact620⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_false fact587) (dec_false fact589) (dec_false fact591) (dec_false fact592) (dec_false fact594) (dec_false fact596) (dec_false fact598) (dec_true fact600) (dec_false fact602) (dec_true fact604) (dec_true fact606) (dec_true fact608) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_true fact614) (dec_true fact616) (dec_true fact618) (dec_false fact620)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact622, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact623, fact624, fact625, fact626, fact586, fact588, fact590, fact627, fact593, fact595, fact597, fact599, fact601, fact603, fact605, fact607, fact609, fact628, fact629, fact613, fact615, fact617, fact619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact586) (dec_false fact588) (dec_false fact590) (dec_false fact627) (dec_false fact593) (dec_false fact595) (dec_false fact597) (dec_true fact599) (dec_false fact601) (dec_true fact603) (dec_true fact605) (dec_true fact607) (dec_false fact609) (dec_false fact628) (dec_false fact629) (dec_true fact613) (dec_true fact615) (dec_true fact617) (dec_false fact619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact621, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact630) (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_true fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_true fact641) (dec_false fact642) (dec_true fact643) (dec_true fact644) (dec_true fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_true fact649) (dec_true fact650) (dec_true fact651) (dec_false fact652)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact653, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_true fact665) (dec_false fact666) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact673) (dec_true fact674) (dec_true fact675) (dec_false fact676)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact677, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact688, fact690, fact691, fact692, fact693, fact694, fact696, fact697, fact698, fact699, fact701, fact702, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_true fact688) (dec_true fact690) (dec_true fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact696) (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact705, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact706, Shared03.fact950, Shared03.fact934, Shared03.fact955, Shared03.fact924, Shared03.fact956, Shared03.fact944, fact707, Shared03.fact941, fact687, fact689, Shared03.fact923, Shared03.fact919, Shared03.fact935, Shared03.fact922, fact695, Shared03.fact936, Shared03.fact957, Shared03.fact926, fact700, Shared03.fact928, Shared03.fact943, Shared03.fact918⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact706) (dec_false Shared03.fact950) (dec_false Shared03.fact934) (dec_false Shared03.fact955) (dec_false Shared03.fact924) (dec_false Shared03.fact956) (dec_false Shared03.fact944) (dec_true fact707) (dec_true Shared03.fact941) (dec_true fact687) (dec_true fact689) (dec_true Shared03.fact923) (dec_false Shared03.fact919) (dec_true Shared03.fact935) (dec_true Shared03.fact922) (dec_true fact695) (dec_false Shared03.fact936) (dec_false Shared03.fact957) (dec_false Shared03.fact926) (dec_true fact700) (dec_true Shared03.fact928) (dec_true Shared03.fact943) (dec_false Shared03.fact918)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact945, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact708, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact708) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_true fact729) (dec_true fact730) (dec_false fact731)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact732, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact733, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact733) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_true fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750) (dec_false fact751) (dec_false fact752) (dec_true fact753) (dec_true fact754) (dec_true fact755) (dec_false fact756)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact757, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact758, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact758) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_true fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_true fact780) (dec_true fact781) (dec_false fact782)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact783, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact784, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact784) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_true fact805) (dec_true fact806) (dec_false fact807)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact808, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact809, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact809) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact834, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact835, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact835) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_true fact848) (dec_false fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact859)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact860, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact861, fact862, fact863, fact864, fact865, fact867, fact866, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_true fact865) (dec_true fact867) (dec_true fact866) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_true fact872) (dec_false fact873) (dec_true fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_true fact883)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact884, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact885, fact887, fact888, fact889, fact891, fact894, fact893, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact913⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact885) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact891) (dec_true fact894) (dec_true fact893) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact913)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact914, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact915, fact916, fact917, fact918, fact919, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_true fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_false fact930) (dec_true fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact940, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact941, fact890, fact920, fact892, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact931, fact82, fact58, fact86, fact91, fact96, fact99, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact941) (dec_true fact890) (dec_true fact920) (dec_true fact892) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact931) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact942, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact942) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_false fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact966, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact967, fact968, fact969, fact970, fact971, fact973, fact972, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_true fact973) (dec_true fact972) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_false fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact990, realises761⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_true fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1014, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1015, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1015) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_true fact1038)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1039, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1063, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_true fact1069) (dec_true fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_true fact1084) (dec_false fact1085) (dec_true fact1086)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1087, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_true fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1111, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared02.fact300, Shared02.fact283, Shared02.fact288, Shared02.fact282, Shared02.fact309, Shared02.fact317, Shared02.fact315, Shared02.fact287, Shared02.fact313, Shared02.fact294, Shared02.fact301, Shared02.fact305, Shared02.fact303, Shared02.fact304, Shared02.fact293, Shared02.fact302, Shared02.fact312, Shared02.fact292, Shared02.fact310, Shared02.fact308, Shared02.fact311, Shared02.fact314, Shared02.fact299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared02.fact300) (dec_true Shared02.fact283) (dec_true Shared02.fact288) (dec_true Shared02.fact282) (dec_true Shared02.fact309) (dec_true Shared02.fact317) (dec_true Shared02.fact315) (dec_false Shared02.fact287) (dec_false Shared02.fact313) (dec_false Shared02.fact294) (dec_false Shared02.fact301) (dec_true Shared02.fact305) (dec_false Shared02.fact303) (dec_true Shared02.fact304) (dec_false Shared02.fact293) (dec_true Shared02.fact302) (dec_false Shared02.fact312) (dec_false Shared02.fact292) (dec_false Shared02.fact310) (dec_false Shared02.fact308) (dec_true Shared02.fact311) (dec_false Shared02.fact314) (dec_true Shared02.fact299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared02.fact316, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_true fact1116) (dec_true fact1117) (dec_true fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_true fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1135, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1159, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_true fact1164) (dec_true fact1165) (dec_true fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_true fact1182)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1183, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1184, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1184) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1210, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1211, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1211) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_true fact1236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1237, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1238, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1238) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact1250) (dec_false fact1251) (dec_true fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_true fact1260) (dec_true fact1261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1262, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1263, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1263) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_true fact1275) (dec_false fact1276) (dec_true fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_true fact1284) (dec_true fact1285) (dec_true fact1286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1287, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1288, fact1289, fact1290, fact1291, fact1292, fact1294, fact1293, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_true fact1294) (dec_true fact1293) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_true fact1299) (dec_false fact1300) (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_false fact1305) (dec_false fact1306) (dec_false fact1307) (dec_true fact1308) (dec_true fact1309) (dec_true fact1310)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1311, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_true fact1317) (dec_true fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_false fact1322) (dec_true fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1335, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared00.fact240, Shared00.fact239, Shared00.fact255, Shared00.fact259, Shared00.fact252, fact5, Shared00.fact257, Shared00.fact236, Shared00.fact256, Shared00.fact235, Shared00.fact241, Shared00.fact249, Shared00.fact245, Shared00.fact248, Shared00.fact234, Shared00.fact242, Shared00.fact253, Shared00.fact260, Shared00.fact254, Shared00.fact251, fact378, fact380, Shared00.fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared00.fact240) (dec_true Shared00.fact239) (dec_false Shared00.fact255) (dec_false Shared00.fact259) (dec_true Shared00.fact252) (dec_true fact5) (dec_true Shared00.fact257) (dec_false Shared00.fact236) (dec_false Shared00.fact256) (dec_false Shared00.fact235) (dec_false Shared00.fact241) (dec_true Shared00.fact249) (dec_false Shared00.fact245) (dec_true Shared00.fact248) (dec_false Shared00.fact234) (dec_false Shared00.fact242) (dec_false Shared00.fact253) (dec_false Shared00.fact260) (dec_false Shared00.fact254) (dec_false Shared00.fact251) (dec_true fact378) (dec_true fact380) (dec_true Shared00.fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared00.fact258, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1336, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1336) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_true fact1350) (dec_false fact1351) (dec_true fact1352) (dec_true fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1362, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1363, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1363) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_true fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_true fact1384) (dec_true fact1385) (dec_true fact1386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1387, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1388, fact1389, fact1390, fact1391, fact1392, fact1395, fact1396, fact1397, fact1399, fact1401, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1399) (dec_false fact1401) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1417, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1418, fact1419, fact1420, fact1421, fact458, fact1394, fact1393, fact1422, fact1398, fact1400, fact1402, fact466, fact470, fact472, fact474, fact476, fact478, fact1423, fact1424, fact482, fact484, fact486, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact458) (dec_true fact1394) (dec_true fact1393) (dec_false fact1422) (dec_false fact1398) (dec_false fact1400) (dec_false fact1402) (dec_true fact466) (dec_false fact470) (dec_true fact472) (dec_true fact474) (dec_false fact476) (dec_false fact478) (dec_false fact1423) (dec_false fact1424) (dec_false fact482) (dec_true fact484) (dec_true fact486) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact489, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_true fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_true fact1446) (dec_true fact1447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1448, realises952⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_true fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_true fact1470) (dec_true fact1471)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1472, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1473, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1473) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_false fact1487) (dec_false fact1488) (dec_true fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_false fact1493) (dec_true fact1494) (dec_true fact1495) (dec_true fact1496)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1497, realises960⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1498, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1498) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_true fact1503) (dec_true fact1504) (dec_true fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_false fact1515) (dec_false fact1516) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1522, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1523, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1523) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_true fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_false fact1540) (dec_false fact1541) (dec_false fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1547, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1548, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1548) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_true fact1560) (dec_false fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_false fact1565) (dec_false fact1566) (dec_false fact1567) (dec_true fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1572, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_true fact1584) (dec_false fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1596, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_true fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_true fact1608) (dec_false fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1620, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared02.fact1097, Shared02.fact1099, Shared02.fact1093, Shared02.fact1100, fact1621, fact1622, fact1623, Shared02.fact1083, fact1624, Shared02.fact1084, Shared02.fact1085, Shared02.fact1089, Shared02.fact1087, Shared02.fact1094, Shared02.fact1088, Shared02.fact1086, Shared02.fact1095, Shared02.fact1101, Shared02.fact1091, Shared02.fact1090, Shared02.fact1092, Shared02.fact1096, fact1625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared02.fact1097) (dec_false Shared02.fact1099) (dec_false Shared02.fact1093) (dec_false Shared02.fact1100) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_false Shared02.fact1083) (dec_true fact1624) (dec_true Shared02.fact1084) (dec_true Shared02.fact1085) (dec_true Shared02.fact1089) (dec_false Shared02.fact1087) (dec_true Shared02.fact1094) (dec_true Shared02.fact1088) (dec_true Shared02.fact1086) (dec_false Shared02.fact1095) (dec_false Shared02.fact1101) (dec_false Shared02.fact1091) (dec_true Shared02.fact1090) (dec_true Shared02.fact1092) (dec_true Shared02.fact1096) (dec_true fact1625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared02.fact1098, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact276, Shared03.fact949, Shared03.fact933, Shared03.fact954, Shared03.fact938, Shared02.fact280, Shared02.fact273, Shared03.fact110, Shared03.fact939, Shared03.fact920, Shared03.fact937, Shared03.fact112, Shared03.fact102, Shared03.fact111, Shared03.fact921, Shared03.fact92, Shared03.fact151, Shared03.fact932, Shared03.fact925, Shared03.fact124, Shared03.fact927, Shared03.fact942, Shared03.fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact276) (dec_false Shared03.fact949) (dec_false Shared03.fact933) (dec_false Shared03.fact954) (dec_true Shared03.fact938) (dec_true Shared02.fact280) (dec_true Shared02.fact273) (dec_true Shared03.fact110) (dec_true Shared03.fact939) (dec_true Shared03.fact920) (dec_true Shared03.fact937) (dec_true Shared03.fact112) (dec_false Shared03.fact102) (dec_true Shared03.fact111) (dec_true Shared03.fact921) (dec_true Shared03.fact92) (dec_false Shared03.fact151) (dec_false Shared03.fact932) (dec_false Shared03.fact925) (dec_true Shared03.fact124) (dec_true Shared03.fact927) (dec_true Shared03.fact942) (dec_true Shared03.fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact174, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1626, fact1627, fact1629, fact1633, fact1634, fact1628, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1643, fact1644, fact1645, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1626) (dec_false fact1627) (dec_false fact1629) (dec_false fact1633) (dec_true fact1634) (dec_false fact1628) (dec_false fact1635) (dec_false fact1636) (dec_false fact1637) (dec_false fact1638) (dec_false fact1639) (dec_true fact1640) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_true fact1644) (dec_false fact1645) (dec_false fact1648) (dec_false fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_true fact1653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1654, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1655, fact1667, fact1669, fact1672, fact1673, fact1668, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1655) (dec_false fact1667) (dec_false fact1669) (dec_false fact1672) (dec_true fact1673) (dec_false fact1668) (dec_false fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_false fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1686) (dec_false fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690) (dec_true fact1691)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1692, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1693, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1693) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_false fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_false fact1710) (dec_false fact1711) (dec_false fact1712) (dec_true fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1717, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738, fact1739, fact1740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_true fact1731) (dec_true fact1732) (dec_true fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_true fact1737) (dec_true fact1738) (dec_true fact1739) (dec_true fact1740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1741, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
