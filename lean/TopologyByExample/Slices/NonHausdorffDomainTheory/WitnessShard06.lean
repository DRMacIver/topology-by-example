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
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp9 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp13 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp14 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp31 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp35 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp43 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp45 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp50 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp52 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp53 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp55 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp56 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp57 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp60 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp61 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp63 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp64 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp66 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp11) :=
  propLogic72 _ _ _ Shared03.fact200 Shared01.fact357 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp11)) :=
  propLogic42 _ _ _ Shared01.fact334 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact215 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp11)) :=
  propLogic48 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp11) :=
  propLogic72 _ _ _ Shared03.fact212 Shared01.fact325 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ Shared03.fact217 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic72 _ _ _ fact5 Shared01.fact361 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic42 _ _ _ Shared01.fact356 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic48 _ _ _ Shared03.fact196 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact216 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact195 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact201 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic42 _ _ _ Shared01.fact322 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic42 _ _ _ Shared01.fact337 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact194 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact202 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic48 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp11)) :=
  propLogic48 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp11)) :=
  propLogic48 _ _ _ Shared03.fact211 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp11)) :=
  propLogic42 _ _ _ Shared01.fact331 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp11)) :=
  propLogic42 _ _ _ Shared01.fact354 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp11)) :=
  propLogic42 _ _ _ Shared01.fact306 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp11) :=
  propLogic72 _ _ _ Shared03.fact218 Shared01.fact359 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact25 h56
    exact h55
private theorem fact27 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp65) :=
  propLogic33 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp65) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp65)))
private theorem fact30 : TopologyByExample.TDSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact200 Shared03.fact645 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp23) :=
  propLogic76 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp66) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp66) := (by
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
private theorem fact34 : ¬(T1Space (sp50)) :=
  have _h68 : Nonempty (sp66) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic42 _ _ _ Shared02.fact150 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp23)) :=
  propLogic64 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h75 : Nonempty (sp66) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic56 _ _ _ Shared03.fact215 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic64 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact38 : ¬(T2Space (sp50)) :=
  have _h81 : Nonempty (sp66) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact219 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic64 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp50)) :=
  have _h87 : Nonempty (sp66) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic42 _ _ _ Shared03.fact635 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic64 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have _h93 : Nonempty (sp66) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic47 _ _ _ _ _ Shared03.fact947 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic64 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have _h99 : Nonempty (sp66) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic42 _ _ _ Shared03.fact948 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic64 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp65)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp65)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic61 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp65)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic61 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp65) :=
  propLogic35 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic36 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp65)) :=
  propLogic6 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp65)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp65)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic61 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic11 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp65)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic61 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp65) :=
  propLogic101 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp65) :=
  propLogic29 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp65) :=
  propLogic2 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp65)))
private theorem fact68 : LocallyCompactSpace (sp65) :=
  propLogic46 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp65)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp65)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact209 Shared03.fact631 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic76 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact72 : ¬(CompactSpace (sp50)) :=
  have _h147 : Nonempty (sp66) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp23)) :=
  propLogic64 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact74 : LocallyCompactSpace (sp50) :=
  propLogic46 _ _ _ Shared03.fact208 Shared03.fact630 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic76 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic61 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h159 : Nonempty (sp66) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic68 _ _ _ _ _ Shared03.fact202 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic64 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic36 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic61 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic61 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp65)) :=
  propLogic34 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp23)) :=
  propLogic61 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp65)) :=
  propLogic34 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp23)) :=
  propLogic61 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic25 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp65)) :=
  propLogic116 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic61 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp65)) :=
  propLogic36 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp23)) :=
  propLogic61 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact101 : ¬(BaireSpace (sp50)) :=
  have _h201 : Nonempty (sp66) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic69 _ _ _ _ _ _ _ Shared03.fact961 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp23)) :=
  propLogic64 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp65) :=
  propLogic33 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp50) :=
  propLogic46 _ _ _ Shared03.fact218 Shared03.fact644 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp23) :=
  propLogic76 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic75 _ _ _ Shared03.fact838 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact108 : ¬(T1Space (sp20)) :=
  propLogic75 _ _ _ Shared02.fact550 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h220
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h219 : Nonempty (sp66) := condition32
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic63 _ _ _ Shared03.fact724 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic74 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact112 : ¬(T2Space (sp42)) :=
  have _h226 : Nonempty (sp66) := condition32
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared03.fact748 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(T2Space (sp20)) :=
  propLogic74 _ _ _ fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact114 : TopologyByExample.DSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact212 Shared03.fact719 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : TopologyByExample.DSpace (sp20) :=
  propLogic73 _ _ _ Shared03.fact831 fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  have _h236 : Nonempty (sp66) := condition32
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic86 _ _ _ _ _ Shared03.fact723 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic74 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  have _h242 : Nonempty (sp66) := condition32
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared03.fact729 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic74 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp42)) :=
  have _h248 : Nonempty (sp66) := condition32
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared01.fact429 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic74 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  have _h254 : Nonempty (sp66) := condition32
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic86 _ _ _ _ _ Shared01.fact736 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic74 _ _ _ fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp42)) :=
  have _h260 : Nonempty (sp66) := condition32
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared01.fact433 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic74 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp42)) :=
  have _h266 : Nonempty (sp66) := condition32
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared01.fact432 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic74 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact209 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic73 _ _ _ Shared03.fact828 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact130 : ¬(CompactSpace (sp42)) :=
  have _h276 : Nonempty (sp66) := condition32
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(CompactSpace (sp20)) :=
  propLogic74 _ _ _ fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact132 : LocallyCompactSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact208 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : LocallyCompactSpace (sp20) :=
  propLogic73 _ _ _ Shared03.fact821 fact132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact134 : ¬(PrespectralSpace (sp42)) :=
  have _h286 : Nonempty (sp66) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact194 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(PrespectralSpace (sp20)) :=
  propLogic74 _ _ _ fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp42)) :=
  have _h292 : Nonempty (sp66) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic66 _ _ _ _ _ Shared03.fact202 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic74 _ _ _ fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  have _h298 : Nonempty (sp66) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic74 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h304 : Nonempty (sp66) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared03.fact752 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic74 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact142 : ¬(Finite (sp42)) :=
  have _h310 : Nonempty (sp66) := condition32
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic64 _ _ _ Shared00.fact14 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(Finite (sp20)) :=
  propLogic74 _ _ _ fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact144 : ¬(Countable (sp42)) :=
  have _h316 : Nonempty (sp66) := condition32
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic61 _ _ _ Shared03.fact211 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(Countable (sp20)) :=
  propLogic74 _ _ _ fact144 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact146 : ¬(FirstCountableTopology (sp42)) :=
  have _h322 : Nonempty (sp66) := condition32
  propLogic36 _ _ Shared03.fact721 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(FirstCountableTopology (sp20)) :=
  propLogic74 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact148 : ¬(SecondCountableTopology (sp42)) :=
  have _h327 : Nonempty (sp66) := condition32
  propLogic36 _ _ Shared03.fact727 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp20)) :=
  propLogic74 _ _ _ fact148 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact150 : ¬(BaireSpace (sp42)) :=
  have _h332 : Nonempty (sp66) := condition32
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic87 _ _ _ _ _ _ _ Shared03.fact701 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(BaireSpace (sp20)) :=
  propLogic74 _ _ _ fact150 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact152 : T0Space (sp42) :=
  propLogic62 _ _ _ Shared03.fact218 Shared03.fact736 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp20) :=
  propLogic73 _ _ _ Shared03.fact830 fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp42)))
private theorem fact154 : TopologyByExample.TDSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact200 Shared03.fact734 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : T1Space (sp42) :=
  propLogic62 _ _ _ Shared03.fact199 Shared03.fact718 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.TDSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact53 fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T1Space (sp60) :=
  propLogic72 _ _ _ Shared00.fact49 fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact162 : TopologyByExample.KCSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact39 fact161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : T2Space (sp60) :=
  propLogic72 _ _ _ Shared00.fact38 fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : TopologyByExample.DSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact50 fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact55 fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact169 : TopologyByExample.SoberSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact47 fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic48 _ _ _ Shared00.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompactSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(PrespectralSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic72 _ _ _ Shared00.fact40 fact178 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic48 _ _ _ Shared00.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact182 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic42 _ _ _ fact184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(Finite (sp60)) :=
  propLogic48 _ _ _ Shared00.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact188 : Countable (sp60) :=
  propLogic72 _ _ _ Shared00.fact29 fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp60)) :=
  propLogic48 _ _ _ Shared00.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp60)) :=
  propLogic48 _ _ _ Shared00.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact192 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic43 _ _ _ _ fact187 fact157 fact191 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.KirchSpace := by
  have h412 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h412
private theorem fact194 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h413 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(BaireSpace (sp60)) :=
  propLogic42 _ _ _ fact194 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact196 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : T0Space (sp60) :=
  propLogic72 _ _ _ Shared00.fact36 fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : TopologyByExample.TDSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact111 Shared03.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : T1Space (sp38) :=
  propLogic73 _ _ _ Shared02.fact94 Shared03.fact612 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact600 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(T2Space (sp38)) :=
  propLogic74 _ _ _ Shared03.fact614 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : TopologyByExample.DSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact120 Shared03.fact593 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic75 _ _ _ Shared02.fact98 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact124 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact105 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact112 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact116 Shared03.fact589 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(CompactSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact114 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : LocallyCompactSpace (sp38) :=
  propLogic73 _ _ _ Shared02.fact115 Shared03.fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(PrespectralSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact104 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact123 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact103 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(Finite (sp38)) :=
  propLogic75 _ _ _ Shared02.fact121 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact217 : ¬(Countable (sp38)) :=
  propLogic75 _ _ _ Shared02.fact119 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact218 : FirstCountableTopology (sp38) :=
  propLogic73 _ _ _ Shared02.fact122 Shared03.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact219 : ¬(SecondCountableTopology (sp38)) :=
  propLogic75 _ _ _ Shared02.fact125 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact220 : ¬(BaireSpace (sp38)) :=
  propLogic74 _ _ _ Shared03.fact575 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact221 : T0Space (sp38) :=
  propLogic73 _ _ _ Shared02.fact127 Shared03.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact222 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h469 : Nonempty (sp66) := condition32
  have _h470 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact196 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h473 : Nonempty (sp66) := condition32
  have _h474 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic49 _ _ _ _ _ Shared03.fact216 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h477 : Nonempty (sp66) := condition32
  have _h478 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact195 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact225 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h481 : Nonempty (sp66) := condition32
  have _h482 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact201 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact226 : ¬(PrespectralSpace (sp50)) :=
  have _h485 : Nonempty (sp66) := condition32
  have _h486 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact194 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h489 : Nonempty (sp66) := condition32
  have _h490 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h493 : Nonempty (sp66) := condition32
  have _h494 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact229 : ¬(Finite (sp50)) :=
  have _h497 : Nonempty (sp66) := condition32
  have _h498 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact214 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact230 : ¬(Countable (sp50)) :=
  have _h501 : Nonempty (sp66) := condition32
  have _h502 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic48 _ _ _ Shared03.fact211 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact231 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact232 : FirstCountableTopology (sp50) :=
  propLogic46 _ _ _ fact231 Shared03.fact637 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact233 : SecondCountableTopology (sp66) :=
  have h509 : Finite Bool := inferInstance
  let : Finite Bool := h509
  have h510 : Countable Bool := (by
    let I := Bool
    let h_finite := h509
    exact (inferInstance))
  let : Countable Bool := h510
  (by
    let I := Bool
    let h_finite := h509
    let h_countable := h510
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact234 : SecondCountableTopology (sp50) :=
  propLogic46 _ _ _ fact233 Shared03.fact641 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact235 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : ¬(T1Space (sp31)) :=
  propLogic74 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact215 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : ¬(T2Space (sp31)) :=
  propLogic75 _ _ _ Shared03.fact219 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : TopologyByExample.DSpace (sp31) :=
  propLogic73 _ _ _ Shared03.fact212 Shared01.fact497 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic75 _ _ _ Shared03.fact196 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact216 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact195 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact201 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic73 _ _ _ Shared03.fact209 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(CompactSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : LocallyCompactSpace (sp31) :=
  propLogic73 _ _ _ Shared03.fact208 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(PrespectralSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact194 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact250 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact202 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact251 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact213 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic75 _ _ _ Shared03.fact220 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(Finite (sp31)) :=
  propLogic75 _ _ _ Shared03.fact214 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(Countable (sp31)) :=
  propLogic75 _ _ _ Shared03.fact211 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : FirstCountableTopology (sp31) :=
  propLogic73 _ _ _ fact231 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : SecondCountableTopology (sp31) :=
  propLogic73 _ _ _ fact233 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(BaireSpace (sp31)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : T0Space (sp31) :=
  propLogic73 _ _ _ Shared03.fact218 Shared01.fact506 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic75 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact260 : ¬(T1Space (sp6)) :=
  propLogic75 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact261 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic75 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact262 : ¬(T2Space (sp6)) :=
  propLogic75 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact263 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact354 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact264 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic74 _ _ _ fact263 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact372 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic74 _ _ _ fact265 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact267 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact365 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact268 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic74 _ _ _ fact267 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact269 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic75 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact270 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact363 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic74 _ _ _ fact270 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact272 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact345 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic74 _ _ _ fact272 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact274 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact347 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic74 _ _ _ fact274 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact276 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic73 _ _ _ Shared03.fact171 Shared02.fact351 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic73 _ _ _ Shared03.fact491 fact276 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact278 : ¬(CompactSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact279 : ¬(CompactSpace (sp6)) :=
  propLogic74 _ _ _ fact278 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact280 : LocallyCompactSpace (sp26) :=
  propLogic73 _ _ _ Shared03.fact170 Shared02.fact360 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : LocallyCompactSpace (sp6) :=
  propLogic73 _ _ _ Shared03.fact472 fact280 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact282 : PrespectralSpace (sp26) :=
  propLogic73 _ _ _ Shared03.fact168 Shared02.fact350 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : PrespectralSpace (sp6) :=
  propLogic73 _ _ _ Shared03.fact487 fact282 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact348 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic74 _ _ _ fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic74 _ _ _ fact286 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic75 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact289 : ¬(Finite (sp6)) :=
  propLogic75 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact290 : ¬(Countable (sp26)) :=
  propLogic74 _ _ _ Shared02.fact353 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(Countable (sp6)) :=
  propLogic74 _ _ _ fact290 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact292 : FirstCountableTopology (sp26) :=
  propLogic73 _ _ _ Shared03.fact175 Shared02.fact357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : FirstCountableTopology (sp6) :=
  propLogic73 _ _ _ Shared03.fact504 fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact294 : SecondCountableTopology (sp26) :=
  propLogic73 _ _ _ Shared03.fact185 Shared02.fact364 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : SecondCountableTopology (sp6) :=
  propLogic73 _ _ _ Shared03.fact503 fact294 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact296 : ¬(BaireSpace (sp26)) :=
  propLogic74 _ _ _ Shared02.fact346 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : ¬(BaireSpace (sp6)) :=
  propLogic74 _ _ _ fact296 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact298 : T0Space (sp26) :=
  propLogic73 _ _ _ Shared03.fact188 Shared02.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : T0Space (sp6) :=
  propLogic73 _ _ _ Shared03.fact460 fact298 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact300 : TopologyByExample.TDSpace (sp26) :=
  propLogic73 _ _ _ Shared03.fact189 Shared02.fact367 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(T1Space (sp26)) :=
  propLogic75 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact302 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(T2Space (sp26)) :=
  propLogic75 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic74 _ _ _ Shared02.fact344 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact305 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic75 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : ¬(Finite (sp26)) :=
  propLogic75 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact308 : ¬(T1Space (sp9)) :=
  propLogic48 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact309 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact310 : ¬(T2Space (sp9)) :=
  propLogic48 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact311 : TopologyByExample.DSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact173 Shared03.fact592 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact312 : TopologyByExample.DSpace (sp9) :=
  propLogic72 _ _ _ Shared01.fact497 fact311 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact314 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact315 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic48 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact317 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact318 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact319 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact171 Shared03.fact588 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact320 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared01.fact495 fact319 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition321 : Nonempty TopologyByExample.KhalimskyLine := by
  have h686 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition322 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h688 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h688
private theorem fact323 : ¬(CompactSpace (sp49)) :=
  have _h687 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic61 _ _ _ Shared03.fact167 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact324 : ¬(CompactSpace (sp9)) :=
  propLogic42 _ _ _ fact323 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact325 : LocallyCompactSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact170 Shared03.fact587 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : LocallyCompactSpace (sp9) :=
  propLogic72 _ _ _ Shared01.fact501 fact325 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact327 : PrespectralSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact168 Shared03.fact583 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact328 : PrespectralSpace (sp9) :=
  propLogic72 _ _ _ Shared01.fact494 fact327 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact329 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h702 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic60 _ _ _ _ _ Shared03.fact577 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact330 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic42 _ _ _ fact329 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h708 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h709 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact602 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact332 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic42 _ _ _ fact331 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact333 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact510 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact334 : ¬(Finite (sp9)) :=
  propLogic48 _ _ _ Shared01.fact498 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact335 : ¬(Countable (sp49)) :=
  have _h718 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact590 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact336 : ¬(Countable (sp9)) :=
  propLogic42 _ _ _ fact335 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact337 : FirstCountableTopology (sp49) :=
  propLogic62 _ _ _ Shared03.fact175 Shared03.fact597 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact338 : FirstCountableTopology (sp9) :=
  propLogic72 _ _ _ Shared01.fact499 fact337 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact339 : SecondCountableTopology (sp49) :=
  propLogic62 _ _ _ Shared03.fact185 Shared03.fact596 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact340 : SecondCountableTopology (sp9) :=
  propLogic72 _ _ _ Shared01.fact503 fact339 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact341 : ¬(BaireSpace (sp9)) :=
  propLogic48 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact342 : T0Space (sp49) :=
  propLogic62 _ _ _ Shared03.fact188 Shared03.fact610 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact343 : T0Space (sp9) :=
  propLogic72 _ _ _ Shared01.fact506 fact342 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact344 : TopologyByExample.TDSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact189 Shared03.fact609 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : ¬(T1Space (sp34)) :=
  propLogic75 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : ¬(T2Space (sp34)) :=
  propLogic75 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : TopologyByExample.DSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact173 Shared03.fact593 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact350 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact607 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact351 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic74 _ _ _ Shared03.fact567 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact605 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact570 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact354 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact576 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact355 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact171 Shared03.fact589 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact356 : ¬(CompactSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact357 : LocallyCompactSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact170 Shared03.fact601 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact358 : PrespectralSpace (sp34) :=
  propLogic73 _ _ _ Shared03.fact168 Shared03.fact584 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact359 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic75 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact362 : ¬(Finite (sp34)) :=
  propLogic75 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact363 : ¬(Countable (sp34)) :=
  propLogic74 _ _ _ Shared03.fact591 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact364 : FirstCountableTopology (sp34) :=
  propLogic73 _ _ _ Shared03.fact175 Shared03.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact365 : SecondCountableTopology (sp34) :=
  propLogic73 _ _ _ Shared03.fact185 Shared03.fact606 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact366 : ¬(BaireSpace (sp34)) :=
  propLogic74 _ _ _ Shared03.fact575 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact367 : T0Space (sp34) :=
  propLogic73 _ _ _ Shared03.fact188 Shared03.fact611 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact368 : TopologyByExample.TDSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact422 Shared03.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact369 : ¬(T1Space (sp58)) :=
  propLogic42 _ _ _ Shared02.fact150 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact370 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic42 _ _ _ Shared02.fact143 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact371 : ¬(T2Space (sp58)) :=
  propLogic42 _ _ _ Shared02.fact151 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(TopologyByExample.DSpace (sp58)) :=
  propLogic42 _ _ _ Shared03.fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact373 : ¬(TopologyByExample.WellFilteredSpace (sp58)) :=
  propLogic42 _ _ _ Shared03.fact947 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : ¬(TopologyByExample.SoberSpace (sp58)) :=
  propLogic42 _ _ _ Shared03.fact948 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact375 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic48 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact376 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic48 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact377 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact378 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact379 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : ¬(CompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact382 : ¬(PrespectralSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact383 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic72 _ _ _ Shared03.fact371 Shared03.fact966 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic48 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact385 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(Finite (sp58)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(Countable (sp58)) :=
  propLogic48 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : FirstCountableTopology (sp58) :=
  propLogic72 _ _ _ Shared03.fact401 Shared03.fact637 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : SecondCountableTopology (sp58) :=
  propLogic72 _ _ _ Shared03.fact400 Shared03.fact641 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : ¬(BaireSpace (sp58)) :=
  propLogic42 _ _ _ Shared03.fact961 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : T0Space (sp58) :=
  propLogic72 _ _ _ Shared03.fact425 Shared03.fact644 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact392 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact393 : ¬(T1Space (sp40)) :=
  propLogic74 _ _ _ Shared01.fact507 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact394 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact500 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact395 : ¬(T2Space (sp40)) :=
  propLogic74 _ _ _ Shared01.fact508 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact396 : TopologyByExample.DSpace (sp40) :=
  propLogic73 _ _ _ Shared03.fact392 Shared01.fact497 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact398 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact399 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic75 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact400 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic75 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact401 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic75 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic75 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(CompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic75 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(PrespectralSpace (sp40)) :=
  propLogic75 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic73 _ _ _ Shared03.fact371 Shared01.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic75 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic75 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(Finite (sp40)) :=
  propLogic75 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : ¬(Countable (sp40)) :=
  propLogic75 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : FirstCountableTopology (sp40) :=
  propLogic73 _ _ _ Shared03.fact401 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : SecondCountableTopology (sp40) :=
  propLogic73 _ _ _ Shared03.fact400 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(BaireSpace (sp40)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : T0Space (sp40) :=
  propLogic73 _ _ _ Shared03.fact425 Shared01.fact506 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : TopologyByExample.TDSpace (sp46) :=
  propLogic72 _ _ _ Shared03.fact422 Shared02.fact284 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact417 : ¬(T1Space (sp46)) :=
  propLogic42 _ _ _ Shared02.fact287 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact418 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic42 _ _ _ Shared02.fact277 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact419 : ¬(T2Space (sp46)) :=
  propLogic42 _ _ _ Shared02.fact288 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact420 : TopologyByExample.DSpace (sp46) :=
  propLogic72 _ _ _ Shared03.fact392 Shared02.fact269 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact421 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic42 _ _ _ Shared02.fact289 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact422 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic42 _ _ _ Shared02.fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact423 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic48 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact424 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic48 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact425 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact426 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact427 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic48 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact428 : ¬(CompactSpace (sp46)) :=
  propLogic48 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact429 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic48 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact430 : ¬(PrespectralSpace (sp46)) :=
  propLogic48 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact431 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic72 _ _ _ Shared03.fact371 Shared02.fact262 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact432 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic48 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact433 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact434 : ¬(Finite (sp46)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact435 : ¬(Countable (sp46)) :=
  propLogic48 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact436 : FirstCountableTopology (sp46) :=
  propLogic72 _ _ _ Shared03.fact401 Shared02.fact276 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact437 : SecondCountableTopology (sp46) :=
  propLogic72 _ _ _ Shared03.fact400 Shared02.fact282 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact438 : ¬(BaireSpace (sp46)) :=
  propLogic42 _ _ _ Shared02.fact258 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact439 : T0Space (sp46) :=
  propLogic72 _ _ _ Shared03.fact425 Shared02.fact286 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact440 : T1Space (sp64) :=
  propLogic76 _ _ _ Shared03.fact387 Shared03.fact359 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact441 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact442 : ¬(T2Space (sp64)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact443 : ¬(CompactSpace (sp64)) :=
  propLogic61 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact444 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact445 : ¬(BaireSpace (sp64)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact446 : TopologyByExample.TDSpace (sp36) :=
  propLogic40 _ _ fact368 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition447 : Nonempty (sp58) := by
  have h944 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h944
  have h943 : Nonempty (sp58) := inferInstance
  exact h943
private theorem fact448 : ¬(T1Space (sp36)) :=
  have _h945 : Nonempty (sp58) := condition447
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact449 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h948 : Nonempty (sp58) := condition447
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact450 : ¬(T2Space (sp36)) :=
  have _h951 : Nonempty (sp58) := condition447
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact451 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic39 _ _ fact372 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact452 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic39 _ _ fact373 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact453 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic39 _ _ fact374 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact454 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic39 _ _ fact375 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact455 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic39 _ _ fact376 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact456 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic39 _ _ fact377 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact457 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic39 _ _ fact378 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact458 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic39 _ _ fact379 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact459 : CompactSpace (sp36) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact460 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic39 _ _ fact381 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact461 : ¬(PrespectralSpace (sp36)) :=
  propLogic39 _ _ fact382 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact462 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic40 _ _ fact383 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic39 _ _ fact384 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact464 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h980 : Nonempty (sp58) := condition447
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact465 : ¬(Finite (sp36)) :=
  propLogic39 _ _ fact386 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact466 : ¬(Countable (sp36)) :=
  propLogic39 _ _ fact387 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact467 : FirstCountableTopology (sp36) :=
  propLogic40 _ _ fact388 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact468 : SecondCountableTopology (sp36) :=
  propLogic40 _ _ fact389 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact469 : ¬(BaireSpace (sp36)) :=
  propLogic39 _ _ fact390 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact470 : T0Space (sp36) :=
  propLogic40 _ _ fact391 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact471 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic39 _ _ fact392 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition472 : Nonempty (CofiniteTopology ℕ) := by
  have h1000 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1000
  have h999 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1000
    exact (inferInstance))
  exact h999
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition473 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1002 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1002
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition474 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1001 : Nonempty (CofiniteTopology ℕ) := condition472
  let : Nonempty (CofiniteTopology ℕ) := h1001
  have h1003 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h1003
  have h998 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h998
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition475 : Nonempty (sp40) := by
  have h1004 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition474
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1004
  have h997 : Nonempty (sp40) := inferInstance
  exact h997
private theorem fact476 : ¬(T1Space (sp21)) :=
  have _h1005 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact477 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h1008 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact478 : ¬(T2Space (sp21)) :=
  have _h1011 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact479 : TopologyByExample.DSpace (sp21) :=
  propLogic40 _ _ fact396 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic39 _ _ fact397 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact481 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic39 _ _ fact398 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact482 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic39 _ _ fact399 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact483 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic39 _ _ fact400 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact484 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic39 _ _ fact401 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact485 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic39 _ _ fact402 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (sp21)) :=
  propLogic39 _ _ fact403 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact487 : CompactSpace (sp21) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact488 : ¬(LocallyCompactSpace (sp21)) :=
  propLogic39 _ _ fact405 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact489 : ¬(PrespectralSpace (sp21)) :=
  propLogic39 _ _ fact406 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact490 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic40 _ _ fact407 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact491 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic39 _ _ fact408 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact492 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h1040 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact493 : ¬(Finite (sp21)) :=
  propLogic39 _ _ fact410 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact494 : ¬(Countable (sp21)) :=
  propLogic39 _ _ fact411 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact495 : FirstCountableTopology (sp21) :=
  propLogic40 _ _ fact412 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact496 : SecondCountableTopology (sp21) :=
  propLogic40 _ _ fact413 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact497 : ¬(BaireSpace (sp21)) :=
  propLogic39 _ _ fact414 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact498 : T0Space (sp21) :=
  propLogic40 _ _ fact415 («conditional_rule.open-extension-t0» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition499 : Nonempty (sp64) := by
  have h1056 : Nonempty (CofiniteTopology ℕ) := condition472
  let : Nonempty (CofiniteTopology ℕ) := h1056
  have h1055 : Nonempty (sp64) := inferInstance
  exact h1055
private theorem fact500 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1057 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact501 : ¬(T2Space (sp47)) :=
  have _h1060 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1063 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact503 : ¬(BaireSpace (sp47)) :=
  propLogic39 _ _ fact445 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact504 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact505 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1070 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact506 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact504 fact505 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact507 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact157 fact506 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact508 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact158 fact507 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact509 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact156 fact182 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact510 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact509 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact511 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact512 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact513 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact168 fact510 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact514 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact515 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic119 _ _ _ _ fact514 fact156 fact182 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact516 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact515 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact517 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact518 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact516 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact519 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ fact191 fact505 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact520 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact196 fact519 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact521 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic19 _ _ _ fact187 fact514 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact522 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic75 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact523 : ¬(T1Space (sp14)) :=
  propLogic75 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact524 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic75 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact525 : ¬(T2Space (sp14)) :=
  propLogic75 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact526 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact636 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact527 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic74 _ _ _ fact526 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact528 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact529 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic74 _ _ _ fact528 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact530 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact643 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact531 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic74 _ _ _ fact530 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact532 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic75 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact533 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact640 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic74 _ _ _ fact533 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact535 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact619 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact536 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic74 _ _ _ fact535 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact537 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact621 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact538 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic74 _ _ _ fact537 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact539 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic73 _ _ _ Shared03.fact171 Shared03.fact632 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact540 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact491 fact539 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact541 : ¬(CompactSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact542 : ¬(CompactSpace (sp14)) :=
  propLogic74 _ _ _ fact541 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact543 : LocallyCompactSpace (sp39) :=
  propLogic73 _ _ _ Shared03.fact170 Shared03.fact639 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact544 : LocallyCompactSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact472 fact543 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact545 : PrespectralSpace (sp39) :=
  propLogic73 _ _ _ Shared03.fact168 Shared03.fact628 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact546 : PrespectralSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact487 fact545 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact547 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic73 _ _ _ Shared03.fact164 Shared03.fact624 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact548 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic73 _ _ _ Shared03.fact965 fact547 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact549 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic74 _ _ _ fact549 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic75 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact552 : ¬(Finite (sp14)) :=
  propLogic75 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact553 : Countable (sp39) :=
  propLogic73 _ _ _ Shared03.fact172 Shared03.fact634 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact554 : Countable (sp14) :=
  propLogic73 _ _ _ Shared03.fact502 fact553 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact555 : FirstCountableTopology (sp39) :=
  propLogic73 _ _ _ Shared03.fact175 Shared03.fact638 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : FirstCountableTopology (sp14) :=
  propLogic73 _ _ _ Shared03.fact504 fact555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact557 : SecondCountableTopology (sp39) :=
  propLogic73 _ _ _ Shared03.fact185 Shared03.fact642 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : SecondCountableTopology (sp14) :=
  propLogic73 _ _ _ Shared03.fact503 fact557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact559 : ¬(BaireSpace (sp39)) :=
  propLogic74 _ _ _ Shared03.fact620 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(BaireSpace (sp14)) :=
  propLogic74 _ _ _ fact559 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact561 : T0Space (sp39) :=
  propLogic73 _ _ _ Shared03.fact188 Shared03.fact647 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : T0Space (sp14) :=
  propLogic73 _ _ _ Shared03.fact460 fact561 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact563 : TopologyByExample.TDSpace (sp39) :=
  propLogic73 _ _ _ Shared03.fact189 Shared03.fact646 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(T1Space (sp39)) :=
  propLogic75 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact565 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : ¬(T2Space (sp39)) :=
  propLogic75 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact567 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic74 _ _ _ Shared03.fact618 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic75 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact569 : ¬(Finite (sp39)) :=
  propLogic75 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact505 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(T1Space (sp37)) :=
  propLogic75 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact572 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact179 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(T2Space (sp37)) :=
  propLogic75 _ _ _ Shared03.fact192 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : TopologyByExample.DSpace (sp37) :=
  propLogic73 _ _ _ Shared03.fact173 Shared01.fact497 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact509 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic74 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact502 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact490 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic73 _ _ _ Shared03.fact171 Shared01.fact495 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(CompactSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : LocallyCompactSpace (sp37) :=
  propLogic73 _ _ _ Shared03.fact170 Shared01.fact501 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : PrespectralSpace (sp37) :=
  propLogic73 _ _ _ Shared03.fact168 Shared01.fact494 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic73 _ _ _ Shared03.fact164 Shared01.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic75 _ _ _ Shared03.fact178 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(Finite (sp37)) :=
  propLogic75 _ _ _ Shared03.fact174 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : Countable (sp37) :=
  propLogic73 _ _ _ Shared03.fact172 Shared01.fact496 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : FirstCountableTopology (sp37) :=
  propLogic73 _ _ _ Shared03.fact175 Shared01.fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : SecondCountableTopology (sp37) :=
  propLogic73 _ _ _ Shared03.fact185 Shared01.fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : ¬(BaireSpace (sp37)) :=
  propLogic74 _ _ _ Shared01.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : T0Space (sp37) :=
  propLogic73 _ _ _ Shared03.fact188 Shared01.fact506 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : TopologyByExample.TDSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact189 Shared03.fact414 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact595 : ¬(T1Space (sp63)) :=
  propLogic61 _ _ _ Shared03.fact191 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact596 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic64 _ _ _ Shared02.fact479 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact597 : ¬(T2Space (sp63)) :=
  propLogic64 _ _ _ Shared02.fact489 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact598 : TopologyByExample.DSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact173 Shared03.fact360 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact600 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact362 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact601 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic64 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact602 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact415 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact603 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact364 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact604 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact171 Shared03.fact586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact606 : ¬(CompactSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact167 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact607 : LocallyCompactSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact170 Shared03.fact585 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact608 : PrespectralSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact168 Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic76 _ _ _ Shared03.fact164 Shared03.fact373 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic61 _ _ _ Shared03.fact180 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic64 _ _ _ Shared02.fact493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(Finite (sp63)) :=
  propLogic64 _ _ _ Shared03.fact397 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : Countable (sp63) :=
  propLogic76 _ _ _ Shared03.fact172 Shared03.fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : FirstCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact175 Shared03.fact403 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : SecondCountableTopology (sp63) :=
  propLogic76 _ _ _ Shared03.fact185 Shared03.fact402 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : ¬(BaireSpace (sp63)) :=
  propLogic64 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : T0Space (sp63) :=
  propLogic76 _ _ _ Shared03.fact188 Shared03.fact426 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic75 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact619 : ¬(T1Space (sp28)) :=
  propLogic75 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic75 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact621 : ¬(T2Space (sp28)) :=
  propLogic75 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact622 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact827 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact862 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact848 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic75 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact626 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact976 Shared02.fact844 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact627 : TopologyByExample.BSpace (sp56) :=
  propLogic72 _ _ _ Shared03.fact159 Shared03.fact959 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact628 : TopologyByExample.BSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact468 fact627 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact629 : TopologyByExample.CSpace (sp56) :=
  propLogic72 _ _ _ Shared03.fact163 Shared03.fact963 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : TopologyByExample.CSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact471 fact629 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact491 Shared02.fact826 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact632 : ¬(CompactSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact819 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact633 : LocallyCompactSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact472 Shared02.fact838 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact634 : PrespectralSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact487 Shared02.fact823 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact635 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic72 _ _ _ Shared03.fact164 Shared03.fact966 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact636 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic73 _ _ _ Shared03.fact965 fact635 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact637 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact840 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact638 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic75 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact639 : ¬(Finite (sp28)) :=
  propLogic75 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact640 : Countable (sp56) :=
  propLogic72 _ _ _ Shared03.fact172 Shared03.fact633 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact641 : Countable (sp28) :=
  propLogic73 _ _ _ Shared03.fact502 fact640 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact642 : FirstCountableTopology (sp28) :=
  propLogic73 _ _ _ Shared03.fact504 Shared02.fact831 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact643 : SecondCountableTopology (sp28) :=
  propLogic73 _ _ _ Shared03.fact503 Shared02.fact847 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact644 : ¬(BaireSpace (sp28)) :=
  propLogic74 _ _ _ Shared02.fact815 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact645 : T0Space (sp28) :=
  propLogic73 _ _ _ Shared03.fact460 Shared02.fact851 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp56)))
private theorem fact646 : TopologyByExample.TDSpace (sp56) :=
  propLogic72 _ _ _ Shared03.fact189 Shared03.fact645 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact647 : AlexandrovDiscrete (sp56) :=
  propLogic72 _ _ _ Shared03.fact158 Shared03.fact629 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact648 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic39 _ _ fact570 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition649 : Nonempty (sp37) := by
  have h1356 : Nonempty TopologyByExample.KhalimskyLine := condition321
  let : Nonempty TopologyByExample.KhalimskyLine := h1356
  have h1355 : Nonempty (sp37) := inferInstance
  exact h1355
private theorem fact650 : ¬(T1Space (sp17)) :=
  have _h1357 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1360 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact652 : ¬(T2Space (sp17)) :=
  have _h1363 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact653 : TopologyByExample.DSpace (sp17) :=
  propLogic40 _ _ fact574 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic39 _ _ fact575 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic39 _ _ fact576 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact656 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic39 _ _ fact577 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic39 _ _ fact578 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic39 _ _ fact579 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic39 _ _ fact580 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic40 _ _ fact581 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact661 : CompactSpace (sp17) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact662 : LocallyCompactSpace (sp17) :=
  propLogic40 _ _ fact583 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact663 : PrespectralSpace (sp17) :=
  propLogic40 _ _ fact584 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact664 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic40 _ _ fact585 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic39 _ _ fact586 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1392 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact667 : ¬(Finite (sp17)) :=
  propLogic39 _ _ fact588 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact668 : Countable (sp17) :=
  propLogic40 _ _ fact589 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact669 : FirstCountableTopology (sp17) :=
  propLogic40 _ _ fact590 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact670 : SecondCountableTopology (sp17) :=
  propLogic40 _ _ fact591 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact671 : ¬(BaireSpace (sp17)) :=
  propLogic39 _ _ fact592 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact672 : T0Space (sp17) :=
  propLogic40 _ _ fact593 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact673 : TopologyByExample.TDSpace (sp43) :=
  propLogic40 _ _ fact594 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition674 : Nonempty (sp63) := by
  have h1410 : Nonempty TopologyByExample.KhalimskyLine := condition321
  let : Nonempty TopologyByExample.KhalimskyLine := h1410
  have h1409 : Nonempty (sp63) := inferInstance
  exact h1409
private theorem fact675 : ¬(T1Space (sp43)) :=
  have _h1411 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h1414 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact677 : ¬(T2Space (sp43)) :=
  have _h1417 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact678 : TopologyByExample.DSpace (sp43) :=
  propLogic40 _ _ fact598 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic39 _ _ fact599 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic39 _ _ fact600 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic39 _ _ fact601 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic39 _ _ fact602 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic39 _ _ fact603 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic39 _ _ fact604 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact685 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic40 _ _ fact605 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact686 : CompactSpace (sp43) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact687 : LocallyCompactSpace (sp43) :=
  propLogic40 _ _ fact607 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact688 : PrespectralSpace (sp43) :=
  propLogic40 _ _ fact608 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact689 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic40 _ _ fact609 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic39 _ _ fact610 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h1446 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact692 : ¬(Finite (sp43)) :=
  propLogic39 _ _ fact612 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact693 : Countable (sp43) :=
  propLogic40 _ _ fact613 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact694 : FirstCountableTopology (sp43) :=
  propLogic40 _ _ fact614 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact695 : SecondCountableTopology (sp43) :=
  propLogic40 _ _ fact615 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact696 : ¬(BaireSpace (sp43)) :=
  propLogic39 _ _ fact616 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact697 : T0Space (sp43) :=
  propLogic40 _ _ fact617 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic39 _ _ fact618 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition699 : Nonempty (sp28) := by
  have h1464 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h1464
  have h1463 : Nonempty (sp28) := inferInstance
  exact h1463
private theorem fact700 : ¬(T1Space (sp8)) :=
  have _h1465 : Nonempty (sp28) := condition699
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact701 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1468 : Nonempty (sp28) := condition699
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact702 : ¬(T2Space (sp8)) :=
  have _h1471 : Nonempty (sp28) := condition699
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact703 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic39 _ _ fact622 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact704 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic39 _ _ fact623 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact705 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic39 _ _ fact624 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact706 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic39 _ _ fact625 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact707 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic40 _ _ fact626 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact708 : TopologyByExample.BSpace (sp8) :=
  propLogic40 _ _ fact628 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact709 : TopologyByExample.CSpace (sp8) :=
  propLogic40 _ _ fact630 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact710 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic40 _ _ fact631 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact711 : CompactSpace (sp8) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact712 : LocallyCompactSpace (sp8) :=
  propLogic40 _ _ fact633 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact713 : PrespectralSpace (sp8) :=
  propLogic40 _ _ fact634 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic40 _ _ fact636 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact715 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic39 _ _ fact637 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact716 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1500 : Nonempty (sp28) := condition699
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact717 : ¬(Finite (sp8)) :=
  propLogic39 _ _ fact639 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact718 : Countable (sp8) :=
  propLogic40 _ _ fact641 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact719 : FirstCountableTopology (sp8) :=
  propLogic40 _ _ fact642 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact720 : SecondCountableTopology (sp8) :=
  propLogic40 _ _ fact643 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact721 : ¬(BaireSpace (sp8)) :=
  propLogic39 _ _ fact644 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact722 : T0Space (sp8) :=
  propLogic40 _ _ fact645 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact723 : TopologyByExample.TDSpace (sp32) :=
  propLogic40 _ _ fact646 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition724 : Nonempty (sp56) := by
  have h1518 : Nonempty TopologyByExample.KhalimskyLine := condition321
  let : Nonempty TopologyByExample.KhalimskyLine := h1518
  have h1517 : Nonempty (sp56) := inferInstance
  exact h1517
private theorem fact725 : ¬(T1Space (sp32)) :=
  have _h1519 : Nonempty (sp56) := condition724
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact726 : ¬(TopologyByExample.KCSpace (sp32)) :=
  have _h1522 : Nonempty (sp56) := condition724
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact727 : ¬(T2Space (sp32)) :=
  have _h1525 : Nonempty (sp56) := condition724
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact728 : ¬(TopologyByExample.DSpace (sp32)) :=
  propLogic39 _ _ Shared02.fact827 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact729 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic39 _ _ Shared02.fact862 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact730 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic39 _ _ Shared02.fact848 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact731 : AlexandrovDiscrete (sp32) :=
  propLogic40 _ _ fact647 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact732 : TopologyByExample.ScottTopologySpace (sp32) :=
  propLogic40 _ _ Shared02.fact844 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact733 : TopologyByExample.BSpace (sp32) :=
  propLogic40 _ _ fact627 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact734 : TopologyByExample.CSpace (sp32) :=
  propLogic40 _ _ fact629 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact735 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic40 _ _ Shared02.fact826 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact736 : CompactSpace (sp32) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact737 : LocallyCompactSpace (sp32) :=
  propLogic40 _ _ Shared02.fact838 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact738 : PrespectralSpace (sp32) :=
  propLogic40 _ _ Shared02.fact823 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact739 : TopologyByExample.CoherentSpace (sp32) :=
  propLogic40 _ _ fact635 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic39 _ _ Shared02.fact840 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp32)) :=
  have _h1554 : Nonempty (sp56) := condition724
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact742 : ¬(Finite (sp32)) :=
  propLogic39 _ _ Shared02.fact829 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact743 : Countable (sp32) :=
  propLogic40 _ _ fact640 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact744 : FirstCountableTopology (sp32) :=
  propLogic40 _ _ Shared02.fact831 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact745 : SecondCountableTopology (sp32) :=
  propLogic40 _ _ Shared02.fact847 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact746 : ¬(BaireSpace (sp32)) :=
  propLogic39 _ _ Shared02.fact815 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact747 : T0Space (sp32) :=
  propLogic40 _ _ Shared02.fact851 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact748 : TopologyByExample.TDSpace (sp5) :=
  propLogic40 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition749 : Nonempty (sp65) := by
  have h1572 : Nonempty (sp65) := inferInstance
  exact h1572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition750 : Nonempty (sp23) := by
  have h1573 : Nonempty (sp65) := condition749
  let : Nonempty (sp65) := h1573
  have h1571 : Nonempty (sp23) := inferInstance
  exact h1571
private theorem fact751 : ¬(T1Space (sp5)) :=
  have _h1574 : Nonempty (sp23) := condition750
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1577 : Nonempty (sp23) := condition750
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact753 : ¬(T2Space (sp5)) :=
  have _h1580 : Nonempty (sp23) := condition750
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact754 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic39 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic39 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic39 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic93 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic97 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic39 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic39 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic40 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact762 : ¬(CompactSpace (sp5)) :=
  propLogic39 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact763 : LocallyCompactSpace (sp5) :=
  propLogic40 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact764 : ¬(PrespectralSpace (sp5)) :=
  propLogic39 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact765 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic39 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic39 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1609 : Nonempty (sp23) := condition750
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact768 : ¬(Finite (sp5)) :=
  propLogic39 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact769 : ¬(Countable (sp5)) :=
  propLogic39 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact770 : ¬(FirstCountableTopology (sp5)) :=
  propLogic39 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact771 : ¬(SecondCountableTopology (sp5)) :=
  propLogic39 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact772 : BaireSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact773 : T0Space (sp5) :=
  propLogic40 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact774 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic39 _ _ fact107 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition775 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1627 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp20) := by
  have h1628 : Nonempty TopologyByExample.SpecRealSpace := condition775
  let : Nonempty TopologyByExample.SpecRealSpace := h1628
  have h1626 : Nonempty (sp20) := inferInstance
  exact h1626
private theorem fact777 : ¬(T1Space (sp3)) :=
  have _h1629 : Nonempty (sp20) := condition776
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact778 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1632 : Nonempty (sp20) := condition776
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact779 : ¬(T2Space (sp3)) :=
  have _h1635 : Nonempty (sp20) := condition776
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact780 : TopologyByExample.DSpace (sp3) :=
  propLogic40 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic39 _ _ fact117 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact782 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic39 _ _ fact119 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact783 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact784 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic97 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact785 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic39 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact786 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic39 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact787 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic40 _ _ fact129 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact788 : ¬(CompactSpace (sp3)) :=
  propLogic39 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact789 : LocallyCompactSpace (sp3) :=
  propLogic40 _ _ fact133 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact790 : ¬(PrespectralSpace (sp3)) :=
  propLogic39 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact791 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic39 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact792 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic39 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact793 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1664 : Nonempty (sp20) := condition776
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact794 : ¬(Finite (sp3)) :=
  propLogic39 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact795 : ¬(Countable (sp3)) :=
  propLogic39 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact796 : ¬(FirstCountableTopology (sp3)) :=
  propLogic39 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact797 : ¬(SecondCountableTopology (sp3)) :=
  propLogic39 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact798 : BaireSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact799 : T0Space (sp3) :=
  propLogic40 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact800 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h1679 : Nonempty (sp66) := condition32
  have _h1680 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic42 _ _ _ Shared03.fact838 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact801 : ¬(T1Space (sp51)) :=
  have _h1683 : Nonempty (sp66) := condition32
  have _h1684 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic42 _ _ _ Shared02.fact550 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact802 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h1687 : Nonempty (sp66) := condition32
  have _h1688 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic56 _ _ _ Shared03.fact215 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact803 : ¬(T2Space (sp51)) :=
  have _h1691 : Nonempty (sp66) := condition32
  have _h1692 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact219 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact804 : TopologyByExample.DSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact212 Shared03.fact831 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact805 : TopologyByExample.SoberSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact217 Shared03.fact822 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact806 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact807 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h1701 : Nonempty (sp66) := condition32
  have _h1702 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact196 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact808 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h1705 : Nonempty (sp66) := condition32
  have _h1706 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic49 _ _ _ _ _ Shared03.fact216 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact809 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h1709 : Nonempty (sp66) := condition32
  have _h1710 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact195 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact810 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h1713 : Nonempty (sp66) := condition32
  have _h1714 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact201 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact811 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact209 Shared03.fact828 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact812 : ¬(CompactSpace (sp51)) :=
  have _h1719 : Nonempty (sp66) := condition32
  have _h1720 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact813 : LocallyCompactSpace (sp51) :=
  propLogic46 _ _ _ Shared03.fact208 Shared03.fact821 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact814 : ¬(PrespectralSpace (sp51)) :=
  have _h1725 : Nonempty (sp66) := condition32
  have _h1726 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact194 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1729 : Nonempty (sp66) := condition32
  have _h1730 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic68 _ _ _ _ _ Shared03.fact202 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1733 : Nonempty (sp66) := condition32
  have _h1734 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact817 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1737 : Nonempty (sp66) := condition32
  have _h1738 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact818 : ¬(Finite (sp51)) :=
  have _h1741 : Nonempty (sp66) := condition32
  have _h1742 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact214 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : ¬(Countable (sp51)) :=
  have _h1745 : Nonempty (sp66) := condition32
  have _h1746 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic48 _ _ _ Shared03.fact211 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : ¬(FirstCountableTopology (sp51)) :=
  have _h1749 : Nonempty (sp66) := condition32
  propLogic36 _ _ Shared03.fact833 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact821 : ¬(SecondCountableTopology (sp51)) :=
  have _h1752 : Nonempty (sp66) := condition32
  propLogic36 _ _ Shared01.fact829 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact822 : BaireSpace (sp51) :=
  have _h1755 : Nonempty (sp66) := condition32
  have _h1756 : Nonempty TopologyByExample.SpecRealSpace := condition775
  propLogic54 _ _ _ _ _ _ _ Shared03.fact198 Shared03.fact821 Shared03.fact823 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact823 : T0Space (sp51) :=
  propLogic46 _ _ _ Shared03.fact218 Shared03.fact830 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact824 : TopologyByExample.TDSpace (sp44) :=
  propLogic46 _ _ _ fact29 Shared02.fact171 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1764 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1764
private theorem fact826 : ¬(T1Space (sp44)) :=
  have _h1763 : Nonempty (sp65) := condition749
  have _h1765 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic42 _ _ _ Shared02.fact172 («conditional_rule.product-t1» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact827 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1768 : Nonempty (sp65) := condition749
  have _h1769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic55 _ _ _ Shared02.fact166 («conditional_rule.product-kc-space-factors» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact828 : ¬(T2Space (sp44)) :=
  have _h1772 : Nonempty (sp65) := condition749
  have _h1773 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic42 _ _ _ Shared02.fact173 («conditional_rule.product-t2» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact829 : TopologyByExample.DSpace (sp65) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp65)))
private theorem fact830 : TopologyByExample.DSpace (sp44) :=
  propLogic46 _ _ _ fact829 Shared02.fact163 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact831 : TopologyByExample.SoberSpace (sp65) :=
  propLogic32 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact832 : TopologyByExample.SoberSpace (sp44) :=
  propLogic46 _ _ _ fact831 Shared02.fact169 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact833 : TopologyByExample.WellFilteredSpace (sp44) :=
  propLogic2 _ _ fact832 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp44)))
private theorem fact834 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h1786 : Nonempty (sp65) := condition749
  have _h1787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact835 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h1790 : Nonempty (sp65) := condition749
  have _h1791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic49 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h1794 : Nonempty (sp65) := condition749
  have _h1795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h1798 : Nonempty (sp65) := condition749
  have _h1799 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic46 _ _ _ fact69 Shared02.fact161 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact839 : CompactSpace (sp44) :=
  propLogic46 _ _ _ fact66 Shared02.fact158 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : LocallyCompactSpace (sp44) :=
  propLogic46 _ _ _ fact68 Shared02.fact160 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : ¬(PrespectralSpace (sp44)) :=
  have _h1808 : Nonempty (sp65) := condition749
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h1812 : Nonempty (sp65) := condition749
  have _h1813 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic45 _ _ _ _ _ Shared02.fact157 («conditional_rule.product-coherent-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact843 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h1816 : Nonempty (sp65) := condition749
  have _h1817 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1820 : Nonempty (sp65) := condition749
  have _h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : ¬(Finite (sp44)) :=
  have _h1824 : Nonempty (sp65) := condition749
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : ¬(Countable (sp44)) :=
  have _h1828 : Nonempty (sp65) := condition749
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic48 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : ¬(FirstCountableTopology (sp44)) :=
  have _h1832 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic36 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact848 : ¬(SecondCountableTopology (sp44)) :=
  have _h1835 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic36 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact849 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic46 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact850 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic46 _ _ _ fact849 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact851 : BaireSpace (sp65) :=
  propLogic91 _ _ fact850 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact852 : BaireSpace (sp44) :=
  have _h1844 : Nonempty (sp65) := condition749
  have _h1845 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition825
  propLogic54 _ _ _ _ _ _ _ fact851 Shared02.fact160 Shared02.fact175 («conditional_rule.product-baire-transfers» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : T0Space (sp44) :=
  propLogic46 _ _ _ fact104 Shared02.fact170 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp65)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact854 : TopologyByExample.TDSpace (sp54) :=
  propLogic40 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact855 : ¬(T1Space (sp54)) :=
  have _h1852 : Nonempty (sp65) := condition749
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact856 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1855 : Nonempty (sp65) := condition749
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact857 : ¬(T2Space (sp54)) :=
  have _h1858 : Nonempty (sp65) := condition749
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact858 : TopologyByExample.DSpace (sp54) :=
  propLogic40 _ _ fact829 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact859 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic38 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact860 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic40 _ _ fact859 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact861 : TopologyByExample.SoberSpace (sp54) :=
  propLogic40 _ _ fact831 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact862 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic39 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact863 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic39 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact864 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic39 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact865 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic39 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact866 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic40 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact867 : CompactSpace (sp54) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact868 : LocallyCompactSpace (sp54) :=
  propLogic40 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact869 : ¬(PrespectralSpace (sp54)) :=
  propLogic39 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact870 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic28 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact871 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic40 _ _ fact870 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact872 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic39 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact873 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1891 : Nonempty (sp65) := condition749
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact874 : ¬(Finite (sp54)) :=
  propLogic39 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact875 : ¬(Countable (sp54)) :=
  propLogic39 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact876 : ¬(FirstCountableTopology (sp54)) :=
  propLogic39 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact877 : ¬(SecondCountableTopology (sp54)) :=
  propLogic39 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact878 : BaireSpace (sp54) :=
  propLogic40 _ _ fact851 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact879 : T0Space (sp54) :=
  propLogic40 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact880 : T2Space (sp65) :=
  propLogic108 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact881 : TopologyByExample.TDSpace (sp16) :=
  propLogic40 _ _ fact198 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition882 : Nonempty TopologyByExample.LongRay := by
  have h1911 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h1911
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition883 : Nonempty (sp38) := by
  have h1912 : Nonempty TopologyByExample.LongRay := condition882
  let : Nonempty TopologyByExample.LongRay := h1912
  have h1910 : Nonempty (sp38) := inferInstance
  exact h1910
private theorem fact884 : ¬(T1Space (sp16)) :=
  have _h1913 : Nonempty (sp38) := condition883
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact885 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1916 : Nonempty (sp38) := condition883
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact886 : ¬(T2Space (sp16)) :=
  have _h1919 : Nonempty (sp38) := condition883
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact887 : TopologyByExample.DSpace (sp16) :=
  propLogic40 _ _ fact202 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact888 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic39 _ _ fact203 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact889 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic39 _ _ fact204 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact890 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic93 _ _ fact205 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact891 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic97 _ _ _ fact206 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact892 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic39 _ _ fact207 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact893 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic39 _ _ fact208 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact894 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic40 _ _ fact209 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact895 : ¬(CompactSpace (sp16)) :=
  propLogic39 _ _ fact210 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact896 : LocallyCompactSpace (sp16) :=
  propLogic40 _ _ fact211 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact897 : ¬(PrespectralSpace (sp16)) :=
  propLogic39 _ _ fact212 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact898 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic39 _ _ fact213 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact899 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic39 _ _ fact214 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact900 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1948 : Nonempty (sp38) := condition883
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact901 : ¬(Finite (sp16)) :=
  propLogic39 _ _ fact216 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact902 : ¬(Countable (sp16)) :=
  propLogic39 _ _ fact217 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact903 : FirstCountableTopology (sp16) :=
  propLogic40 _ _ fact218 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact904 : ¬(SecondCountableTopology (sp16)) :=
  propLogic39 _ _ fact219 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact905 : BaireSpace (sp16) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact906 : T0Space (sp16) :=
  propLogic40 _ _ fact221 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact907 : TopologyByExample.TDSpace (sp61) :=
  propLogic33 _ _ Shared02.fact111 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact908 : ¬(T1Space (sp61)) :=
  have _h1965 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact909 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h1968 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact910 : ¬(T2Space (sp61)) :=
  have _h1971 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact911 : TopologyByExample.DSpace (sp61) :=
  propLogic33 _ _ Shared02.fact120 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact912 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic33 _ _ Shared02.fact128 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact913 : TopologyByExample.SoberSpace (sp61) :=
  propLogic33 _ _ Shared02.fact126 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic36 _ _ Shared02.fact98 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic98 _ _ _ Shared02.fact124 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic34 _ _ Shared02.fact105 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic34 _ _ Shared02.fact112 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic33 _ _ Shared02.fact116 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact919 : ¬(CompactSpace (sp61)) :=
  propLogic34 _ _ Shared02.fact114 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact920 : LocallyCompactSpace (sp61) :=
  propLogic33 _ _ Shared02.fact115 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact921 : ¬(PrespectralSpace (sp61)) :=
  propLogic34 _ _ Shared02.fact104 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact922 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic33 _ _ Shared02.fact113 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact923 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic34 _ _ Shared02.fact123 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact924 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h2000 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact925 : ¬(Finite (sp61)) :=
  propLogic34 _ _ Shared02.fact121 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact926 : ¬(Countable (sp61)) :=
  propLogic34 _ _ Shared02.fact119 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact927 : FirstCountableTopology (sp61) :=
  propLogic33 _ _ Shared02.fact122 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact928 : ¬(SecondCountableTopology (sp61)) :=
  propLogic34 _ _ Shared02.fact125 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact929 : BaireSpace (sp61) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact930 : T0Space (sp61) :=
  propLogic33 _ _ Shared02.fact127 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact931 : TopologyByExample.TDSpace (sp62) :=
  propLogic40 _ _ Shared02.fact111 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact932 : ¬(T1Space (sp62)) :=
  have _h2017 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact933 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h2020 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact934 : ¬(T2Space (sp62)) :=
  have _h2023 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact935 : TopologyByExample.DSpace (sp62) :=
  propLogic40 _ _ Shared02.fact120 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact936 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic40 _ _ Shared02.fact128 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact937 : TopologyByExample.SoberSpace (sp62) :=
  propLogic40 _ _ Shared02.fact126 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic39 _ _ Shared02.fact98 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic39 _ _ Shared02.fact124 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact940 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic39 _ _ Shared02.fact105 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact941 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic39 _ _ Shared02.fact112 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact942 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic40 _ _ Shared02.fact116 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact943 : CompactSpace (sp62) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact944 : LocallyCompactSpace (sp62) :=
  propLogic40 _ _ Shared02.fact115 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact945 : ¬(PrespectralSpace (sp62)) :=
  propLogic39 _ _ Shared02.fact104 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact946 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic40 _ _ Shared02.fact113 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact947 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic39 _ _ Shared02.fact123 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact948 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h2052 : Nonempty TopologyByExample.LongRay := condition882
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact949 : ¬(Finite (sp62)) :=
  propLogic39 _ _ Shared02.fact121 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact950 : ¬(Countable (sp62)) :=
  propLogic39 _ _ Shared02.fact119 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact951 : FirstCountableTopology (sp62) :=
  propLogic40 _ _ Shared02.fact122 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact952 : ¬(SecondCountableTopology (sp62)) :=
  propLogic39 _ _ Shared02.fact125 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact953 : BaireSpace (sp62) :=
  propLogic40 _ _ Shared02.fact110 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact954 : T0Space (sp62) :=
  propLogic40 _ _ Shared02.fact127 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact955 : TopologyByExample.TDSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact422 Shared00.fact665 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact956 : ¬(T1Space (sp25)) :=
  propLogic64 _ _ _ Shared00.fact668 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact957 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic64 _ _ _ Shared00.fact656 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact958 : ¬(T2Space (sp25)) :=
  propLogic64 _ _ _ Shared00.fact669 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact959 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic64 _ _ _ Shared00.fact652 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact960 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic64 _ _ _ Shared00.fact670 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact961 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic64 _ _ _ Shared00.fact663 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact962 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic61 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact963 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic61 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact964 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact965 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(CompactSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(PrespectralSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic64 _ _ _ Shared00.fact650 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic61 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic61 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(Finite (sp25)) :=
  propLogic61 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(Countable (sp25)) :=
  propLogic61 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : FirstCountableTopology (sp25) :=
  propLogic76 _ _ _ Shared03.fact401 Shared00.fact655 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : SecondCountableTopology (sp25) :=
  propLogic76 _ _ _ Shared03.fact400 Shared00.fact659 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : BaireSpace (sp25) :=
  propLogic76 _ _ _ Shared00.fact199 Shared00.fact649 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : T0Space (sp25) :=
  propLogic76 _ _ _ Shared03.fact425 Shared00.fact666 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic64 _ _ _ Shared01.fact706 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : ¬(T1Space (sp33)) :=
  propLogic64 _ _ _ Shared01.fact709 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic64 _ _ _ Shared01.fact699 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(T2Space (sp33)) :=
  propLogic64 _ _ _ Shared01.fact710 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : TopologyByExample.DSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact392 Shared01.fact695 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic76 _ _ _ Shared00.fact222 Shared01.fact711 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : TopologyByExample.SoberSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact383 Shared01.fact705 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic61 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic61 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic61 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic61 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(CompactSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(PrespectralSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic64 _ _ _ Shared01.fact687 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic61 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic61 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(Finite (sp33)) :=
  propLogic61 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(Countable (sp33)) :=
  propLogic61 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : FirstCountableTopology (sp33) :=
  propLogic76 _ _ _ Shared03.fact401 Shared01.fact698 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : SecondCountableTopology (sp33) :=
  propLogic76 _ _ _ Shared03.fact400 Shared01.fact703 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : BaireSpace (sp33) :=
  propLogic76 _ _ _ Shared00.fact199 Shared01.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : T0Space (sp33) :=
  propLogic76 _ _ _ Shared03.fact425 Shared01.fact708 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : TopologyByExample.TDSpace (sp7) :=
  propLogic40 _ _ fact955 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1004 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2167 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1005 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2168 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1004
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2168
  have h2169 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2169
  have h2166 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1006 : Nonempty (sp25) := by
  have h2170 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1005
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2170
  have h2165 : Nonempty (sp25) := inferInstance
  exact h2165
private theorem fact1007 : ¬(T1Space (sp7)) :=
  have _h2171 : Nonempty (sp25) := condition1006
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1008 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2174 : Nonempty (sp25) := condition1006
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1009 : ¬(T2Space (sp7)) :=
  have _h2177 : Nonempty (sp25) := condition1006
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1010 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic39 _ _ fact959 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1011 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic39 _ _ fact960 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1012 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic39 _ _ fact961 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1013 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic39 _ _ fact962 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1014 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic39 _ _ fact963 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1015 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic39 _ _ fact964 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1016 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic39 _ _ fact965 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1017 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic39 _ _ fact966 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1018 : CompactSpace (sp7) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1019 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic39 _ _ fact968 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1020 : ¬(PrespectralSpace (sp7)) :=
  propLogic39 _ _ fact969 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1021 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic39 _ _ fact970 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic39 _ _ fact971 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1023 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2206 : Nonempty (sp25) := condition1006
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1024 : ¬(Finite (sp7)) :=
  propLogic39 _ _ fact973 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1025 : ¬(Countable (sp7)) :=
  propLogic39 _ _ fact974 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1026 : FirstCountableTopology (sp7) :=
  propLogic40 _ _ fact975 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1027 : SecondCountableTopology (sp7) :=
  propLogic40 _ _ fact976 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1028 : BaireSpace (sp7) :=
  propLogic40 _ _ fact977 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1029 : T0Space (sp7) :=
  propLogic40 _ _ fact978 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1030 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic39 _ _ fact979 («conditional_rule.open-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1031 : Nonempty TopologyByExample.Telophase := by
  have h2225 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1032 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2226 : Nonempty TopologyByExample.Telophase := condition1031
  let : Nonempty TopologyByExample.Telophase := h2226
  have h2227 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h2227
  have h2224 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1033 : Nonempty (sp33) := by
  have h2228 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1032
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2228
  have h2223 : Nonempty (sp33) := inferInstance
  exact h2223
private theorem fact1034 : ¬(T1Space (sp13)) :=
  have _h2229 : Nonempty (sp33) := condition1033
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp33)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2232 : Nonempty (sp33) := condition1033
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp33)))
private theorem fact1036 : ¬(T2Space (sp13)) :=
  have _h2235 : Nonempty (sp33) := condition1033
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp33)))
private theorem fact1037 : TopologyByExample.DSpace (sp13) :=
  propLogic40 _ _ fact983 («conditional_rule.open-extension-d-space» (X := (sp33)))
private theorem fact1038 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic40 _ _ fact984 («conditional_rule.open-extension-well-filtered» (X := (sp33)))
private theorem fact1039 : TopologyByExample.SoberSpace (sp13) :=
  propLogic40 _ _ fact985 («conditional_rule.open-extension-sober» (X := (sp33)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic39 _ _ fact986 («conditional_rule.open-extension-alexandrov» (X := (sp33)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic39 _ _ fact987 («conditional_rule.open-extension-scott» (X := (sp33)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic39 _ _ fact988 («conditional_rule.open-extension-b-space» (X := (sp33)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic39 _ _ fact989 («conditional_rule.open-extension-c-space» (X := (sp33)))
private theorem fact1044 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic39 _ _ fact990 («conditional_rule.open-extension-core-compact» (X := (sp33)))
private theorem fact1045 : CompactSpace (sp13) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp33)))
private theorem fact1046 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic39 _ _ fact992 («conditional_rule.open-extension-locally-compact» (X := (sp33)))
private theorem fact1047 : ¬(PrespectralSpace (sp13)) :=
  propLogic39 _ _ fact993 («conditional_rule.open-extension-compact-open-basis» (X := (sp33)))
private theorem fact1048 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic39 _ _ fact994 («conditional_rule.open-extension-coherent» (X := (sp33)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic39 _ _ fact995 («conditional_rule.open-extension-noetherian» (X := (sp33)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2264 : Nonempty (sp33) := condition1033
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1051 : ¬(Finite (sp13)) :=
  propLogic39 _ _ fact997 («conditional_rule.open-extension-finite» (X := (sp33)))
private theorem fact1052 : ¬(Countable (sp13)) :=
  propLogic39 _ _ fact998 («conditional_rule.open-extension-countable» (X := (sp33)))
private theorem fact1053 : FirstCountableTopology (sp13) :=
  propLogic40 _ _ fact999 («conditional_rule.open-extension-first-countable» (X := (sp33)))
private theorem fact1054 : SecondCountableTopology (sp13) :=
  propLogic40 _ _ fact1000 («conditional_rule.open-extension-second-countable» (X := (sp33)))
private theorem fact1055 : BaireSpace (sp13) :=
  propLogic40 _ _ fact1001 («conditional_rule.open-extension-baire» (X := (sp33)))
private theorem fact1056 : T0Space (sp13) :=
  propLogic40 _ _ fact1002 («conditional_rule.open-extension-t0» (X := (sp33)))
private theorem fact1057 : TopologyByExample.TDSpace (sp27) :=
  propLogic40 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1058 : Nonempty (sp50) := by
  have h2282 : Nonempty (sp66) := condition32
  let : Nonempty (sp66) := h2282
  have h2283 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2283
  have h2281 : Nonempty (sp50) := inferInstance
  exact h2281
private theorem fact1059 : ¬(T1Space (sp27)) :=
  have _h2284 : Nonempty (sp50) := condition1058
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact1060 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2287 : Nonempty (sp50) := condition1058
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact1061 : ¬(T2Space (sp27)) :=
  have _h2290 : Nonempty (sp50) := condition1058
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact1062 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic39 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact1063 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic39 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact1064 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic39 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact1065 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic93 _ _ fact222 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact1066 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic97 _ _ _ fact223 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact1067 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic39 _ _ fact224 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact1068 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic39 _ _ fact225 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact1069 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic40 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact1070 : ¬(CompactSpace (sp27)) :=
  propLogic39 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact1071 : LocallyCompactSpace (sp27) :=
  propLogic40 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact1072 : ¬(PrespectralSpace (sp27)) :=
  propLogic39 _ _ fact226 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact1073 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic39 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact1074 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic39 _ _ fact227 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact1075 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2319 : Nonempty (sp50) := condition1058
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact1076 : ¬(Finite (sp27)) :=
  propLogic39 _ _ fact229 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact1077 : ¬(Countable (sp27)) :=
  propLogic39 _ _ fact230 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact1078 : FirstCountableTopology (sp27) :=
  propLogic40 _ _ fact232 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact1079 : SecondCountableTopology (sp27) :=
  propLogic40 _ _ fact234 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact1080 : BaireSpace (sp27) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact1081 : T0Space (sp27) :=
  propLogic40 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact1082 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic39 _ _ fact235 («conditional_rule.closed-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1083 : Nonempty (sp31) := by
  have h2337 : Nonempty (sp66) := condition32
  let : Nonempty (sp66) := h2337
  have h2336 : Nonempty (sp31) := inferInstance
  exact h2336
private theorem fact1084 : ¬(T1Space (sp10)) :=
  have _h2338 : Nonempty (sp31) := condition1083
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2341 : Nonempty (sp31) := condition1083
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1086 : ¬(T2Space (sp10)) :=
  have _h2344 : Nonempty (sp31) := condition1083
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1087 : TopologyByExample.DSpace (sp10) :=
  propLogic40 _ _ fact239 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1088 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic39 _ _ fact240 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1089 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic39 _ _ fact241 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic93 _ _ fact242 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic97 _ _ _ fact243 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic39 _ _ fact244 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1093 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic39 _ _ fact245 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1094 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic40 _ _ fact246 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1095 : ¬(CompactSpace (sp10)) :=
  propLogic39 _ _ fact247 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1096 : LocallyCompactSpace (sp10) :=
  propLogic40 _ _ fact248 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1097 : ¬(PrespectralSpace (sp10)) :=
  propLogic39 _ _ fact249 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1098 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic39 _ _ fact250 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic39 _ _ fact251 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2373 : Nonempty (sp31) := condition1083
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1101 : ¬(Finite (sp10)) :=
  propLogic39 _ _ fact253 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1102 : ¬(Countable (sp10)) :=
  propLogic39 _ _ fact254 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1103 : FirstCountableTopology (sp10) :=
  propLogic40 _ _ fact255 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1104 : SecondCountableTopology (sp10) :=
  propLogic40 _ _ fact256 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1105 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1106 : T0Space (sp10) :=
  propLogic40 _ _ fact258 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1107 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have _h2388 : Nonempty (sp66) := condition32
  have _h2389 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic42 _ _ _ Shared03.fact461 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1108 : ¬(T1Space (sp48)) :=
  have _h2392 : Nonempty (sp66) := condition32
  have _h2393 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic42 _ _ _ Shared03.fact811 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1109 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2396 : Nonempty (sp66) := condition32
  have _h2397 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic56 _ _ _ Shared03.fact215 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1110 : ¬(T2Space (sp48)) :=
  have _h2400 : Nonempty (sp66) := condition32
  have _h2401 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact219 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1111 : TopologyByExample.DSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact212 Shared03.fact473 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1112 : TopologyByExample.SoberSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact217 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1113 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic2 _ _ fact1112 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1114 : ¬(AlexandrovDiscrete (sp48)) :=
  have _h2410 : Nonempty (sp66) := condition32
  have _h2411 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact196 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1115 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  have _h2414 : Nonempty (sp66) := condition32
  have _h2415 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic49 _ _ _ _ _ Shared03.fact216 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1116 : ¬(TopologyByExample.BSpace (sp48)) :=
  have _h2418 : Nonempty (sp66) := condition32
  have _h2419 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact195 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1117 : ¬(TopologyByExample.CSpace (sp48)) :=
  have _h2422 : Nonempty (sp66) := condition32
  have _h2423 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact201 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1118 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact209 Shared03.fact491 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1119 : ¬(CompactSpace (sp48)) :=
  have _h2428 : Nonempty (sp66) := condition32
  have _h2429 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : LocallyCompactSpace (sp48) :=
  propLogic46 _ _ _ Shared03.fact208 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1121 : ¬(PrespectralSpace (sp48)) :=
  have _h2434 : Nonempty (sp66) := condition32
  have _h2435 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact194 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have _h2438 : Nonempty (sp66) := condition32
  have _h2439 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic68 _ _ _ _ _ Shared03.fact202 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h2442 : Nonempty (sp66) := condition32
  have _h2443 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact213 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2446 : Nonempty (sp66) := condition32
  have _h2447 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact220 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : ¬(Finite (sp48)) :=
  have _h2450 : Nonempty (sp66) := condition32
  have _h2451 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact214 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(Countable (sp48)) :=
  have _h2454 : Nonempty (sp66) := condition32
  have _h2455 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic48 _ _ _ Shared03.fact211 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : FirstCountableTopology (sp48) :=
  propLogic46 _ _ _ fact231 Shared03.fact504 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : SecondCountableTopology (sp48) :=
  propLogic46 _ _ _ fact233 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : BaireSpace (sp48) :=
  have _h2462 : Nonempty (sp66) := condition32
  have _h2463 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  propLogic54 _ _ _ _ _ _ _ Shared03.fact198 Shared03.fact472 Shared03.fact475 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : T0Space (sp48) :=
  propLogic46 _ _ _ Shared03.fact218 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : TopologyByExample.TDSpace (sp52) :=
  propLogic33 _ _ Shared03.fact200 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1132 : ¬(T1Space (sp52)) :=
  have _h2470 : Nonempty (sp66) := condition32
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1133 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2473 : Nonempty (sp66) := condition32
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1134 : ¬(T2Space (sp52)) :=
  have _h2476 : Nonempty (sp66) := condition32
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1135 : TopologyByExample.DSpace (sp52) :=
  propLogic33 _ _ Shared03.fact212 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1136 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic33 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1137 : TopologyByExample.SoberSpace (sp52) :=
  propLogic33 _ _ Shared03.fact217 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1138 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic36 _ _ Shared03.fact196 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1139 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic98 _ _ _ Shared03.fact216 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1140 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact195 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1141 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact201 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1142 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic33 _ _ Shared03.fact209 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1143 : ¬(CompactSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact205 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1144 : LocallyCompactSpace (sp52) :=
  propLogic33 _ _ Shared03.fact208 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1145 : ¬(PrespectralSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact194 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1146 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact202 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1147 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic34 _ _ Shared03.fact213 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1148 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2505 : Nonempty (sp66) := condition32
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1149 : ¬(Finite (sp52)) :=
  propLogic34 _ _ Shared03.fact214 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1150 : ¬(Countable (sp52)) :=
  propLogic34 _ _ Shared03.fact211 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1151 : FirstCountableTopology (sp52) :=
  propLogic33 _ _ fact231 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1152 : SecondCountableTopology (sp52) :=
  propLogic33 _ _ fact233 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1153 : BaireSpace (sp52) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1154 : T0Space (sp52) :=
  propLogic33 _ _ Shared03.fact218 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1155 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic39 _ _ fact307 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1156 : Nonempty (sp9) := by
  have h2523 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition474
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2523
  have h2522 : Nonempty (sp9) := inferInstance
  exact h2522
private theorem fact1157 : ¬(T1Space (sp0)) :=
  have _h2524 : Nonempty (sp9) := condition1156
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2527 : Nonempty (sp9) := condition1156
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1159 : ¬(T2Space (sp0)) :=
  have _h2530 : Nonempty (sp9) := condition1156
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1160 : TopologyByExample.DSpace (sp0) :=
  propLogic40 _ _ fact312 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic39 _ _ fact313 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic39 _ _ fact314 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact315 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic97 _ _ _ fact316 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic39 _ _ fact317 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic39 _ _ fact318 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1167 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic40 _ _ fact320 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1168 : ¬(CompactSpace (sp0)) :=
  propLogic39 _ _ fact324 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1169 : LocallyCompactSpace (sp0) :=
  propLogic40 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1170 : PrespectralSpace (sp0) :=
  propLogic40 _ _ fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic39 _ _ fact330 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic39 _ _ fact332 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2559 : Nonempty (sp9) := condition1156
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1174 : ¬(Finite (sp0)) :=
  propLogic39 _ _ fact334 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1175 : ¬(Countable (sp0)) :=
  propLogic39 _ _ fact336 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1176 : FirstCountableTopology (sp0) :=
  propLogic40 _ _ fact338 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1177 : SecondCountableTopology (sp0) :=
  propLogic40 _ _ fact340 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1178 : BaireSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1179 : T0Space (sp0) :=
  propLogic40 _ _ fact343 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1180 : TopologyByExample.TDSpace (sp12) :=
  propLogic40 _ _ fact344 («conditional_rule.closed-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1181 : Nonempty (sp34) := by
  have h2577 : Nonempty TopologyByExample.KhalimskyLine := condition321
  let : Nonempty TopologyByExample.KhalimskyLine := h2577
  have h2576 : Nonempty (sp34) := inferInstance
  exact h2576
private theorem fact1182 : ¬(T1Space (sp12)) :=
  have _h2578 : Nonempty (sp34) := condition1181
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp34)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2581 : Nonempty (sp34) := condition1181
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp34)))
private theorem fact1184 : ¬(T2Space (sp12)) :=
  have _h2584 : Nonempty (sp34) := condition1181
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp34)))
private theorem fact1185 : TopologyByExample.DSpace (sp12) :=
  propLogic40 _ _ fact348 («conditional_rule.closed-extension-d-space» (X := (sp34)))
private theorem fact1186 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic39 _ _ fact349 («conditional_rule.closed-extension-well-filtered» (X := (sp34)))
private theorem fact1187 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic39 _ _ fact350 («conditional_rule.closed-extension-sober» (X := (sp34)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact351 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp34)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic97 _ _ _ fact352 («conditional_rule.closed-extension-scott» (X := (sp34)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic39 _ _ fact353 («conditional_rule.closed-extension-b-space» (X := (sp34)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic39 _ _ fact354 («conditional_rule.closed-extension-c-space» (X := (sp34)))
private theorem fact1192 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic40 _ _ fact355 («conditional_rule.closed-extension-core-compact» (X := (sp34)))
private theorem fact1193 : ¬(CompactSpace (sp12)) :=
  propLogic39 _ _ fact356 («conditional_rule.closed-extension-compact» (X := (sp34)))
private theorem fact1194 : LocallyCompactSpace (sp12) :=
  propLogic40 _ _ fact357 («conditional_rule.closed-extension-locally-compact» (X := (sp34)))
private theorem fact1195 : PrespectralSpace (sp12) :=
  propLogic40 _ _ fact358 («conditional_rule.closed-extension-compact-open-basis» (X := (sp34)))
private theorem fact1196 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic39 _ _ fact359 («conditional_rule.closed-extension-coherent» (X := (sp34)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic39 _ _ fact360 («conditional_rule.closed-extension-noetherian» (X := (sp34)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2613 : Nonempty (sp34) := condition1181
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1199 : ¬(Finite (sp12)) :=
  propLogic39 _ _ fact362 («conditional_rule.closed-extension-finite» (X := (sp34)))
private theorem fact1200 : ¬(Countable (sp12)) :=
  propLogic39 _ _ fact363 («conditional_rule.closed-extension-countable» (X := (sp34)))
private theorem fact1201 : FirstCountableTopology (sp12) :=
  propLogic40 _ _ fact364 («conditional_rule.closed-extension-first-countable» (X := (sp34)))
private theorem fact1202 : SecondCountableTopology (sp12) :=
  propLogic40 _ _ fact365 («conditional_rule.closed-extension-second-countable» (X := (sp34)))
private theorem fact1203 : BaireSpace (sp12) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp34)))
private theorem fact1204 : T0Space (sp12) :=
  propLogic40 _ _ fact367 («conditional_rule.closed-extension-t0» (X := (sp34)))
private theorem fact1205 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1206 : ¬(T1Space (sp24)) :=
  propLogic75 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1208 : ¬(T2Space (sp24)) :=
  propLogic75 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1209 : TopologyByExample.DSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact473 fact311 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1210 : TopologyByExample.SoberSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact186 Shared03.fact651 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1211 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic2 _ _ fact1210 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1212 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact475 fact1211 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1213 : TopologyByExample.SoberSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact474 fact1210 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic75 _ _ _ Shared03.fact462 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1215 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2649 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2650 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic86 _ _ _ _ _ Shared03.fact604 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1216 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic74 _ _ _ fact1215 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1217 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2655 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact569 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic74 _ _ _ fact1217 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2661 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2662 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact568 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1220 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic74 _ _ _ fact1219 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1221 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact491 fact319 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1222 : ¬(CompactSpace (sp24)) :=
  propLogic74 _ _ _ fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1223 : LocallyCompactSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact472 fact325 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1224 : PrespectralSpace (sp24) :=
  propLogic73 _ _ _ Shared03.fact487 fact327 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1225 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic74 _ _ _ fact329 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1226 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic74 _ _ _ fact331 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1227 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic75 _ _ _ Shared03.fact817 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1228 : ¬(Finite (sp24)) :=
  propLogic75 _ _ _ Shared03.fact797 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1229 : ¬(Countable (sp24)) :=
  propLogic74 _ _ _ fact335 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1230 : FirstCountableTopology (sp24) :=
  propLogic73 _ _ _ Shared03.fact504 fact337 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1231 : SecondCountableTopology (sp24) :=
  propLogic73 _ _ _ Shared03.fact503 fact339 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1232 : BaireSpace (sp49) :=
  have _h2689 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2690 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic59 _ _ _ _ _ _ _ Shared03.fact161 Shared03.fact587 Shared03.fact652 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1233 : BaireSpace (sp24) :=
  propLogic73 _ _ _ Shared02.fact864 fact1232 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1234 : T0Space (sp24) :=
  propLogic73 _ _ _ Shared03.fact460 fact342 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1235 : TopologyByExample.TDSpace (sp49) :=
  propLogic62 _ _ _ Shared03.fact189 Shared03.fact608 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1236 : ¬(T1Space (sp49)) :=
  have _h2698 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic61 _ _ _ Shared03.fact191 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2702 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2703 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic63 _ _ _ Shared03.fact599 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1238 : ¬(T2Space (sp49)) :=
  have _h2706 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact613 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1239 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2710 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2711 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact565 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2714 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact563 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1241 : ¬(Finite (sp49)) :=
  have _h2718 : Nonempty TopologyByExample.KhalimskyLine := condition321
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition322
  propLogic64 _ _ _ Shared03.fact594 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1242 : TopologyByExample.TDSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact422 Shared03.fact279 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1243 : ¬(T1Space (sp55)) :=
  propLogic42 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1244 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic42 _ _ _ Shared03.fact273 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1245 : ¬(T2Space (sp55)) :=
  propLogic42 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1246 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic42 _ _ _ Shared03.fact270 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1247 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic42 _ _ _ Shared03.fact277 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1248 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic42 _ _ _ Shared03.fact278 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1249 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic48 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1250 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic48 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1251 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1252 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1253 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(CompactSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : ¬(PrespectralSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic72 _ _ _ Shared03.fact371 Shared03.fact264 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic48 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(Finite (sp55)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(Countable (sp55)) :=
  propLogic48 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : FirstCountableTopology (sp55) :=
  propLogic72 _ _ _ Shared03.fact401 Shared03.fact272 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : SecondCountableTopology (sp55) :=
  propLogic72 _ _ _ Shared03.fact400 Shared03.fact275 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : BaireSpace (sp55) :=
  propLogic72 _ _ _ Shared00.fact199 Shared03.fact261 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : T0Space (sp55) :=
  propLogic72 _ _ _ Shared03.fact425 Shared03.fact276 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic39 _ _ fact392 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1267 : ¬(T1Space (sp19)) :=
  have _h2772 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1268 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2775 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1269 : ¬(T2Space (sp19)) :=
  have _h2778 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1270 : TopologyByExample.DSpace (sp19) :=
  propLogic40 _ _ fact396 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1271 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic39 _ _ fact397 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1272 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic39 _ _ fact398 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1273 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic93 _ _ fact399 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1274 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic97 _ _ _ fact400 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1275 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic39 _ _ fact401 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1276 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic39 _ _ fact402 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1277 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic39 _ _ fact403 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1278 : ¬(CompactSpace (sp19)) :=
  propLogic39 _ _ fact404 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1279 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic39 _ _ fact405 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1280 : ¬(PrespectralSpace (sp19)) :=
  propLogic39 _ _ fact406 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1281 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic40 _ _ fact407 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1282 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic39 _ _ fact408 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1283 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2807 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1284 : ¬(Finite (sp19)) :=
  propLogic39 _ _ fact410 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1285 : ¬(Countable (sp19)) :=
  propLogic39 _ _ fact411 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1286 : FirstCountableTopology (sp19) :=
  propLogic40 _ _ fact412 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1287 : SecondCountableTopology (sp19) :=
  propLogic40 _ _ fact413 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1288 : BaireSpace (sp19) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1289 : T0Space (sp19) :=
  propLogic40 _ _ fact415 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1290 : TopologyByExample.TDSpace (sp45) :=
  propLogic40 _ _ Shared03.fact423 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1291 : ¬(T1Space (sp45)) :=
  have _h2824 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1292 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h2827 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1293 : ¬(T2Space (sp45)) :=
  have _h2830 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1294 : TopologyByExample.DSpace (sp45) :=
  propLogic40 _ _ Shared03.fact393 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1295 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact432 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1296 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact420 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1297 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic93 _ _ Shared03.fact357 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1298 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic97 _ _ _ Shared03.fact416 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1299 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact365 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1300 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact367 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1301 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact385 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1302 : ¬(CompactSpace (sp45)) :=
  propLogic39 _ _ fact443 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1303 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact406 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1304 : ¬(PrespectralSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact381 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1305 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic40 _ _ Shared03.fact374 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1306 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic39 _ _ Shared03.fact412 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1307 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2859 : Nonempty (sp64) := condition499
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1308 : ¬(Finite (sp45)) :=
  propLogic39 _ _ Shared03.fact398 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1309 : ¬(Countable (sp45)) :=
  propLogic39 _ _ Shared03.fact390 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1310 : FirstCountableTopology (sp45) :=
  propLogic40 _ _ Shared03.fact404 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1311 : SecondCountableTopology (sp45) :=
  propLogic40 _ _ Shared03.fact418 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1312 : BaireSpace (sp45) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1313 : T0Space (sp45) :=
  propLogic40 _ _ Shared03.fact427 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1314 : ¬(TopologyByExample.TDSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact461 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(T1Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic42 _ _ _ Shared03.fact800 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : ¬(T2Space (sp57)) :=
  propLogic42 _ _ _ Shared03.fact813 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : TopologyByExample.DSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact392 Shared03.fact473 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic72 _ _ _ Shared00.fact222 Shared03.fact475 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : TopologyByExample.SoberSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact383 Shared03.fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic48 _ _ _ Shared00.fact192 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact220 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact198 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact197 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : ¬(CompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact410 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact379 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : ¬(PrespectralSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact380 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic72 _ _ _ Shared03.fact371 Shared03.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic48 _ _ _ Shared03.fact411 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic48 _ _ _ Shared00.fact223 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : ¬(Finite (sp57)) :=
  propLogic48 _ _ _ Shared00.fact215 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1333 : ¬(Countable (sp57)) :=
  propLogic48 _ _ _ Shared03.fact389 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : FirstCountableTopology (sp57) :=
  propLogic72 _ _ _ Shared03.fact401 Shared03.fact504 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : SecondCountableTopology (sp57) :=
  propLogic72 _ _ _ Shared03.fact400 Shared03.fact503 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : BaireSpace (sp57) :=
  propLogic72 _ _ _ Shared00.fact199 Shared02.fact864 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : T0Space (sp57) :=
  propLogic72 _ _ _ Shared03.fact425 Shared03.fact460 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : TopologyByExample.TDSpace (sp30) :=
  propLogic40 _ _ fact1242 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1339 : Nonempty (sp55) := by
  have h2925 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1004
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2925
  have h2924 : Nonempty (sp55) := inferInstance
  exact h2924
private theorem fact1340 : ¬(T1Space (sp30)) :=
  have _h2926 : Nonempty (sp55) := condition1339
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h2929 : Nonempty (sp55) := condition1339
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1342 : ¬(T2Space (sp30)) :=
  have _h2932 : Nonempty (sp55) := condition1339
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1343 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic39 _ _ fact1246 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1344 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic39 _ _ fact1247 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1345 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic39 _ _ fact1248 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1346 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic39 _ _ fact1249 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic39 _ _ fact1250 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1348 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic39 _ _ fact1251 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1349 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic39 _ _ fact1252 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1350 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic39 _ _ fact1253 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1351 : CompactSpace (sp30) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1352 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic39 _ _ fact1255 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1353 : ¬(PrespectralSpace (sp30)) :=
  propLogic39 _ _ fact1256 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1354 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic40 _ _ fact1257 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1355 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic39 _ _ fact1258 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1356 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h2961 : Nonempty (sp55) := condition1339
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1357 : ¬(Finite (sp30)) :=
  propLogic39 _ _ fact1260 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1358 : ¬(Countable (sp30)) :=
  propLogic39 _ _ fact1261 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1359 : FirstCountableTopology (sp30) :=
  propLogic40 _ _ fact1262 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1360 : SecondCountableTopology (sp30) :=
  propLogic40 _ _ fact1263 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1361 : BaireSpace (sp30) :=
  propLogic40 _ _ fact1264 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1362 : T0Space (sp30) :=
  propLogic40 _ _ fact1265 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1363 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic34 _ _ fact471 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1364 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1363 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1365 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic34 _ _ fact480 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1366 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1365 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1367 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp21)))
private theorem fact1368 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp21)) :=
  have _h2988 : Nonempty (sp40) := condition475
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1369 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic36 _ _ fact1368 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp21)))
private theorem fact1370 : ¬(T2Space (sp4)) :=
  propLogic20 _ _ _ fact1367 fact1369 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1371 : TopologyByExample.DSpace (sp4) :=
  propLogic33 _ _ fact479 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1372 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic34 _ _ fact481 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1373 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic36 _ _ fact482 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1374 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic98 _ _ _ fact483 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1375 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic34 _ _ fact484 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1376 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic34 _ _ fact485 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1377 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic34 _ _ fact486 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1378 : CompactSpace (sp4) :=
  propLogic33 _ _ fact487 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1379 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic34 _ _ fact488 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1380 : ¬(PrespectralSpace (sp4)) :=
  propLogic34 _ _ fact489 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1381 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic33 _ _ fact490 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1382 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic34 _ _ fact491 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1383 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1367 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1384 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1382 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1385 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic12 _ _ _ fact1383 fact1384 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1386 : ¬(Finite (sp4)) :=
  propLogic34 _ _ fact493 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1387 : ¬(Countable (sp4)) :=
  propLogic34 _ _ fact494 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1388 : FirstCountableTopology (sp4) :=
  propLogic33 _ _ fact495 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1389 : SecondCountableTopology (sp4) :=
  propLogic33 _ _ fact496 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1390 : BaireSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1391 : T0Space (sp4) :=
  propLogic33 _ _ fact498 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1392 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic39 _ _ fact1314 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1393 : Nonempty (sp57) := by
  have h3038 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h3038
  have h3037 : Nonempty (sp57) := inferInstance
  exact h3037
private theorem fact1394 : ¬(T1Space (sp35)) :=
  have _h3039 : Nonempty (sp57) := condition1393
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h3042 : Nonempty (sp57) := condition1393
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1396 : ¬(T2Space (sp35)) :=
  have _h3045 : Nonempty (sp57) := condition1393
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1397 : TopologyByExample.DSpace (sp35) :=
  propLogic40 _ _ fact1318 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1398 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic40 _ _ fact1319 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1399 : TopologyByExample.SoberSpace (sp35) :=
  propLogic40 _ _ fact1320 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic39 _ _ fact1321 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1401 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic39 _ _ fact1322 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic39 _ _ fact1323 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic39 _ _ fact1324 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1404 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic39 _ _ fact1325 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1405 : CompactSpace (sp35) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1406 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic39 _ _ fact1327 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1407 : ¬(PrespectralSpace (sp35)) :=
  propLogic39 _ _ fact1328 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1408 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic40 _ _ fact1329 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic39 _ _ fact1330 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h3074 : Nonempty (sp57) := condition1393
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1411 : ¬(Finite (sp35)) :=
  propLogic39 _ _ fact1332 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1412 : ¬(Countable (sp35)) :=
  propLogic39 _ _ fact1333 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1413 : FirstCountableTopology (sp35) :=
  propLogic40 _ _ fact1334 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1414 : SecondCountableTopology (sp35) :=
  propLogic40 _ _ fact1335 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1415 : BaireSpace (sp35) :=
  propLogic40 _ _ fact1336 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1416 : T0Space (sp35) :=
  propLogic40 _ _ fact1337 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1417 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic39 _ _ fact522 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1418 : Nonempty (sp14) := by
  have h3092 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h3092
  have h3091 : Nonempty (sp14) := inferInstance
  exact h3091
private theorem fact1419 : ¬(T1Space (sp1)) :=
  have _h3093 : Nonempty (sp14) := condition1418
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3096 : Nonempty (sp14) := condition1418
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1421 : ¬(T2Space (sp1)) :=
  have _h3099 : Nonempty (sp14) := condition1418
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1422 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic39 _ _ fact527 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic39 _ _ fact529 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic39 _ _ fact531 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic93 _ _ fact532 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic97 _ _ _ fact534 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic39 _ _ fact536 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic39 _ _ fact538 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1429 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic40 _ _ fact540 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1430 : ¬(CompactSpace (sp1)) :=
  propLogic39 _ _ fact542 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1431 : LocallyCompactSpace (sp1) :=
  propLogic40 _ _ fact544 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1432 : PrespectralSpace (sp1) :=
  propLogic40 _ _ fact546 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1433 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic40 _ _ fact548 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic39 _ _ fact550 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3128 : Nonempty (sp14) := condition1418
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1436 : ¬(Finite (sp1)) :=
  propLogic39 _ _ fact552 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1437 : Countable (sp1) :=
  propLogic40 _ _ fact554 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1438 : FirstCountableTopology (sp1) :=
  propLogic40 _ _ fact556 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1439 : SecondCountableTopology (sp1) :=
  propLogic40 _ _ fact558 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1440 : BaireSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1441 : T0Space (sp1) :=
  propLogic40 _ _ fact562 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1442 : TopologyByExample.TDSpace (sp18) :=
  propLogic40 _ _ fact563 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1443 : Nonempty (sp39) := by
  have h3146 : Nonempty TopologyByExample.KhalimskyLine := condition321
  let : Nonempty TopologyByExample.KhalimskyLine := h3146
  have h3145 : Nonempty (sp39) := inferInstance
  exact h3145
private theorem fact1444 : ¬(T1Space (sp18)) :=
  have _h3147 : Nonempty (sp39) := condition1443
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3150 : Nonempty (sp39) := condition1443
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1446 : ¬(T2Space (sp18)) :=
  have _h3153 : Nonempty (sp39) := condition1443
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1447 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic39 _ _ fact526 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic39 _ _ fact528 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic39 _ _ fact530 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic93 _ _ fact567 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic97 _ _ _ fact533 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic39 _ _ fact535 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic39 _ _ fact537 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1454 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic40 _ _ fact539 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1455 : ¬(CompactSpace (sp18)) :=
  propLogic39 _ _ fact541 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1456 : LocallyCompactSpace (sp18) :=
  propLogic40 _ _ fact543 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1457 : PrespectralSpace (sp18) :=
  propLogic40 _ _ fact545 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1458 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic40 _ _ fact547 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1459 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic39 _ _ fact549 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1460 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3182 : Nonempty (sp39) := condition1443
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1461 : ¬(Finite (sp18)) :=
  propLogic39 _ _ fact569 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1462 : Countable (sp18) :=
  propLogic40 _ _ fact553 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1463 : FirstCountableTopology (sp18) :=
  propLogic40 _ _ fact555 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1464 : SecondCountableTopology (sp18) :=
  propLogic40 _ _ fact557 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1465 : BaireSpace (sp18) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1466 : T0Space (sp18) :=
  propLogic40 _ _ fact561 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1467 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic39 _ _ fact570 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1468 : ¬(T1Space (sp15)) :=
  have _h3199 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1469 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3202 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1470 : ¬(T2Space (sp15)) :=
  have _h3205 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1471 : TopologyByExample.DSpace (sp15) :=
  propLogic40 _ _ fact574 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1472 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic39 _ _ fact575 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1473 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic39 _ _ fact576 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1474 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic93 _ _ fact577 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1475 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic97 _ _ _ fact578 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1476 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic39 _ _ fact579 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1477 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic39 _ _ fact580 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1478 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic40 _ _ fact581 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1479 : ¬(CompactSpace (sp15)) :=
  propLogic39 _ _ fact582 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1480 : LocallyCompactSpace (sp15) :=
  propLogic40 _ _ fact583 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1481 : PrespectralSpace (sp15) :=
  propLogic40 _ _ fact584 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1482 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic40 _ _ fact585 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1483 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic39 _ _ fact586 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1484 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3234 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1485 : ¬(Finite (sp15)) :=
  propLogic39 _ _ fact588 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1486 : Countable (sp15) :=
  propLogic40 _ _ fact589 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1487 : FirstCountableTopology (sp15) :=
  propLogic40 _ _ fact590 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1488 : SecondCountableTopology (sp15) :=
  propLogic40 _ _ fact591 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1489 : BaireSpace (sp15) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1490 : T0Space (sp15) :=
  propLogic40 _ _ fact593 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1491 : TopologyByExample.TDSpace (sp41) :=
  propLogic40 _ _ fact594 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1492 : ¬(T1Space (sp41)) :=
  have _h3251 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1493 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3254 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1494 : ¬(T2Space (sp41)) :=
  have _h3257 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1495 : TopologyByExample.DSpace (sp41) :=
  propLogic40 _ _ fact598 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1496 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic39 _ _ fact599 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1497 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic39 _ _ fact600 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1498 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic93 _ _ fact601 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1499 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic97 _ _ _ fact602 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1500 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic39 _ _ fact603 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1501 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic39 _ _ fact604 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1502 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic40 _ _ fact605 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1503 : ¬(CompactSpace (sp41)) :=
  propLogic39 _ _ fact606 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1504 : LocallyCompactSpace (sp41) :=
  propLogic40 _ _ fact607 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1505 : PrespectralSpace (sp41) :=
  propLogic40 _ _ fact608 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1506 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic40 _ _ fact609 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1507 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic39 _ _ fact610 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1508 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3286 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1509 : ¬(Finite (sp41)) :=
  propLogic39 _ _ fact612 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1510 : Countable (sp41) :=
  propLogic40 _ _ fact613 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1511 : FirstCountableTopology (sp41) :=
  propLogic40 _ _ fact614 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1512 : SecondCountableTopology (sp41) :=
  propLogic40 _ _ fact615 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1513 : BaireSpace (sp41) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1514 : T0Space (sp41) :=
  propLogic40 _ _ fact617 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1515 : TopologyByExample.DSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact473 Shared03.fact173 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1516 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact475 Shared03.fact193 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1517 : TopologyByExample.SoberSpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact474 Shared03.fact186 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1518 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic76 _ _ _ Shared03.fact976 Shared03.fact184 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1519 : BaireSpace (sp53) :=
  propLogic76 _ _ _ Shared02.fact864 Shared03.fact161 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1520 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic34 _ _ fact648 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1521 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1520 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1522 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic34 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1522 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1524 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1525 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h3323 : Nonempty (sp37) := condition649
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1526 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic36 _ _ fact1525 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1527 : ¬(T2Space (sp2)) :=
  propLogic20 _ _ _ fact1524 fact1526 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1528 : TopologyByExample.DSpace (sp2) :=
  propLogic33 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic34 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic36 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic98 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic34 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic34 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1534 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic33 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1535 : CompactSpace (sp2) :=
  propLogic33 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1536 : LocallyCompactSpace (sp2) :=
  propLogic33 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1537 : PrespectralSpace (sp2) :=
  propLogic33 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic33 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic34 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1540 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1524 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1541 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1539 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1542 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ fact1540 fact1541 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1543 : ¬(Finite (sp2)) :=
  propLogic34 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1544 : Countable (sp2) :=
  propLogic33 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1545 : FirstCountableTopology (sp2) :=
  propLogic33 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1546 : SecondCountableTopology (sp2) :=
  propLogic33 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1547 : BaireSpace (sp2) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1548 : T0Space (sp2) :=
  propLogic33 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1549 : TopologyByExample.TDSpace (sp22) :=
  propLogic33 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp43)))
private theorem fact1550 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp43)))
private theorem fact1551 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1550 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1552 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic29 _ («conditional_rule.closed-extension-isolated-point» (X := (sp43)))
private theorem fact1553 : PreconnectedSpace (sp43) :=
  propLogic29 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1554 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic64 _ _ _ Shared01.fact194 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1555 : ¬(TopologyByExample.HasDispersionPoint (sp43)) :=
  propLogic113 _ _ fact1554 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1556 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic64 _ _ _ Shared01.fact179 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1557 : ¬(CompletelyNormalSpace (sp43)) :=
  propLogic39 _ _ fact1556 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1558 : ¬(TopologyByExample.BiconnectedSpace (sp43)) :=
  propLogic115 _ _ _ _ fact675 fact1555 fact1557 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp43)) (h1 := h1) (h3 := h3))
private theorem fact1559 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic116 _ _ _ fact1553 fact1558 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp43)))
private theorem fact1560 : ¬(Subsingleton (sp22)) :=
  propLogic3 _ _ fact1559 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1561 : ¬(T1Space (sp22)) :=
  propLogic4 _ _ _ _ fact1551 fact1552 fact1560 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1562 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic34 _ _ fact679 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1563 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1562 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1564 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp43)) :=
  have _h3402 : Nonempty (sp63) := condition674
  propLogic41 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1565 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic36 _ _ fact1564 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp43)))
private theorem fact1566 : ¬(T2Space (sp22)) :=
  propLogic20 _ _ _ fact1550 fact1565 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1567 : TopologyByExample.DSpace (sp22) :=
  propLogic33 _ _ fact678 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1568 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic34 _ _ fact680 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1569 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic36 _ _ fact681 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1570 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact682 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1571 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic34 _ _ fact683 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1572 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic34 _ _ fact684 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1573 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic33 _ _ fact685 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1574 : CompactSpace (sp22) :=
  propLogic33 _ _ fact686 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1575 : LocallyCompactSpace (sp22) :=
  propLogic33 _ _ fact687 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1576 : PrespectralSpace (sp22) :=
  propLogic33 _ _ fact688 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1577 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic33 _ _ fact689 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1578 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic34 _ _ fact690 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1579 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1578 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1580 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic12 _ _ _ fact1551 fact1579 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1581 : ¬(Finite (sp22)) :=
  propLogic34 _ _ fact692 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1582 : Countable (sp22) :=
  propLogic33 _ _ fact693 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1583 : FirstCountableTopology (sp22) :=
  propLogic33 _ _ fact694 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1584 : SecondCountableTopology (sp22) :=
  propLogic33 _ _ fact695 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1585 : BaireSpace (sp22) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1586 : T0Space (sp22) :=
  propLogic33 _ _ fact697 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1587 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic39 _ _ Shared01.fact952 («conditional_rule.open-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1588 : Nonempty (sp53) := by
  have h3450 : Nonempty TopologyByExample.NatTopScottSpace := condition473
  let : Nonempty TopologyByExample.NatTopScottSpace := h3450
  have h3449 : Nonempty (sp53) := inferInstance
  exact h3449
private theorem fact1589 : ¬(T1Space (sp29)) :=
  have _h3451 : Nonempty (sp53) := condition1588
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1590 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3454 : Nonempty (sp53) := condition1588
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1591 : ¬(T2Space (sp29)) :=
  have _h3457 : Nonempty (sp53) := condition1588
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1592 : TopologyByExample.DSpace (sp29) :=
  propLogic40 _ _ fact1515 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1593 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic40 _ _ fact1516 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1594 : TopologyByExample.SoberSpace (sp29) :=
  propLogic40 _ _ fact1517 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1595 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic39 _ _ Shared01.fact938 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1596 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic40 _ _ fact1518 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1597 : TopologyByExample.BSpace (sp29) :=
  propLogic40 _ _ Shared01.fact939 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1598 : TopologyByExample.CSpace (sp29) :=
  propLogic40 _ _ Shared01.fact940 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1599 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic40 _ _ Shared01.fact944 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1600 : CompactSpace (sp29) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1601 : LocallyCompactSpace (sp29) :=
  propLogic40 _ _ Shared01.fact949 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1602 : PrespectralSpace (sp29) :=
  propLogic40 _ _ Shared01.fact943 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1603 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic40 _ _ Shared01.fact941 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1604 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic39 _ _ Shared01.fact950 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1605 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3486 : Nonempty (sp53) := condition1588
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1606 : ¬(Finite (sp29)) :=
  propLogic39 _ _ Shared01.fact946 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1607 : Countable (sp29) :=
  propLogic40 _ _ Shared01.fact945 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1608 : FirstCountableTopology (sp29) :=
  propLogic40 _ _ Shared01.fact947 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1609 : SecondCountableTopology (sp29) :=
  propLogic40 _ _ Shared01.fact951 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1610 : BaireSpace (sp29) :=
  propLogic40 _ _ fact1519 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1611 : T0Space (sp29) :=
  propLogic40 _ _ Shared01.fact953 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1612 : TopologyByExample.TDSpace (sp59) :=
  propLogic40 _ _ Shared03.fact189 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1613 : ¬(T1Space (sp59)) :=
  have _h3503 : Nonempty TopologyByExample.KhalimskyLine := condition321
  propLogic41 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1614 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h3506 : Nonempty TopologyByExample.KhalimskyLine := condition321
  propLogic41 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1615 : ¬(T2Space (sp59)) :=
  have _h3509 : Nonempty TopologyByExample.KhalimskyLine := condition321
  propLogic41 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1616 : TopologyByExample.DSpace (sp59) :=
  propLogic40 _ _ Shared03.fact173 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1617 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic40 _ _ Shared03.fact193 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1618 : TopologyByExample.SoberSpace (sp59) :=
  propLogic40 _ _ Shared03.fact186 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1619 : AlexandrovDiscrete (sp59) :=
  propLogic40 _ _ Shared03.fact158 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1620 : TopologyByExample.ScottTopologySpace (sp59) :=
  propLogic40 _ _ Shared03.fact184 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1621 : TopologyByExample.BSpace (sp59) :=
  propLogic40 _ _ Shared03.fact159 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : TopologyByExample.CSpace (sp59) :=
  propLogic40 _ _ Shared03.fact163 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic40 _ _ Shared03.fact171 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1624 : CompactSpace (sp59) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1625 : LocallyCompactSpace (sp59) :=
  propLogic40 _ _ Shared03.fact170 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1626 : PrespectralSpace (sp59) :=
  propLogic40 _ _ Shared03.fact168 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1627 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic40 _ _ Shared03.fact164 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1628 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic39 _ _ Shared03.fact180 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1629 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h3538 : Nonempty TopologyByExample.KhalimskyLine := condition321
  propLogic41 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1630 : ¬(Finite (sp59)) :=
  propLogic39 _ _ Shared03.fact174 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1631 : Countable (sp59) :=
  propLogic40 _ _ Shared03.fact172 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1632 : FirstCountableTopology (sp59) :=
  propLogic40 _ _ Shared03.fact175 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1633 : SecondCountableTopology (sp59) :=
  propLogic40 _ _ Shared03.fact185 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1634 : BaireSpace (sp59) :=
  propLogic40 _ _ Shared03.fact161 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1635 : T0Space (sp59) :=
  propLogic40 _ _ Shared03.fact188 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact198) (dec_true fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact221, realises231⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact222, fact223, fact224, fact225, fact70, fact72, fact74, fact226, fact77, fact227, fact228, fact229, fact230, fact232, fact234, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact226) (dec_false fact77) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_true fact232) (dec_true fact234) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_true fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_true fact246) (dec_false fact247) (dec_true fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_true fact256) (dec_false fact257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact258, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact259, fact260, fact261, fact262, fact264, fact266, fact268, fact269, fact271, fact273, fact275, fact277, fact279, fact281, fact283, fact285, fact287, fact288, fact289, fact291, fact293, fact295, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact264) (dec_false fact266) (dec_false fact268) (dec_false fact269) (dec_false fact271) (dec_false fact273) (dec_false fact275) (dec_true fact277) (dec_false fact279) (dec_true fact281) (dec_true fact283) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact291) (dec_true fact293) (dec_true fact295) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact299, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact300, fact301, fact302, fact303, fact263, fact265, fact267, fact304, fact270, fact272, fact274, fact276, fact278, fact280, fact282, fact284, fact286, fact305, fact306, fact290, fact292, fact294, fact296⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact263) (dec_false fact265) (dec_false fact267) (dec_false fact304) (dec_false fact270) (dec_false fact272) (dec_false fact274) (dec_true fact276) (dec_false fact278) (dec_true fact280) (dec_true fact282) (dec_false fact284) (dec_false fact286) (dec_false fact305) (dec_false fact306) (dec_false fact290) (dec_true fact292) (dec_true fact294) (dec_false fact296)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact298, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact307, fact308, fact309, fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact320, fact324, fact326, fact328, fact330, fact332, fact333, fact334, fact336, fact338, fact340, fact341⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_false fact310) (dec_true fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_true fact320) (dec_false fact324) (dec_true fact326) (dec_true fact328) (dec_false fact330) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_false fact336) (dec_true fact338) (dec_true fact340) (dec_false fact341)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact343, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_true fact357) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_true fact365) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact367, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_true fact383) (dec_false fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_true fact389) (dec_false fact390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact391, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_false fact406) (dec_true fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_true fact413) (dec_false fact414)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact415, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_true fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_true fact437) (dec_false fact438)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact439, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared03.fact423, fact440, fact441, fact442, Shared03.fact393, Shared03.fact432, Shared03.fact420, Shared03.fact357, Shared03.fact416, Shared03.fact365, Shared03.fact367, Shared03.fact385, fact443, Shared03.fact406, Shared03.fact381, Shared03.fact374, Shared03.fact412, fact444, Shared03.fact398, Shared03.fact390, Shared03.fact404, Shared03.fact418, fact445⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true Shared03.fact423) (dec_true fact440) (dec_false fact441) (dec_false fact442) (dec_true Shared03.fact393) (dec_false Shared03.fact432) (dec_false Shared03.fact420) (dec_false Shared03.fact357) (dec_false Shared03.fact416) (dec_false Shared03.fact365) (dec_false Shared03.fact367) (dec_false Shared03.fact385) (dec_false fact443) (dec_false Shared03.fact406) (dec_false Shared03.fact381) (dec_true Shared03.fact374) (dec_false Shared03.fact412) (dec_false fact444) (dec_false Shared03.fact398) (dec_false Shared03.fact390) (dec_true Shared03.fact404) (dec_true Shared03.fact418) (dec_false fact445)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared03.fact427, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact446, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact446) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_true fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_true fact468) (dec_false fact469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact470, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact471, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact471) (dec_false fact476) (dec_false fact477) (dec_false fact478) (dec_true fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_true fact487) (dec_false fact488) (dec_false fact489) (dec_true fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_true fact495) (dec_true fact496) (dec_false fact497)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact498, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨Shared03.fact424, Shared03.fact431, fact500, fact501, Shared03.fact394, Shared03.fact433, Shared03.fact421, Shared03.fact358, Shared03.fact417, Shared03.fact366, Shared03.fact368, Shared03.fact386, Shared03.fact376, Shared03.fact407, Shared03.fact382, Shared03.fact375, Shared03.fact413, fact502, Shared03.fact399, Shared03.fact391, Shared03.fact405, Shared03.fact419, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true Shared03.fact424) (dec_false Shared03.fact431) (dec_false fact500) (dec_false fact501) (dec_true Shared03.fact394) (dec_false Shared03.fact433) (dec_false Shared03.fact421) (dec_false Shared03.fact358) (dec_false Shared03.fact417) (dec_false Shared03.fact366) (dec_false Shared03.fact368) (dec_false Shared03.fact386) (dec_true Shared03.fact376) (dec_false Shared03.fact407) (dec_false Shared03.fact382) (dec_true Shared03.fact375) (dec_false Shared03.fact413) (dec_false fact502) (dec_false Shared03.fact399) (dec_false Shared03.fact391) (dec_true Shared03.fact405) (dec_true Shared03.fact419) (dec_false fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, Shared03.fact428, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact158, fact157, fact161, fact156, fact164, fact166, fact168, fact507, fact508, fact512, fact511, fact513, fact516, fact510, fact517, fact178, fact518, fact184, fact520, fact187, fact514, fact521, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact158) (dec_true fact157) (dec_true fact161) (dec_true fact156) (dec_true fact164) (dec_true fact166) (dec_true fact168) (dec_false fact507) (dec_false fact508) (dec_false fact512) (dec_false fact511) (dec_false fact513) (dec_false fact516) (dec_false fact510) (dec_false fact517) (dec_true fact178) (dec_false fact518) (dec_false fact184) (dec_false fact520) (dec_true fact187) (dec_true fact514) (dec_true fact521) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact196, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact522, fact523, fact524, fact525, fact527, fact529, fact531, fact532, fact534, fact536, fact538, fact540, fact542, fact544, fact546, fact548, fact550, fact551, fact552, fact554, fact556, fact558, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact527) (dec_false fact529) (dec_false fact531) (dec_false fact532) (dec_false fact534) (dec_false fact536) (dec_false fact538) (dec_true fact540) (dec_false fact542) (dec_true fact544) (dec_true fact546) (dec_true fact548) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_true fact554) (dec_true fact556) (dec_true fact558) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact562, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact563, fact564, fact565, fact566, fact526, fact528, fact530, fact567, fact533, fact535, fact537, fact539, fact541, fact543, fact545, fact547, fact549, fact568, fact569, fact553, fact555, fact557, fact559⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact526) (dec_false fact528) (dec_false fact530) (dec_false fact567) (dec_false fact533) (dec_false fact535) (dec_false fact537) (dec_true fact539) (dec_false fact541) (dec_true fact543) (dec_true fact545) (dec_true fact547) (dec_false fact549) (dec_false fact568) (dec_false fact569) (dec_true fact553) (dec_true fact555) (dec_true fact557) (dec_false fact559)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact561, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_true fact581) (dec_false fact582) (dec_true fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_true fact589) (dec_true fact590) (dec_true fact591) (dec_false fact592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact593, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_true fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_true fact605) (dec_false fact606) (dec_true fact607) (dec_true fact608) (dec_true fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_true fact613) (dec_true fact614) (dec_true fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact617, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact628, fact630, fact631, fact632, fact633, fact634, fact636, fact637, fact638, fact639, fact641, fact642, fact643, fact644⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_true fact626) (dec_true fact628) (dec_true fact630) (dec_true fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_true fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_true fact641) (dec_true fact642) (dec_true fact643) (dec_false fact644)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact645, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact646, Shared02.fact856, Shared02.fact837, Shared02.fact861, Shared02.fact827, Shared02.fact862, Shared02.fact848, fact647, Shared02.fact844, fact627, fact629, Shared02.fact826, Shared02.fact819, Shared02.fact838, Shared02.fact823, fact635, Shared02.fact840, Shared02.fact863, Shared02.fact829, fact640, Shared02.fact831, Shared02.fact847, Shared02.fact815⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact646) (dec_false Shared02.fact856) (dec_false Shared02.fact837) (dec_false Shared02.fact861) (dec_false Shared02.fact827) (dec_false Shared02.fact862) (dec_false Shared02.fact848) (dec_true fact647) (dec_true Shared02.fact844) (dec_true fact627) (dec_true fact629) (dec_true Shared02.fact826) (dec_false Shared02.fact819) (dec_true Shared02.fact838) (dec_true Shared02.fact823) (dec_true fact635) (dec_false Shared02.fact840) (dec_false Shared02.fact863) (dec_false Shared02.fact829) (dec_true fact640) (dec_true Shared02.fact831) (dec_true Shared02.fact847) (dec_false Shared02.fact815)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact851, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact648, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact648) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact672, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact673, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact673) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact697, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact698, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact698) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_false fact721)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact722, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact723, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact723) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_false fact746)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact747, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact748, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact748) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_false fact762) (dec_true fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact773, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact774, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact774) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_true fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_true fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact799, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact800, fact801, fact802, fact803, fact804, fact806, fact805, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_true fact804) (dec_true fact806) (dec_true fact805) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_false fact812) (dec_true fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact823, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact824, fact826, fact827, fact828, fact830, fact833, fact832, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact824) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact830) (dec_true fact833) (dec_true fact832) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_true fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact853, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact854, fact855, fact856, fact857, fact858, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_true fact858) (dec_true fact860) (dec_true fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869) (dec_true fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact879, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact880, fact829, fact859, fact831, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact870, fact82, fact58, fact86, fact91, fact96, fact99, fact851⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact880) (dec_true fact829) (dec_true fact859) (dec_true fact831) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact870) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact851)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact881, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact881) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_true fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_true fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_true fact905)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact906, realises759⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_true fact911) (dec_true fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_true fact920) (dec_false fact921) (dec_true fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_true fact929)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact930, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared02.fact111, Shared02.fact94, Shared02.fact99, Shared02.fact93, Shared02.fact120, Shared02.fact128, Shared02.fact126, Shared02.fact98, Shared02.fact124, Shared02.fact105, Shared02.fact112, Shared02.fact116, Shared02.fact114, Shared02.fact115, Shared02.fact104, Shared02.fact113, Shared02.fact123, Shared02.fact103, Shared02.fact121, Shared02.fact119, Shared02.fact122, Shared02.fact125, Shared02.fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared02.fact111) (dec_true Shared02.fact94) (dec_true Shared02.fact99) (dec_true Shared02.fact93) (dec_true Shared02.fact120) (dec_true Shared02.fact128) (dec_true Shared02.fact126) (dec_false Shared02.fact98) (dec_false Shared02.fact124) (dec_false Shared02.fact105) (dec_false Shared02.fact112) (dec_true Shared02.fact116) (dec_false Shared02.fact114) (dec_true Shared02.fact115) (dec_false Shared02.fact104) (dec_true Shared02.fact113) (dec_false Shared02.fact123) (dec_false Shared02.fact103) (dec_false Shared02.fact121) (dec_false Shared02.fact119) (dec_true Shared02.fact122) (dec_false Shared02.fact125) (dec_true Shared02.fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared02.fact127, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_true fact935) (dec_true fact936) (dec_true fact937) (dec_false fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_true fact943) (dec_true fact944) (dec_false fact945) (dec_true fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_false fact952) (dec_true fact953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact954, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_true fact975) (dec_true fact976) (dec_true fact977)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact978, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_true fact984) (dec_true fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1002, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1003, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1003) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_true fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_true fact1027) (dec_true fact1028)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1029, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1030, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1030) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1056, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1057, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1057) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_true fact1078) (dec_true fact1079) (dec_true fact1080)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1081, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1082, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1082) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1106, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1107, fact1108, fact1109, fact1110, fact1111, fact1113, fact1112, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_true fact1113) (dec_true fact1112) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_true fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1130, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_true fact1135) (dec_true fact1136) (dec_true fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_true fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1154, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact200, Shared03.fact199, Shared03.fact215, Shared03.fact219, Shared03.fact212, fact5, Shared03.fact217, Shared03.fact196, Shared03.fact216, Shared03.fact195, Shared03.fact201, Shared03.fact209, Shared03.fact205, Shared03.fact208, Shared03.fact194, Shared03.fact202, Shared03.fact213, Shared03.fact220, Shared03.fact214, Shared03.fact211, fact231, fact233, Shared03.fact198⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact200) (dec_true Shared03.fact199) (dec_false Shared03.fact215) (dec_false Shared03.fact219) (dec_true Shared03.fact212) (dec_true fact5) (dec_true Shared03.fact217) (dec_false Shared03.fact196) (dec_false Shared03.fact216) (dec_false Shared03.fact195) (dec_false Shared03.fact201) (dec_true Shared03.fact209) (dec_false Shared03.fact205) (dec_true Shared03.fact208) (dec_false Shared03.fact194) (dec_false Shared03.fact202) (dec_false Shared03.fact213) (dec_false Shared03.fact220) (dec_false Shared03.fact214) (dec_false Shared03.fact211) (dec_true fact231) (dec_true fact233) (dec_true Shared03.fact198)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact218, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1155, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1155) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_false fact1168) (dec_true fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1179, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1180, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1180) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_false fact1193) (dec_true fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_true fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1204, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1212, fact1213, fact1214, fact1216, fact1218, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_true fact1209) (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1216) (dec_false fact1218) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_true fact1230) (dec_true fact1231) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1234, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1235, fact1236, fact1237, fact1238, fact311, fact1211, fact1210, fact1239, fact1215, fact1217, fact1219, fact319, fact323, fact325, fact327, fact329, fact331, fact1240, fact1241, fact335, fact337, fact339, fact1232⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact311) (dec_true fact1211) (dec_true fact1210) (dec_false fact1239) (dec_false fact1215) (dec_false fact1217) (dec_false fact1219) (dec_true fact319) (dec_false fact323) (dec_true fact325) (dec_true fact327) (dec_false fact329) (dec_false fact331) (dec_false fact1240) (dec_false fact1241) (dec_false fact335) (dec_true fact337) (dec_true fact339) (dec_true fact1232)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact342, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_true fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_true fact1262) (dec_true fact1263) (dec_true fact1264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1265, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_true fact1287) (dec_true fact1288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1289, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1313, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_true fact1318) (dec_true fact1319) (dec_true fact1320) (dec_false fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1337, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1338, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1338) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_true fact1359) (dec_true fact1360) (dec_true fact1361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1362, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1363, fact1364, fact1366, fact1370, fact1371, fact1365, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1363) (dec_false fact1364) (dec_false fact1366) (dec_false fact1370) (dec_true fact1371) (dec_false fact1365) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_false fact1379) (dec_false fact1380) (dec_true fact1381) (dec_false fact1382) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_true fact1388) (dec_true fact1389) (dec_true fact1390)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1391, realises961⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1392, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1392) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_true fact1398) (dec_true fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_false fact1407) (dec_true fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1416, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1417, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1417) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1441, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1442, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1442) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_true fact1456) (dec_true fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1466, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_false fact1470) (dec_true fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_true fact1478) (dec_false fact1479) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488) (dec_true fact1489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1490, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1491) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_true fact1502) (dec_false fact1503) (dec_true fact1504) (dec_true fact1505) (dec_true fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1514, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact952, Shared01.fact954, Shared01.fact948, Shared01.fact955, fact1515, fact1516, fact1517, Shared01.fact938, fact1518, Shared01.fact939, Shared01.fact940, Shared01.fact944, Shared01.fact942, Shared01.fact949, Shared01.fact943, Shared01.fact941, Shared01.fact950, Shared01.fact956, Shared01.fact946, Shared01.fact945, Shared01.fact947, Shared01.fact951, fact1519⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact952) (dec_false Shared01.fact954) (dec_false Shared01.fact948) (dec_false Shared01.fact955) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_false Shared01.fact938) (dec_true fact1518) (dec_true Shared01.fact939) (dec_true Shared01.fact940) (dec_true Shared01.fact944) (dec_false Shared01.fact942) (dec_true Shared01.fact949) (dec_true Shared01.fact943) (dec_true Shared01.fact941) (dec_false Shared01.fact950) (dec_false Shared01.fact956) (dec_false Shared01.fact946) (dec_true Shared01.fact945) (dec_true Shared01.fact947) (dec_true Shared01.fact951) (dec_true fact1519)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact953, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact189, Shared03.fact191, Shared03.fact179, Shared03.fact192, Shared03.fact173, Shared03.fact193, Shared03.fact186, Shared03.fact158, Shared03.fact184, Shared03.fact159, Shared03.fact163, Shared03.fact171, Shared03.fact167, Shared03.fact170, Shared03.fact168, Shared03.fact164, Shared03.fact180, Shared03.fact178, Shared03.fact174, Shared03.fact172, Shared03.fact175, Shared03.fact185, Shared03.fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact189) (dec_false Shared03.fact191) (dec_false Shared03.fact179) (dec_false Shared03.fact192) (dec_true Shared03.fact173) (dec_true Shared03.fact193) (dec_true Shared03.fact186) (dec_true Shared03.fact158) (dec_true Shared03.fact184) (dec_true Shared03.fact159) (dec_true Shared03.fact163) (dec_true Shared03.fact171) (dec_false Shared03.fact167) (dec_true Shared03.fact170) (dec_true Shared03.fact168) (dec_true Shared03.fact164) (dec_false Shared03.fact180) (dec_false Shared03.fact178) (dec_false Shared03.fact174) (dec_true Shared03.fact172) (dec_true Shared03.fact175) (dec_true Shared03.fact185) (dec_true Shared03.fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact188, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1520, fact1521, fact1523, fact1527, fact1528, fact1522, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1520) (dec_false fact1521) (dec_false fact1523) (dec_false fact1527) (dec_true fact1528) (dec_false fact1522) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1542) (dec_false fact1543) (dec_true fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1548, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1549, fact1561, fact1563, fact1566, fact1567, fact1562, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1549) (dec_false fact1561) (dec_false fact1563) (dec_false fact1566) (dec_true fact1567) (dec_false fact1562) (dec_false fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_false fact1578) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1586, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1587, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1587) (dec_false fact1589) (dec_false fact1590) (dec_false fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_true fact1602) (dec_true fact1603) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_true fact1610)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1611, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622) (dec_true fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627) (dec_false fact1628) (dec_false fact1629) (dec_false fact1630) (dec_true fact1631) (dec_true fact1632) (dec_true fact1633) (dec_true fact1634)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1635, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
