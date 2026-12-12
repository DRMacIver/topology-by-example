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
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))
private noncomputable abbrev sp34 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp35 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp54 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp56 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp57 := (TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp62 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.KTopology)
private noncomputable abbrev sp64 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp65 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp67 := TopologyByExample.LineWithOrigins Bool
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition0 : Nonempty TopologyByExample.Telophase := by
  have h2 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h4 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h4
private theorem fact2 : ¬(T1Space (sp57)) :=
  have _h3 : Nonempty TopologyByExample.Telophase := condition0
  have _h5 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic47 _ _ _ Shared01.fact133 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h8 : Nonempty TopologyByExample.Telophase := condition0
  have _h9 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic51 _ _ _ Shared01.fact127 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(T2Space (sp57)) :=
  have _h12 : Nonempty TopologyByExample.Telophase := condition0
  have _h13 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic47 _ _ _ Shared01.fact134 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(CompactSpace (sp57)) :=
  have _h16 : Nonempty TopologyByExample.Telophase := condition0
  have _h17 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic47 _ _ _ Shared03.fact37 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h20 : Nonempty TopologyByExample.Telophase := condition0
  have _h21 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic47 _ _ _ Shared01.fact136 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact7 : ¬(BaireSpace (sp57)) :=
  have _h24 : Nonempty TopologyByExample.Telophase := condition0
  have _h25 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  propLogic54 _ _ _ _ _ _ _ Shared01.fact118 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact8 : TopologyByExample.TDSpace (sp11) :=
  propLogic62 _ _ _ Shared02.fact161 Shared01.fact295 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(T1Space (sp11)) :=
  propLogic33 _ _ _ Shared01.fact272 («conditional_rule.sum-t1» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact176 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(T2Space (sp11)) :=
  propLogic36 _ _ _ Shared02.fact180 («conditional_rule.sum-t2» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : TopologyByExample.DSpace (sp11) :=
  propLogic62 _ _ _ Shared02.fact173 Shared01.fact263 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic2 _ _ Shared02.fact178 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp67)))
private theorem fact14 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic62 _ _ _ fact13 Shared01.fact299 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic33 _ _ _ Shared01.fact294 («conditional_rule.sum-sober» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic36 _ _ _ Shared02.fact157 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact177 («conditional_rule.sum-scott» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact156 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact162 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic33 _ _ _ Shared01.fact260 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(CompactSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact166 («conditional_rule.sum-compact» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic33 _ _ _ Shared01.fact275 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(PrespectralSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact155 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact163 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact174 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact26 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic36 _ _ _ Shared02.fact181 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(Finite (sp11)) :=
  propLogic36 _ _ _ Shared02.fact175 («conditional_rule.sum-finite» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(Countable (sp11)) :=
  propLogic36 _ _ _ Shared02.fact172 («conditional_rule.sum-countable» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(FirstCountableTopology (sp11)) :=
  propLogic33 _ _ _ Shared01.fact269 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : ¬(SecondCountableTopology (sp11)) :=
  propLogic33 _ _ _ Shared01.fact292 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : ¬(BaireSpace (sp11)) :=
  propLogic33 _ _ _ Shared01.fact244 («conditional_rule.sum-baire» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact32 : T0Space (sp11) :=
  propLogic62 _ _ _ Shared02.fact179 Shared01.fact297 («conditional_rule.sum-t0» (X := (sp67)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty (sp57) := by
  have h79 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h79
  have h80 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition1
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h80
  have h78 : Nonempty (sp57) := inferInstance
  exact h78
private theorem fact34 : ¬(T1Space (sp33)) :=
  have _h81 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact35 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h84 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact36 : ¬(T2Space (sp33)) :=
  have _h87 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact37 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h90 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact38 : ¬(BaireSpace (sp33)) :=
  propLogic29 _ _ fact7 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact39 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact40 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h99 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h98 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact39 h99
    exact h98
private theorem fact41 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact42 : T1Space (sp66) :=
  propLogic60 _ _ fact41 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : TopologyByExample.TDSpace (sp66) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp66)))
private theorem fact44 : TopologyByExample.TDSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact161 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : TopologyByExample.TDSpace (sp23) :=
  propLogic64 _ _ _ fact43 fact44 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition46 : Nonempty (sp67) := by
  have h109 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h109
  have h110 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h109
    exact (inferInstance))
  let : Nonempty Bool := h110
  have h108 : Nonempty (sp67) := (by
    let I := Bool
    let h_nontrivial := h109
    let h_nonempty := h110
    exact (inferInstance))
  exact h108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition47 : Nonempty TopologyByExample.NatUpperSpace := by
  have h112 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h112
private theorem fact48 : ¬(T1Space (sp51)) :=
  have _h111 : Nonempty (sp67) := condition46
  have _h113 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic33 _ _ _ Shared03.fact593 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact49 : ¬(T1Space (sp23)) :=
  propLogic47 _ _ _ fact48 («conditional_rule.sum-t1» (X := (sp66)) (Y := (sp51)))
private theorem fact50 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h118 : Nonempty (sp67) := condition46
  have _h119 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic41 _ _ _ Shared02.fact176 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact51 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic47 _ _ _ fact50 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (sp51)))
private theorem fact52 : ¬(T2Space (sp51)) :=
  have _h124 : Nonempty (sp67) := condition46
  have _h125 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact180 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(T2Space (sp23)) :=
  propLogic47 _ _ _ fact52 («conditional_rule.sum-t2» (X := (sp66)) (Y := (sp51)))
private theorem fact54 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h130 : Nonempty (sp67) := condition46
  have _h131 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic33 _ _ _ Shared03.fact539 («conditional_rule.product-d-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact55 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic47 _ _ _ fact54 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (sp51)))
private theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h136 : Nonempty (sp67) := condition46
  have _h137 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic38 _ _ _ _ _ Shared03.fact752 («conditional_rule.product-well-filtered-transfers» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic47 _ _ _ fact56 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (sp51)))
private theorem fact58 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h142 : Nonempty (sp67) := condition46
  have _h143 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic33 _ _ _ Shared03.fact753 («conditional_rule.product-sober» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact59 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic47 _ _ _ fact58 («conditional_rule.sum-sober» (X := (sp66)) (Y := (sp51)))
private theorem fact60 : ¬(LocallyPathConnectedSpace (sp66)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact61 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp66)))
private theorem fact62 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic50 _ _ _ fact61 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (sp51)))
private theorem fact63 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic11 _ _ _ fact43 fact61 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp66)))
private theorem fact64 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic50 _ _ _ fact63 («conditional_rule.sum-scott» (X := (sp66)) (Y := (sp51)))
private theorem fact65 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact66 : TopologyByExample.KCSpace (sp66) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ fact40 fact65 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact68 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact70 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact69 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact71 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ _ fact68 fact70 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic39 _ _ fact71 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(PrespectralSpace (sp66)) :=
  propLogic6 _ _ _ fact66 fact72 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp66)))
private theorem fact74 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic0 _ _ fact73 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp66)))
private theorem fact75 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic50 _ _ _ fact74 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (sp51)))
private theorem fact76 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic11 _ _ _ fact43 fact61 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp66)))
private theorem fact77 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic50 _ _ _ fact76 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (sp51)))
private theorem fact78 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact79 : RegularSpace (sp66) :=
  propLogic100 _ _ _ _ fact40 fact78 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact80 : CompactSpace (sp66) :=
  propLogic61 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : WeaklyLocallyCompactSpace (sp66) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp66)))
private theorem fact82 : LocallyCompactSpace (sp66) :=
  propLogic16 _ _ _ fact79 fact81 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp66)))
private theorem fact83 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp66)))
private theorem fact84 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact170 Shared03.fact383 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact85 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic64 _ _ _ fact83 fact84 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (sp51)))
private theorem fact86 : ¬(CompactSpace (sp51)) :=
  have _h190 : Nonempty (sp67) := condition46
  have _h191 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact166 («conditional_rule.product-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact87 : ¬(CompactSpace (sp23)) :=
  propLogic47 _ _ _ fact86 («conditional_rule.sum-compact» (X := (sp66)) (Y := (sp51)))
private theorem fact88 : LocallyCompactSpace (sp51) :=
  propLogic16 _ _ _ Shared02.fact169 Shared03.fact382 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact89 : LocallyCompactSpace (sp23) :=
  propLogic64 _ _ _ fact82 fact88 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (sp51)))
private theorem fact90 : ¬(PrespectralSpace (sp23)) :=
  propLogic50 _ _ _ fact73 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (sp51)))
private theorem fact91 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h202 : Nonempty (sp67) := condition46
  have _h203 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic46 _ _ _ _ _ Shared02.fact163 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact92 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic47 _ _ _ fact91 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (sp51)))
private theorem fact93 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact94 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact95 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic39 _ _ fact95 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic50 _ _ _ fact96 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (sp51)))
private theorem fact98 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic50 _ _ _ fact72 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (sp51)))
private theorem fact99 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact94 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(Finite (sp66)) :=
  propLogic58 _ _ fact99 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact101 : ¬(Finite (sp23)) :=
  propLogic50 _ _ _ fact100 («conditional_rule.sum-finite» (X := (sp66)) (Y := (sp51)))
private theorem fact102 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact103 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : ¬(Countable (sp66)) :=
  propLogic58 _ _ fact104 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact106 : ¬(Countable (sp23)) :=
  propLogic50 _ _ _ fact105 («conditional_rule.sum-countable» (X := (sp66)) (Y := (sp51)))
private theorem fact107 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact108 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact109 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic63 _ _ _ fact107 fact108 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact110 : ¬(FirstCountableTopology (sp66)) :=
  propLogic115 _ _ _ fact41 fact109 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact111 : ¬(FirstCountableTopology (sp23)) :=
  propLogic50 _ _ _ fact110 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (sp51)))
private theorem fact112 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact113 : ¬(SecondCountableTopology (sp66)) :=
  propLogic39 _ _ fact112 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact114 : ¬(SecondCountableTopology (sp23)) :=
  propLogic50 _ _ _ fact113 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (sp51)))
private theorem fact115 : ¬(BaireSpace (sp51)) :=
  have _h244 : Nonempty (sp67) := condition46
  have _h245 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic79 _ _ _ _ _ _ _ Shared03.fact369 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact116 : ¬(BaireSpace (sp23)) :=
  propLogic47 _ _ _ fact115 («conditional_rule.sum-baire» (X := (sp66)) (Y := (sp51)))
private theorem fact117 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact118 : T0Space (sp66) :=
  propLogic60 _ _ fact117 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact119 : T0Space (sp51) :=
  propLogic16 _ _ _ Shared02.fact179 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact120 : T0Space (sp23) :=
  propLogic64 _ _ _ fact118 fact119 («conditional_rule.sum-t0» (X := (sp66)) (Y := (sp51)))
private theorem fact121 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic94 _ _ _ Shared02.fact851 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact122 : ¬(T1Space (sp19)) :=
  propLogic94 _ _ _ Shared02.fact855 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h263 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h263
private theorem fact124 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h262 : Nonempty (sp67) := condition46
  have _h264 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic51 _ _ _ Shared03.fact345 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic93 _ _ _ fact124 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact126 : ¬(T2Space (sp43)) :=
  have _h269 : Nonempty (sp67) := condition46
  have _h270 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared03.fact359 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(T2Space (sp19)) :=
  propLogic93 _ _ _ fact126 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact128 : TopologyByExample.DSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact173 Shared03.fact340 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.DSpace (sp19) :=
  propLogic92 _ _ _ Shared02.fact844 fact128 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact130 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h279 : Nonempty (sp67) := condition46
  have _h280 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic52 _ _ _ _ _ Shared03.fact344 («conditional_rule.product-well-filtered-transfers» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic93 _ _ _ fact130 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact132 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h285 : Nonempty (sp67) := condition46
  have _h286 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared03.fact348 («conditional_rule.product-sober» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic93 _ _ _ fact132 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact134 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h291 : Nonempty (sp67) := condition46
  have _h292 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared01.fact163 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic93 _ _ _ fact134 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h297 : Nonempty (sp67) := condition46
  have _h298 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic52 _ _ _ _ _ Shared01.fact188 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic93 _ _ _ fact136 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact138 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h303 : Nonempty (sp67) := condition46
  have _h304 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared01.fact166 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic93 _ _ _ fact138 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact140 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h309 : Nonempty (sp67) := condition46
  have _h310 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared01.fact165 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic93 _ _ _ fact140 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact142 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact170 Shared03.fact337 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic92 _ _ _ Shared01.fact593 fact142 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact144 : ¬(CompactSpace (sp43)) :=
  have _h319 : Nonempty (sp67) := condition46
  have _h320 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic50 _ _ _ Shared02.fact166 («conditional_rule.product-compact» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(CompactSpace (sp19)) :=
  propLogic93 _ _ _ fact144 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact146 : LocallyCompactSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact169 Shared03.fact336 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : LocallyCompactSpace (sp19) :=
  propLogic92 _ _ _ Shared02.fact831 fact146 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact148 : ¬(PrespectralSpace (sp43)) :=
  have _h329 : Nonempty (sp67) := condition46
  have _h330 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic50 _ _ _ Shared02.fact155 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(PrespectralSpace (sp19)) :=
  propLogic93 _ _ _ fact148 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact150 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h335 : Nonempty (sp67) := condition46
  have _h336 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic55 _ _ _ _ _ Shared02.fact163 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic93 _ _ _ fact150 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact152 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h341 : Nonempty (sp67) := condition46
  have _h342 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic50 _ _ _ Shared02.fact174 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic93 _ _ _ fact152 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact154 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h347 : Nonempty (sp67) := condition46
  have _h348 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared03.fact363 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic93 _ _ _ fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact156 : ¬(Finite (sp43)) :=
  have _h353 : Nonempty (sp67) := condition46
  have _h354 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic47 _ _ _ Shared01.fact182 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact157 : ¬(Finite (sp19)) :=
  propLogic93 _ _ _ fact156 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact158 : ¬(Countable (sp43)) :=
  have _h359 : Nonempty (sp67) := condition46
  have _h360 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic50 _ _ _ Shared02.fact172 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact159 : ¬(Countable (sp19)) :=
  propLogic93 _ _ _ fact158 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact160 : ¬(FirstCountableTopology (sp43)) :=
  have _h365 : Nonempty (sp67) := condition46
  propLogic39 _ _ Shared03.fact342 («conditional_rule.product-first-countable-second-factor» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact161 : ¬(FirstCountableTopology (sp19)) :=
  propLogic93 _ _ _ fact160 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact162 : ¬(SecondCountableTopology (sp43)) :=
  have _h370 : Nonempty (sp67) := condition46
  propLogic39 _ _ Shared02.fact748 («conditional_rule.product-second-countable-second-factor» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact163 : ¬(SecondCountableTopology (sp19)) :=
  propLogic93 _ _ _ fact162 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact164 : ¬(BaireSpace (sp43)) :=
  have _h375 : Nonempty (sp67) := condition46
  have _h376 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition123
  propLogic54 _ _ _ _ _ _ _ Shared03.fact329 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact165 : ¬(BaireSpace (sp19)) :=
  propLogic93 _ _ _ fact164 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact166 : T0Space (sp43) :=
  propLogic17 _ _ _ Shared02.fact179 Shared03.fact352 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact167 : T0Space (sp19) :=
  propLogic92 _ _ _ Shared02.fact843 fact166 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact168 : TopologyByExample.TDSpace (sp43) :=
  propLogic17 _ _ _ Shared02.fact161 Shared03.fact350 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact169 : T1Space (sp43) :=
  propLogic17 _ _ _ Shared02.fact160 Shared03.fact339 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp67)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact170 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact171 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact172 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact173 : TopologyByExample.TDSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact53 fact172 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : T1Space (sp62) :=
  propLogic62 _ _ _ Shared00.fact49 fact171 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact176 : TopologyByExample.KCSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact39 fact175 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : T2Space (sp62) :=
  propLogic62 _ _ _ Shared00.fact38 fact170 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.DSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact50 fact178 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact181 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact55 fact180 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact182 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : TopologyByExample.SoberSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact47 fact182 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic36 _ _ _ Shared00.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact54 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact188 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(CompactSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(PrespectralSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact192 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact193 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic62 _ _ _ Shared00.fact40 fact192 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact194 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic36 _ _ _ Shared00.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact196 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact198 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact197 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact199 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic33 _ _ _ fact198 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact200 : ¬(Finite (sp62)) :=
  propLogic36 _ _ _ Shared00.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact201 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact202 : Countable (sp62) :=
  propLogic62 _ _ _ Shared00.fact29 fact201 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact203 : ¬(FirstCountableTopology (sp62)) :=
  propLogic36 _ _ _ Shared00.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact204 : ¬(SecondCountableTopology (sp62)) :=
  propLogic36 _ _ _ Shared00.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact205 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact206 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic43 _ _ _ _ fact201 fact171 fact205 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition207 : Nonempty TopologyByExample.KirchSpace := by
  have h455 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h455
private theorem fact208 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h456 : Nonempty TopologyByExample.KirchSpace := condition207
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact209 : ¬(BaireSpace (sp62)) :=
  propLogic33 _ _ _ fact208 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact210 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact211 : T0Space (sp62) :=
  propLogic62 _ _ _ Shared00.fact36 fact210 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact212 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h464 : Nonempty (sp67) := condition46
  have _h465 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact157 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact213 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h468 : Nonempty (sp67) := condition46
  have _h469 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic40 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact214 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h472 : Nonempty (sp67) := condition46
  have _h473 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact156 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h476 : Nonempty (sp67) := condition46
  have _h477 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact162 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact216 : ¬(PrespectralSpace (sp51)) :=
  have _h480 : Nonempty (sp67) := condition46
  have _h481 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact155 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact217 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h484 : Nonempty (sp67) := condition46
  have _h485 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact174 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact218 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h488 : Nonempty (sp67) := condition46
  have _h489 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact181 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact219 : ¬(Finite (sp51)) :=
  have _h492 : Nonempty (sp67) := condition46
  have _h493 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact175 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact220 : ¬(Countable (sp51)) :=
  have _h496 : Nonempty (sp67) := condition46
  have _h497 : Nonempty TopologyByExample.NatUpperSpace := condition47
  propLogic36 _ _ _ Shared02.fact172 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact221 : FirstCountableTopology (sp67) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact222 : FirstCountableTopology (sp51) :=
  propLogic16 _ _ _ fact221 Shared03.fact388 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact223 : SecondCountableTopology (sp67) :=
  have h504 : Finite Bool := inferInstance
  let : Finite Bool := h504
  have h505 : Countable Bool := (by
    let I := Bool
    let h_finite := h504
    exact (inferInstance))
  let : Countable Bool := h505
  (by
    let I := Bool
    let h_finite := h504
    let h_countable := h505
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact224 : SecondCountableTopology (sp51) :=
  propLogic16 _ _ _ fact223 Shared03.fact544 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact225 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic93 _ _ _ Shared03.fact518 («conditional_rule.sum-t-d» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(T1Space (sp32)) :=
  propLogic93 _ _ _ Shared03.fact521 («conditional_rule.sum-t1» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact176 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(T2Space (sp32)) :=
  propLogic94 _ _ _ Shared02.fact180 («conditional_rule.sum-t2» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : TopologyByExample.DSpace (sp32) :=
  propLogic92 _ _ _ Shared02.fact173 Shared03.fact502 («conditional_rule.sum-d-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic93 _ _ _ Shared03.fact524 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic93 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic94 _ _ _ Shared02.fact157 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact177 («conditional_rule.sum-scott» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact156 («conditional_rule.sum-b-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact162 («conditional_rule.sum-c-space» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic92 _ _ _ Shared02.fact170 Shared03.fact500 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact237 : ¬(CompactSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact166 («conditional_rule.sum-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact238 : LocallyCompactSpace (sp32) :=
  propLogic92 _ _ _ Shared02.fact169 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact239 : ¬(PrespectralSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact155 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact240 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact163 («conditional_rule.sum-coherent» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact241 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact174 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact242 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic94 _ _ _ Shared02.fact181 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact243 : ¬(Finite (sp32)) :=
  propLogic94 _ _ _ Shared02.fact175 («conditional_rule.sum-finite» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact244 : ¬(Countable (sp32)) :=
  propLogic94 _ _ _ Shared02.fact172 («conditional_rule.sum-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact245 : FirstCountableTopology (sp32) :=
  propLogic92 _ _ _ fact221 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact246 : SecondCountableTopology (sp32) :=
  propLogic92 _ _ _ fact223 Shared03.fact516 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact247 : ¬(BaireSpace (sp32)) :=
  propLogic93 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact248 : T0Space (sp32) :=
  propLogic92 _ _ _ Shared02.fact179 Shared03.fact520 («conditional_rule.sum-t0» (X := (sp67)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact249 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact203 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact250 : ¬(T1Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact251 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact252 : ¬(T2Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact253 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact440 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact254 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic93 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact255 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic93 _ _ _ fact255 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact257 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact454 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact258 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic93 _ _ _ fact257 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact259 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact260 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact452 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic93 _ _ _ fact260 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact262 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact426 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact263 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic93 _ _ _ fact262 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact264 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact428 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic93 _ _ _ fact264 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact266 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic92 _ _ _ Shared03.fact110 Shared02.fact437 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact267 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic92 _ _ _ Shared03.fact216 fact266 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact268 : ¬(CompactSpace (sp26)) :=
  propLogic94 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact269 : ¬(CompactSpace (sp6)) :=
  propLogic93 _ _ _ fact268 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact270 : LocallyCompactSpace (sp26) :=
  propLogic92 _ _ _ Shared03.fact109 Shared02.fact448 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact271 : LocallyCompactSpace (sp6) :=
  propLogic92 _ _ _ Shared03.fact207 fact270 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact272 : PrespectralSpace (sp26) :=
  propLogic92 _ _ _ Shared03.fact107 Shared02.fact434 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact273 : PrespectralSpace (sp6) :=
  propLogic92 _ _ _ Shared03.fact215 fact272 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact274 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact430 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact275 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic93 _ _ _ fact274 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic94 _ _ _ Shared03.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact277 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic93 _ _ _ fact276 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact278 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact279 : ¬(Finite (sp6)) :=
  propLogic94 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact280 : ¬(Countable (sp26)) :=
  propLogic93 _ _ _ Shared02.fact439 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact281 : ¬(Countable (sp6)) :=
  propLogic93 _ _ _ fact280 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact282 : FirstCountableTopology (sp26) :=
  propLogic92 _ _ _ Shared03.fact114 Shared02.fact445 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact283 : FirstCountableTopology (sp6) :=
  propLogic92 _ _ _ Shared03.fact220 fact282 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact284 : SecondCountableTopology (sp26) :=
  propLogic92 _ _ _ Shared03.fact124 Shared02.fact453 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact285 : SecondCountableTopology (sp6) :=
  propLogic92 _ _ _ Shared03.fact219 fact284 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact286 : ¬(BaireSpace (sp26)) :=
  propLogic93 _ _ _ Shared02.fact427 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(BaireSpace (sp6)) :=
  propLogic93 _ _ _ fact286 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact288 : T0Space (sp26) :=
  propLogic92 _ _ _ Shared03.fact127 Shared02.fact458 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : T0Space (sp6) :=
  propLogic92 _ _ _ Shared03.fact202 fact288 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact290 : TopologyByExample.TDSpace (sp26) :=
  propLogic92 _ _ _ Shared03.fact128 Shared02.fact456 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(T1Space (sp26)) :=
  propLogic94 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact292 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic94 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : ¬(T2Space (sp26)) :=
  propLogic94 _ _ _ Shared03.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact294 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ _ Shared02.fact423 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic94 _ _ _ Shared03.fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact296 : ¬(Finite (sp26)) :=
  propLogic94 _ _ _ Shared03.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact518 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact298 : ¬(T1Space (sp9)) :=
  propLogic36 _ _ _ Shared03.fact521 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact299 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact300 : ¬(T2Space (sp9)) :=
  propLogic36 _ _ _ Shared03.fact523 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact301 : TopologyByExample.DSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact112 Shared03.fact15 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact302 : TopologyByExample.DSpace (sp9) :=
  propLogic62 _ _ _ Shared03.fact502 fact301 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact303 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact524 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact304 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact305 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic36 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact306 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact515 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact307 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact308 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact490 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact309 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact110 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact310 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic62 _ _ _ Shared03.fact500 fact309 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty TopologyByExample.KhalimskyLine := by
  have h681 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h681
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition312 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h683 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h683
private theorem fact313 : ¬(CompactSpace (sp50)) :=
  have _h682 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h684 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic50 _ _ _ Shared03.fact106 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact314 : ¬(CompactSpace (sp9)) :=
  propLogic33 _ _ _ fact313 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact315 : LocallyCompactSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact109 Shared03.fact7 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact316 : LocallyCompactSpace (sp9) :=
  propLogic62 _ _ _ Shared03.fact512 fact315 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact317 : PrespectralSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact107 Shared03.fact6 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact318 : PrespectralSpace (sp9) :=
  propLogic62 _ _ _ Shared03.fact497 fact317 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact319 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h697 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h698 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic49 _ _ _ _ _ Shared03.fact11 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact320 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic33 _ _ _ fact319 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact321 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h703 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h704 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact20 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact322 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic33 _ _ _ fact321 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact323 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact527 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact324 : ¬(Finite (sp9)) :=
  propLogic36 _ _ _ Shared03.fact506 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact325 : ¬(Countable (sp50)) :=
  have _h713 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h714 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact14 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact326 : ¬(Countable (sp9)) :=
  propLogic33 _ _ _ fact325 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact327 : FirstCountableTopology (sp50) :=
  propLogic17 _ _ _ Shared03.fact114 Shared03.fact18 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact328 : FirstCountableTopology (sp9) :=
  propLogic62 _ _ _ Shared03.fact509 fact327 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact329 : SecondCountableTopology (sp50) :=
  propLogic17 _ _ _ Shared03.fact124 Shared03.fact17 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact330 : SecondCountableTopology (sp9) :=
  propLogic62 _ _ _ Shared03.fact516 fact329 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact331 : ¬(BaireSpace (sp9)) :=
  propLogic36 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact332 : T0Space (sp50) :=
  propLogic17 _ _ _ Shared03.fact127 Shared03.fact23 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact333 : T0Space (sp9) :=
  propLogic62 _ _ _ Shared03.fact520 fact332 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact334 : TopologyByExample.TDSpace (sp36) :=
  propLogic92 _ _ _ Shared03.fact128 Shared02.fact599 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact335 : ¬(T1Space (sp36)) :=
  propLogic94 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact336 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact337 : ¬(T2Space (sp36)) :=
  propLogic94 _ _ _ Shared03.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact338 : TopologyByExample.DSpace (sp36) :=
  propLogic92 _ _ _ Shared03.fact112 Shared02.fact585 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact339 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact340 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact597 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact341 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic93 _ _ _ Shared02.fact564 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact342 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact343 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact565 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact344 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact572 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact345 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic92 _ _ _ Shared03.fact110 Shared02.fact581 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact346 : ¬(CompactSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact347 : LocallyCompactSpace (sp36) :=
  propLogic92 _ _ _ Shared03.fact109 Shared02.fact591 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact348 : PrespectralSpace (sp36) :=
  propLogic92 _ _ _ Shared03.fact107 Shared02.fact578 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact349 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact350 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact351 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic94 _ _ _ Shared03.fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact352 : ¬(Finite (sp36)) :=
  propLogic94 _ _ _ Shared03.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact353 : ¬(Countable (sp36)) :=
  propLogic93 _ _ _ Shared02.fact582 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact354 : FirstCountableTopology (sp36) :=
  propLogic92 _ _ _ Shared03.fact114 Shared02.fact589 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact355 : SecondCountableTopology (sp36) :=
  propLogic92 _ _ _ Shared03.fact124 Shared02.fact594 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact356 : ¬(BaireSpace (sp36)) :=
  propLogic93 _ _ _ Shared02.fact571 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact357 : T0Space (sp36) :=
  propLogic92 _ _ _ Shared03.fact127 Shared02.fact601 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact358 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact359 : T1Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact360 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact361 : TopologyByExample.TDSpace (sp60) :=
  propLogic62 _ _ _ fact360 Shared03.fact396 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact362 : ¬(T1Space (sp60)) :=
  propLogic33 _ _ _ Shared03.fact593 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact363 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact746 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact364 : ¬(T2Space (sp60)) :=
  propLogic33 _ _ _ Shared03.fact759 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact365 : ¬(TopologyByExample.DSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact539 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact752 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact753 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact368 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact369 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact370 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic36 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic11 _ _ _ fact360 fact370 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact373 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic36 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact374 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact375 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic15 _ _ _ fact358 fact374 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact376 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact375 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact377 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact378 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact377 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact379 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic36 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact380 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic36 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact381 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact382 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact381 fact376 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact383 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  propLogic36 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact384 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact385 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact386 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact387 : ¬(CompactSpace (sp60)) :=
  propLogic36 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(LocallyCompactSpace (sp60)) :=
  propLogic36 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact376 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact390 : ¬(PrespectralSpace (sp60)) :=
  propLogic36 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact358 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact392 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact391 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact393 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic62 _ _ _ fact392 Shared02.fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact394 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact386 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact395 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic36 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact397 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact396 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact398 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic36 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact400 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h856 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h855 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic63 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact399 fact368 h856
  exact h855
private theorem fact401 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic14 _ _ _ fact359 fact400 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact402 : ¬(Finite (sp60)) :=
  propLogic36 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact404 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic27 _ _ _ fact359 fact403 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact405 : ¬(Countable (sp60)) :=
  propLogic36 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact406 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact407 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact408 : FirstCountableTopology (sp60) :=
  propLogic62 _ _ _ fact407 Shared03.fact388 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact409 : SecondCountableTopology (sp60) :=
  propLogic62 _ _ _ fact406 Shared03.fact544 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact410 : ¬(BaireSpace (sp60)) :=
  propLogic33 _ _ _ Shared03.fact369 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : T0Space TopologyByExample.KTopology :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact412 : T0Space (sp60) :=
  propLogic62 _ _ _ fact411 Shared03.fact395 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic93 _ _ _ Shared03.fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : ¬(T1Space (sp41)) :=
  propLogic93 _ _ _ Shared03.fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic93 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(T2Space (sp41)) :=
  propLogic93 _ _ _ Shared03.fact523 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic1 _ _ fact359 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact418 : TopologyByExample.DSpace (sp41) :=
  propLogic92 _ _ _ fact417 Shared03.fact502 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic93 _ _ _ Shared03.fact524 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic93 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic94 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic94 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic94 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic94 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic94 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact426 : ¬(CompactSpace (sp41)) :=
  propLogic94 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact427 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic94 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact428 : ¬(PrespectralSpace (sp41)) :=
  propLogic94 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact429 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic92 _ _ _ fact392 Shared03.fact493 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact430 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic94 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact431 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic94 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(Finite (sp41)) :=
  propLogic94 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(Countable (sp41)) :=
  propLogic94 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : FirstCountableTopology (sp41) :=
  propLogic92 _ _ _ fact407 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : SecondCountableTopology (sp41) :=
  propLogic92 _ _ _ fact406 Shared03.fact516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(BaireSpace (sp41)) :=
  propLogic93 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : T0Space (sp41) :=
  propLogic92 _ _ _ fact411 Shared03.fact520 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : TopologyByExample.TDSpace (sp47) :=
  propLogic62 _ _ _ fact360 Shared01.fact219 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact439 : ¬(T1Space (sp47)) :=
  propLogic33 _ _ _ Shared01.fact221 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact440 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic33 _ _ _ Shared01.fact214 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact441 : ¬(T2Space (sp47)) :=
  propLogic33 _ _ _ Shared01.fact222 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact442 : TopologyByExample.DSpace (sp47) :=
  propLogic62 _ _ _ fact417 Shared01.fact211 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact443 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic33 _ _ _ Shared01.fact223 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact444 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic33 _ _ _ Shared01.fact218 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact445 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic36 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact446 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic36 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact447 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic36 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact448 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic36 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact449 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic36 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact450 : ¬(CompactSpace (sp47)) :=
  propLogic36 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact451 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic36 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact452 : ¬(PrespectralSpace (sp47)) :=
  propLogic36 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact453 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic62 _ _ _ fact392 Shared01.fact207 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact454 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic36 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact455 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic36 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact456 : ¬(Finite (sp47)) :=
  propLogic36 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact457 : ¬(Countable (sp47)) :=
  propLogic36 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact458 : FirstCountableTopology (sp47) :=
  propLogic62 _ _ _ fact407 Shared01.fact213 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact459 : SecondCountableTopology (sp47) :=
  propLogic62 _ _ _ fact406 Shared01.fact217 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact460 : ¬(BaireSpace (sp47)) :=
  propLogic33 _ _ _ Shared01.fact205 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact461 : T0Space (sp47) :=
  propLogic62 _ _ _ fact411 Shared01.fact220 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact462 : TopologyByExample.TDSpace (sp65) :=
  propLogic64 _ _ _ fact360 Shared03.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact463 : T1Space (sp65) :=
  propLogic64 _ _ _ fact359 Shared03.fact478 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact464 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact465 : ¬(T2Space (sp65)) :=
  propLogic47 _ _ _ Shared03.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact466 : TopologyByExample.DSpace (sp65) :=
  propLogic64 _ _ _ fact417 Shared03.fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact467 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact468 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact481 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact469 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic47 _ _ _ Shared03.fact474 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact470 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact471 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact483 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact472 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact482 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact473 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact474 : ¬(CompactSpace (sp65)) :=
  propLogic50 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact475 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic50 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact476 : ¬(PrespectralSpace (sp65)) :=
  propLogic50 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact477 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic64 _ _ _ fact392 Shared01.fact30 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact478 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic50 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact479 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact526 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact480 : ¬(Finite (sp65)) :=
  propLogic47 _ _ _ Shared03.fact505 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact481 : ¬(Countable (sp65)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact482 : FirstCountableTopology (sp65) :=
  propLogic64 _ _ _ fact407 Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact483 : SecondCountableTopology (sp65) :=
  propLogic64 _ _ _ fact406 Shared03.fact507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact484 : ¬(BaireSpace (sp65)) :=
  propLogic47 _ _ _ Shared03.fact488 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact485 : T0Space (sp65) :=
  propLogic64 _ _ _ fact411 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact486 : TopologyByExample.TDSpace (sp38) :=
  propLogic30 _ _ fact361 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty (sp60) := by
  have h1025 : Nonempty TopologyByExample.NatUpperSpace := condition47
  let : Nonempty TopologyByExample.NatUpperSpace := h1025
  have h1024 : Nonempty (sp60) := inferInstance
  exact h1024
private theorem fact488 : ¬(T1Space (sp38)) :=
  have _h1026 : Nonempty (sp60) := condition487
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact489 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1029 : Nonempty (sp60) := condition487
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact490 : ¬(T2Space (sp38)) :=
  have _h1032 : Nonempty (sp60) := condition487
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact491 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic29 _ _ fact365 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact492 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic29 _ _ fact366 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact493 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic29 _ _ fact367 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact494 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic29 _ _ fact371 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic29 _ _ fact373 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact496 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic29 _ _ fact379 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact497 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic29 _ _ fact380 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact498 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic29 _ _ fact383 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact499 : CompactSpace (sp38) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact500 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic29 _ _ fact388 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact501 : ¬(PrespectralSpace (sp38)) :=
  propLogic29 _ _ fact390 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact502 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic30 _ _ fact393 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact503 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic29 _ _ fact395 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact504 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1061 : Nonempty (sp60) := condition487
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact505 : ¬(Finite (sp38)) :=
  propLogic29 _ _ fact402 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact506 : ¬(Countable (sp38)) :=
  propLogic29 _ _ fact405 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact507 : FirstCountableTopology (sp38) :=
  propLogic30 _ _ fact408 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact508 : SecondCountableTopology (sp38) :=
  propLogic30 _ _ fact409 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact509 : ¬(BaireSpace (sp38)) :=
  propLogic29 _ _ fact410 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact510 : T0Space (sp38) :=
  propLogic30 _ _ fact412 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact511 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic29 _ _ fact413 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty (CofiniteTopology ℕ) := by
  have h1081 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1081
  have h1080 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1081
    exact (inferInstance))
  exact h1080
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition513 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1083 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1083
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition514 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1082 : Nonempty (CofiniteTopology ℕ) := condition512
  let : Nonempty (CofiniteTopology ℕ) := h1082
  have h1084 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h1084
  have h1079 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition515 : Nonempty (sp41) := by
  have h1085 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition514
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1085
  have h1078 : Nonempty (sp41) := inferInstance
  exact h1078
private theorem fact516 : ¬(T1Space (sp20)) :=
  have _h1086 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact517 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h1089 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact518 : ¬(T2Space (sp20)) :=
  have _h1092 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact519 : TopologyByExample.DSpace (sp20) :=
  propLogic30 _ _ fact418 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact520 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic29 _ _ fact419 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact521 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic29 _ _ fact420 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact522 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic29 _ _ fact421 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact523 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic29 _ _ fact422 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact524 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic29 _ _ fact423 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact525 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic29 _ _ fact424 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact526 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic29 _ _ fact425 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact527 : CompactSpace (sp20) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact528 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic29 _ _ fact427 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact529 : ¬(PrespectralSpace (sp20)) :=
  propLogic29 _ _ fact428 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact530 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic30 _ _ fact429 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact531 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic29 _ _ fact430 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact532 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h1121 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact533 : ¬(Finite (sp20)) :=
  propLogic29 _ _ fact432 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact534 : ¬(Countable (sp20)) :=
  propLogic29 _ _ fact433 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact535 : FirstCountableTopology (sp20) :=
  propLogic30 _ _ fact434 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact536 : SecondCountableTopology (sp20) :=
  propLogic30 _ _ fact435 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact537 : ¬(BaireSpace (sp20)) :=
  propLogic29 _ _ fact436 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact538 : T0Space (sp20) :=
  propLogic30 _ _ fact437 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact539 : TopologyByExample.TDSpace (sp48) :=
  propLogic30 _ _ fact462 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition540 : Nonempty (sp65) := by
  have h1139 : Nonempty (CofiniteTopology ℕ) := condition512
  let : Nonempty (CofiniteTopology ℕ) := h1139
  have h1138 : Nonempty (sp65) := inferInstance
  exact h1138
private theorem fact541 : ¬(T1Space (sp48)) :=
  have _h1140 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h1143 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact543 : ¬(T2Space (sp48)) :=
  have _h1146 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact544 : TopologyByExample.DSpace (sp48) :=
  propLogic30 _ _ fact466 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic29 _ _ fact467 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic29 _ _ fact468 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact547 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic29 _ _ fact469 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic29 _ _ fact470 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic29 _ _ fact471 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic29 _ _ fact472 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (sp48)) :=
  propLogic29 _ _ fact473 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact552 : CompactSpace (sp48) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact553 : ¬(LocallyCompactSpace (sp48)) :=
  propLogic29 _ _ fact475 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact554 : ¬(PrespectralSpace (sp48)) :=
  propLogic29 _ _ fact476 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact555 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic30 _ _ fact477 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic29 _ _ fact478 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1175 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact558 : ¬(Finite (sp48)) :=
  propLogic29 _ _ fact480 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact559 : ¬(Countable (sp48)) :=
  propLogic29 _ _ fact481 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact560 : FirstCountableTopology (sp48) :=
  propLogic30 _ _ fact482 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact561 : SecondCountableTopology (sp48) :=
  propLogic30 _ _ fact483 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact562 : ¬(BaireSpace (sp48)) :=
  propLogic29 _ _ fact484 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact563 : T0Space (sp48) :=
  propLogic30 _ _ fact485 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact564 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact565 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1192 : Nonempty TopologyByExample.KirchSpace := condition207
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact566 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic63 _ _ _ fact564 fact565 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact567 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact171 fact566 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact568 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact172 fact567 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact569 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact170 fact196 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact570 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact569 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact571 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact572 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact571 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact573 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact182 fact570 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact574 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact575 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ _ fact574 fact170 fact196 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact576 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact577 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact579 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic119 _ _ _ fact205 fact565 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact580 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact210 fact579 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact581 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic21 _ _ _ fact201 fact574 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact582 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact203 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact583 : ¬(T1Space (sp14)) :=
  propLogic94 _ _ _ Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact584 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact585 : ¬(T2Space (sp14)) :=
  propLogic94 _ _ _ Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact586 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact540 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic93 _ _ _ fact586 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact588 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact549 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic93 _ _ _ fact588 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact590 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact546 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic93 _ _ _ fact590 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact592 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact593 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact543 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic93 _ _ _ fact593 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact595 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic93 _ _ _ fact595 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact597 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact598 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic93 _ _ _ fact597 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact599 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic92 _ _ _ Shared03.fact110 Shared03.fact536 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact600 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic92 _ _ _ Shared03.fact216 fact599 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact601 : ¬(CompactSpace (sp40)) :=
  propLogic94 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact602 : ¬(CompactSpace (sp14)) :=
  propLogic93 _ _ _ fact601 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact603 : LocallyCompactSpace (sp40) :=
  propLogic92 _ _ _ Shared03.fact109 Shared03.fact542 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact604 : LocallyCompactSpace (sp14) :=
  propLogic92 _ _ _ Shared03.fact207 fact603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact605 : PrespectralSpace (sp40) :=
  propLogic92 _ _ _ Shared03.fact107 Shared03.fact535 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact606 : PrespectralSpace (sp14) :=
  propLogic92 _ _ _ Shared03.fact215 fact605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact607 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic92 _ _ _ Shared03.fact103 Shared03.fact533 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact608 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic92 _ _ _ Shared03.fact213 fact607 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic94 _ _ _ Shared03.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic93 _ _ _ fact609 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact611 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic94 _ _ _ Shared03.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact612 : ¬(Finite (sp14)) :=
  propLogic94 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact613 : Countable (sp40) :=
  propLogic92 _ _ _ Shared03.fact111 Shared03.fact538 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact614 : Countable (sp14) :=
  propLogic92 _ _ _ Shared03.fact217 fact613 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact615 : FirstCountableTopology (sp40) :=
  propLogic92 _ _ _ Shared03.fact114 Shared03.fact541 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact616 : FirstCountableTopology (sp14) :=
  propLogic92 _ _ _ Shared03.fact220 fact615 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact617 : SecondCountableTopology (sp40) :=
  propLogic92 _ _ _ Shared03.fact124 Shared03.fact545 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact618 : SecondCountableTopology (sp14) :=
  propLogic92 _ _ _ Shared03.fact219 fact617 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact619 : ¬(BaireSpace (sp40)) :=
  propLogic93 _ _ _ Shared03.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact620 : ¬(BaireSpace (sp14)) :=
  propLogic93 _ _ _ fact619 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact621 : T0Space (sp40) :=
  propLogic92 _ _ _ Shared03.fact127 Shared03.fact548 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact622 : T0Space (sp14) :=
  propLogic92 _ _ _ Shared03.fact202 fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact623 : TopologyByExample.TDSpace (sp40) :=
  propLogic92 _ _ _ Shared03.fact128 Shared03.fact547 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact624 : ¬(T1Space (sp40)) :=
  propLogic94 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic94 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact626 : ¬(T2Space (sp40)) :=
  propLogic94 _ _ _ Shared03.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic93 _ _ _ Shared03.fact528 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic94 _ _ _ Shared03.fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(Finite (sp40)) :=
  propLogic94 _ _ _ Shared03.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact518 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact631 : ¬(T1Space (sp39)) :=
  propLogic94 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact632 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic94 _ _ _ Shared03.fact118 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact633 : ¬(T2Space (sp39)) :=
  propLogic94 _ _ _ Shared03.fact131 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact634 : TopologyByExample.DSpace (sp39) :=
  propLogic92 _ _ _ Shared03.fact112 Shared03.fact502 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact635 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact524 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact636 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact517 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact637 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic93 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact638 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact515 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact639 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact640 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact490 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic92 _ _ _ Shared03.fact110 Shared03.fact500 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact642 : ¬(CompactSpace (sp39)) :=
  propLogic94 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact643 : LocallyCompactSpace (sp39) :=
  propLogic92 _ _ _ Shared03.fact109 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact644 : PrespectralSpace (sp39) :=
  propLogic92 _ _ _ Shared03.fact107 Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact645 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic92 _ _ _ Shared03.fact103 Shared03.fact493 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact646 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic94 _ _ _ Shared03.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic94 _ _ _ Shared03.fact117 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact648 : ¬(Finite (sp39)) :=
  propLogic94 _ _ _ Shared03.fact113 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact649 : Countable (sp39) :=
  propLogic92 _ _ _ Shared03.fact111 Shared03.fact501 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : FirstCountableTopology (sp39) :=
  propLogic92 _ _ _ Shared03.fact114 Shared03.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : SecondCountableTopology (sp39) :=
  propLogic92 _ _ _ Shared03.fact124 Shared03.fact516 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(BaireSpace (sp39)) :=
  propLogic93 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : T0Space (sp39) :=
  propLogic92 _ _ _ Shared03.fact127 Shared03.fact520 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : TopologyByExample.TDSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact128 Shared03.fact513 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact655 : ¬(T1Space (sp64)) :=
  propLogic50 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact656 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact657 : ¬(T2Space (sp64)) :=
  propLogic47 _ _ _ Shared03.fact522 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact658 : TopologyByExample.DSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact112 Shared03.fact479 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact659 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact660 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact481 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact661 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic47 _ _ _ Shared03.fact474 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact662 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact514 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact663 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact483 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact664 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact482 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact665 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact110 Shared03.fact499 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact666 : ¬(CompactSpace (sp64)) :=
  propLogic50 _ _ _ Shared03.fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact667 : LocallyCompactSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact109 Shared03.fact498 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact668 : PrespectralSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact107 Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact669 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic64 _ _ _ Shared03.fact103 Shared01.fact30 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic50 _ _ _ Shared03.fact119 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact526 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact672 : ¬(Finite (sp64)) :=
  propLogic47 _ _ _ Shared03.fact505 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact673 : Countable (sp64) :=
  propLogic64 _ _ _ Shared03.fact111 Shared03.fact485 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : FirstCountableTopology (sp64) :=
  propLogic64 _ _ _ Shared03.fact114 Shared03.fact508 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : SecondCountableTopology (sp64) :=
  propLogic64 _ _ _ Shared03.fact124 Shared03.fact507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(BaireSpace (sp64)) :=
  propLogic47 _ _ _ Shared03.fact488 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : T0Space (sp64) :=
  propLogic64 _ _ _ Shared03.fact127 Shared03.fact519 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact203 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact679 : ¬(T1Space (sp28)) :=
  propLogic94 _ _ _ Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact680 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact681 : ¬(T2Space (sp28)) :=
  propLogic94 _ _ _ Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact682 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact836 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact683 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact874 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact684 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact860 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact685 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact686 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact222 Shared00.fact854 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact687 : TopologyByExample.BSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact98 Shared03.fact367 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact688 : TopologyByExample.BSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact205 fact687 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact689 : TopologyByExample.CSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact102 Shared03.fact373 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact690 : TopologyByExample.CSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact206 fact689 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact691 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact216 Shared00.fact835 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact692 : ¬(CompactSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact828 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact693 : LocallyCompactSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact207 Shared00.fact847 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact694 : PrespectralSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact215 Shared00.fact832 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact695 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact103 Shared02.fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact696 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic92 _ _ _ Shared03.fact213 fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact697 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact849 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact698 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic94 _ _ _ Shared03.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact699 : ¬(Finite (sp28)) :=
  propLogic94 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact700 : Countable (sp58) :=
  propLogic62 _ _ _ Shared03.fact111 Shared03.fact537 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact701 : Countable (sp28) :=
  propLogic92 _ _ _ Shared03.fact217 fact700 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact702 : FirstCountableTopology (sp28) :=
  propLogic92 _ _ _ Shared03.fact220 Shared00.fact840 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact703 : SecondCountableTopology (sp28) :=
  propLogic92 _ _ _ Shared03.fact219 Shared00.fact859 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact704 : ¬(BaireSpace (sp28)) :=
  propLogic93 _ _ _ Shared00.fact824 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact705 : T0Space (sp28) :=
  propLogic92 _ _ _ Shared03.fact202 Shared00.fact863 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact706 : TopologyByExample.TDSpace (sp58) :=
  propLogic62 _ _ _ Shared03.fact128 Shared03.fact396 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : AlexandrovDiscrete (sp58) :=
  propLogic62 _ _ _ Shared03.fact97 Shared03.fact365 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact708 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic29 _ _ fact630 («conditional_rule.open-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition709 : Nonempty (sp39) := by
  have h1478 : Nonempty TopologyByExample.KhalimskyLine := condition311
  let : Nonempty TopologyByExample.KhalimskyLine := h1478
  have h1477 : Nonempty (sp39) := inferInstance
  exact h1477
private theorem fact710 : ¬(T1Space (sp16)) :=
  have _h1479 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact711 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1482 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact712 : ¬(T2Space (sp16)) :=
  have _h1485 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact713 : TopologyByExample.DSpace (sp16) :=
  propLogic30 _ _ fact634 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact714 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic29 _ _ fact635 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact715 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic29 _ _ fact636 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact716 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic29 _ _ fact637 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact717 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic29 _ _ fact638 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact718 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic29 _ _ fact639 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact719 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic29 _ _ fact640 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact720 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic30 _ _ fact641 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact721 : CompactSpace (sp16) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact722 : LocallyCompactSpace (sp16) :=
  propLogic30 _ _ fact643 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact723 : PrespectralSpace (sp16) :=
  propLogic30 _ _ fact644 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact724 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic30 _ _ fact645 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact725 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic29 _ _ fact646 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact726 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1514 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact727 : ¬(Finite (sp16)) :=
  propLogic29 _ _ fact648 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact728 : Countable (sp16) :=
  propLogic30 _ _ fact649 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact729 : FirstCountableTopology (sp16) :=
  propLogic30 _ _ fact650 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact730 : SecondCountableTopology (sp16) :=
  propLogic30 _ _ fact651 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact731 : ¬(BaireSpace (sp16)) :=
  propLogic29 _ _ fact652 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact732 : T0Space (sp16) :=
  propLogic30 _ _ fact653 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact733 : TopologyByExample.TDSpace (sp44) :=
  propLogic30 _ _ fact654 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition734 : Nonempty (sp64) := by
  have h1532 : Nonempty TopologyByExample.KhalimskyLine := condition311
  let : Nonempty TopologyByExample.KhalimskyLine := h1532
  have h1531 : Nonempty (sp64) := inferInstance
  exact h1531
private theorem fact735 : ¬(T1Space (sp44)) :=
  have _h1533 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact736 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1536 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact737 : ¬(T2Space (sp44)) :=
  have _h1539 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact738 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ fact658 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact739 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic29 _ _ fact659 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact740 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic29 _ _ fact660 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact741 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic29 _ _ fact661 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact742 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic29 _ _ fact662 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact743 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic29 _ _ fact663 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact744 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic29 _ _ fact664 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact745 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic30 _ _ fact665 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact746 : CompactSpace (sp44) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact747 : LocallyCompactSpace (sp44) :=
  propLogic30 _ _ fact667 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact748 : PrespectralSpace (sp44) :=
  propLogic30 _ _ fact668 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact749 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic30 _ _ fact669 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact750 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic29 _ _ fact670 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact751 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1568 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact752 : ¬(Finite (sp44)) :=
  propLogic29 _ _ fact672 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact753 : Countable (sp44) :=
  propLogic30 _ _ fact673 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact754 : FirstCountableTopology (sp44) :=
  propLogic30 _ _ fact674 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact755 : SecondCountableTopology (sp44) :=
  propLogic30 _ _ fact675 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact756 : ¬(BaireSpace (sp44)) :=
  propLogic29 _ _ fact676 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact757 : T0Space (sp44) :=
  propLogic30 _ _ fact677 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact758 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic29 _ _ fact678 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition759 : Nonempty (sp28) := by
  have h1586 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h1586
  have h1585 : Nonempty (sp28) := inferInstance
  exact h1585
private theorem fact760 : ¬(T1Space (sp8)) :=
  have _h1587 : Nonempty (sp28) := condition759
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact761 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1590 : Nonempty (sp28) := condition759
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact762 : ¬(T2Space (sp8)) :=
  have _h1593 : Nonempty (sp28) := condition759
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact763 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic29 _ _ fact682 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact764 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic29 _ _ fact683 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact765 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic29 _ _ fact684 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact766 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic29 _ _ fact685 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact767 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic30 _ _ fact686 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact768 : TopologyByExample.BSpace (sp8) :=
  propLogic30 _ _ fact688 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact769 : TopologyByExample.CSpace (sp8) :=
  propLogic30 _ _ fact690 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact770 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic30 _ _ fact691 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact771 : CompactSpace (sp8) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact772 : LocallyCompactSpace (sp8) :=
  propLogic30 _ _ fact693 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact773 : PrespectralSpace (sp8) :=
  propLogic30 _ _ fact694 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact774 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic30 _ _ fact696 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact775 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic29 _ _ fact697 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact776 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1622 : Nonempty (sp28) := condition759
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact777 : ¬(Finite (sp8)) :=
  propLogic29 _ _ fact699 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact778 : Countable (sp8) :=
  propLogic30 _ _ fact701 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact779 : FirstCountableTopology (sp8) :=
  propLogic30 _ _ fact702 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact780 : SecondCountableTopology (sp8) :=
  propLogic30 _ _ fact703 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact781 : ¬(BaireSpace (sp8)) :=
  propLogic29 _ _ fact704 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact782 : T0Space (sp8) :=
  propLogic30 _ _ fact705 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact783 : TopologyByExample.TDSpace (sp34) :=
  propLogic30 _ _ fact706 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition784 : Nonempty (sp58) := by
  have h1640 : Nonempty TopologyByExample.KhalimskyLine := condition311
  let : Nonempty TopologyByExample.KhalimskyLine := h1640
  have h1639 : Nonempty (sp58) := inferInstance
  exact h1639
private theorem fact785 : ¬(T1Space (sp34)) :=
  have _h1641 : Nonempty (sp58) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact786 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have _h1644 : Nonempty (sp58) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact787 : ¬(T2Space (sp34)) :=
  have _h1647 : Nonempty (sp58) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact788 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic29 _ _ Shared00.fact836 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact789 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic29 _ _ Shared00.fact874 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact790 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic29 _ _ Shared00.fact860 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact791 : AlexandrovDiscrete (sp34) :=
  propLogic30 _ _ fact707 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact792 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic30 _ _ Shared00.fact854 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact793 : TopologyByExample.BSpace (sp34) :=
  propLogic30 _ _ fact687 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact794 : TopologyByExample.CSpace (sp34) :=
  propLogic30 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact795 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic30 _ _ Shared00.fact835 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact796 : CompactSpace (sp34) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact797 : LocallyCompactSpace (sp34) :=
  propLogic30 _ _ Shared00.fact847 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact798 : PrespectralSpace (sp34) :=
  propLogic30 _ _ Shared00.fact832 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact799 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic30 _ _ fact695 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact800 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic29 _ _ Shared00.fact849 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact801 : ¬(ZeroDimensionalSpace (sp34)) :=
  have _h1676 : Nonempty (sp58) := condition784
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact802 : ¬(Finite (sp34)) :=
  propLogic29 _ _ Shared00.fact838 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact803 : Countable (sp34) :=
  propLogic30 _ _ fact700 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact804 : FirstCountableTopology (sp34) :=
  propLogic30 _ _ Shared00.fact840 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact805 : SecondCountableTopology (sp34) :=
  propLogic30 _ _ Shared00.fact859 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact806 : ¬(BaireSpace (sp34)) :=
  propLogic29 _ _ Shared00.fact824 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact807 : T0Space (sp34) :=
  propLogic30 _ _ Shared00.fact863 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact808 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact685 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact809 : ¬(T1Space (sp29)) :=
  have _h1693 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact810 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h1696 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact811 : ¬(T2Space (sp29)) :=
  have _h1699 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact812 : TopologyByExample.DSpace (sp29) :=
  propLogic30 _ _ Shared03.fact672 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact813 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact688 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact814 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact684 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact815 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic95 _ _ Shared03.fact658 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact816 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic96 _ _ _ Shared03.fact682 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact817 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact659 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact818 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact660 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact819 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact664 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact820 : ¬(CompactSpace (sp29)) :=
  propLogic29 _ _ fact5 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact821 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact675 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact822 : ¬(PrespectralSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact823 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact662 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact824 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic29 _ _ Shared03.fact676 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact825 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h1728 : Nonempty (sp57) := condition33
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact826 : ¬(Finite (sp29)) :=
  propLogic29 _ _ Shared03.fact673 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact827 : ¬(Countable (sp29)) :=
  propLogic29 _ _ Shared03.fact669 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact828 : ¬(FirstCountableTopology (sp29)) :=
  propLogic29 _ _ Shared03.fact674 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact829 : ¬(SecondCountableTopology (sp29)) :=
  propLogic29 _ _ Shared03.fact683 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact830 : BaireSpace (sp29) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact831 : T0Space (sp29) :=
  propLogic30 _ _ Shared03.fact687 («conditional_rule.closed-extension-t0» (X := (sp57)))
private theorem fact832 : TopologyByExample.TDSpace (sp5) :=
  propLogic30 _ _ fact45 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition833 : Nonempty (sp66) := by
  have h1746 : Nonempty (sp66) := inferInstance
  exact h1746
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty (sp23) := by
  have h1747 : Nonempty (sp66) := condition833
  let : Nonempty (sp66) := h1747
  have h1745 : Nonempty (sp23) := inferInstance
  exact h1745
private theorem fact835 : ¬(T1Space (sp5)) :=
  have _h1748 : Nonempty (sp23) := condition834
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1751 : Nonempty (sp23) := condition834
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact837 : ¬(T2Space (sp5)) :=
  have _h1754 : Nonempty (sp23) := condition834
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact838 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic29 _ _ fact55 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic29 _ _ fact57 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact840 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic29 _ _ fact59 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact841 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic95 _ _ fact62 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact842 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic96 _ _ _ fact64 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact843 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic29 _ _ fact75 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact844 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic29 _ _ fact77 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact845 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic30 _ _ fact85 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact846 : ¬(CompactSpace (sp5)) :=
  propLogic29 _ _ fact87 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact847 : LocallyCompactSpace (sp5) :=
  propLogic30 _ _ fact89 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact848 : ¬(PrespectralSpace (sp5)) :=
  propLogic29 _ _ fact90 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact849 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic29 _ _ fact92 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic29 _ _ fact97 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1783 : Nonempty (sp23) := condition834
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact852 : ¬(Finite (sp5)) :=
  propLogic29 _ _ fact101 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact853 : ¬(Countable (sp5)) :=
  propLogic29 _ _ fact106 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact854 : ¬(FirstCountableTopology (sp5)) :=
  propLogic29 _ _ fact111 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact855 : ¬(SecondCountableTopology (sp5)) :=
  propLogic29 _ _ fact114 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact856 : BaireSpace (sp5) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact857 : T0Space (sp5) :=
  propLogic30 _ _ fact120 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact858 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic29 _ _ fact121 («conditional_rule.closed-extension-t-d» (X := (sp19)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition859 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1801 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1801
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition860 : Nonempty (sp19) := by
  have h1802 : Nonempty TopologyByExample.SpecRealSpace := condition859
  let : Nonempty TopologyByExample.SpecRealSpace := h1802
  have h1800 : Nonempty (sp19) := inferInstance
  exact h1800
private theorem fact861 : ¬(T1Space (sp3)) :=
  have _h1803 : Nonempty (sp19) := condition860
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have _h1806 : Nonempty (sp19) := condition860
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact863 : ¬(T2Space (sp3)) :=
  have _h1809 : Nonempty (sp19) := condition860
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact864 : TopologyByExample.DSpace (sp3) :=
  propLogic30 _ _ fact129 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic29 _ _ fact131 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic29 _ _ fact133 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic95 _ _ fact135 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic96 _ _ _ fact137 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic29 _ _ fact139 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic29 _ _ fact141 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic30 _ _ fact143 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact872 : ¬(CompactSpace (sp3)) :=
  propLogic29 _ _ fact145 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact873 : LocallyCompactSpace (sp3) :=
  propLogic30 _ _ fact147 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact874 : ¬(PrespectralSpace (sp3)) :=
  propLogic29 _ _ fact149 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact875 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic29 _ _ fact151 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic29 _ _ fact153 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp3)) :=
  have _h1838 : Nonempty (sp19) := condition860
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact878 : ¬(Finite (sp3)) :=
  propLogic29 _ _ fact157 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact879 : ¬(Countable (sp3)) :=
  propLogic29 _ _ fact159 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact880 : ¬(FirstCountableTopology (sp3)) :=
  propLogic29 _ _ fact161 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact881 : ¬(SecondCountableTopology (sp3)) :=
  propLogic29 _ _ fact163 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact882 : BaireSpace (sp3) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact883 : T0Space (sp3) :=
  propLogic30 _ _ fact167 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1853 : Nonempty (sp67) := condition46
  have _h1854 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic33 _ _ _ Shared02.fact851 («conditional_rule.product-t-d» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : ¬(T1Space (sp52)) :=
  have _h1857 : Nonempty (sp67) := condition46
  have _h1858 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic33 _ _ _ Shared02.fact855 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1861 : Nonempty (sp67) := condition46
  have _h1862 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic41 _ _ _ Shared02.fact176 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(T2Space (sp52)) :=
  have _h1865 : Nonempty (sp67) := condition46
  have _h1866 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact180 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : TopologyByExample.DSpace (sp52) :=
  propLogic16 _ _ _ Shared02.fact173 Shared02.fact844 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : TopologyByExample.SoberSpace (sp52) :=
  propLogic16 _ _ _ Shared02.fact178 Shared02.fact832 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic2 _ _ fact889 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1875 : Nonempty (sp67) := condition46
  have _h1876 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact157 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1879 : Nonempty (sp67) := condition46
  have _h1880 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic40 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1883 : Nonempty (sp67) := condition46
  have _h1884 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact156 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1887 : Nonempty (sp67) := condition46
  have _h1888 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact162 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic16 _ _ _ Shared02.fact170 Shared01.fact593 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(CompactSpace (sp52)) :=
  have _h1893 : Nonempty (sp67) := condition46
  have _h1894 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact166 («conditional_rule.product-compact» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : LocallyCompactSpace (sp52) :=
  propLogic16 _ _ _ Shared02.fact169 Shared02.fact831 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(PrespectralSpace (sp52)) :=
  have _h1899 : Nonempty (sp67) := condition46
  have _h1900 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact155 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1903 : Nonempty (sp67) := condition46
  have _h1904 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic46 _ _ _ _ _ Shared02.fact163 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1907 : Nonempty (sp67) := condition46
  have _h1908 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact174 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1911 : Nonempty (sp67) := condition46
  have _h1912 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact181 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact902 : ¬(Finite (sp52)) :=
  have _h1915 : Nonempty (sp67) := condition46
  have _h1916 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact175 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : ¬(Countable (sp52)) :=
  have _h1919 : Nonempty (sp67) := condition46
  have _h1920 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic36 _ _ _ Shared02.fact172 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : ¬(FirstCountableTopology (sp52)) :=
  have _h1923 : Nonempty (sp67) := condition46
  propLogic39 _ _ Shared01.fact846 («conditional_rule.product-first-countable-second-factor» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact905 : ¬(SecondCountableTopology (sp52)) :=
  have _h1926 : Nonempty (sp67) := condition46
  propLogic39 _ _ Shared01.fact856 («conditional_rule.product-second-countable-second-factor» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact906 : BaireSpace (sp52) :=
  have _h1929 : Nonempty (sp67) := condition46
  have _h1930 : Nonempty TopologyByExample.SpecRealSpace := condition859
  propLogic34 _ _ _ _ _ _ _ Shared02.fact159 Shared02.fact831 Shared02.fact833 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact907 : T0Space (sp52) :=
  propLogic16 _ _ _ Shared02.fact179 Shared02.fact843 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact908 : TopologyByExample.TDSpace (sp45) :=
  propLogic16 _ _ _ fact43 Shared02.fact261 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition909 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1938
private theorem fact910 : ¬(T1Space (sp45)) :=
  have _h1937 : Nonempty (sp66) := condition833
  have _h1939 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic33 _ _ _ Shared02.fact262 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1942 : Nonempty (sp66) := condition833
  have _h1943 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic37 _ _ _ Shared02.fact256 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : ¬(T2Space (sp45)) :=
  have _h1946 : Nonempty (sp66) := condition833
  have _h1947 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic33 _ _ _ Shared02.fact263 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : TopologyByExample.DSpace (sp66) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp66)))
private theorem fact914 : TopologyByExample.DSpace (sp45) :=
  propLogic16 _ _ _ fact913 Shared03.fact879 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : TopologyByExample.SoberSpace (sp66) :=
  propLogic82 _ _ _ _ _ _ _ _ _ _ fact40 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact916 : TopologyByExample.SoberSpace (sp45) :=
  propLogic16 _ _ _ fact915 Shared03.fact880 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic2 _ _ fact916 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact918 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1960 : Nonempty (sp66) := condition833
  have _h1961 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact61 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1964 : Nonempty (sp66) := condition833
  have _h1965 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic40 _ _ _ _ _ fact63 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1968 : Nonempty (sp66) := condition833
  have _h1969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact74 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1972 : Nonempty (sp66) := condition833
  have _h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact76 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic16 _ _ _ fact83 Shared03.fact895 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : CompactSpace (sp45) :=
  propLogic16 _ _ _ fact80 Shared02.fact248 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : LocallyCompactSpace (sp45) :=
  propLogic16 _ _ _ fact82 Shared03.fact876 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(PrespectralSpace (sp45)) :=
  have _h1982 : Nonempty (sp66) := condition833
  have _h1983 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact73 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1986 : Nonempty (sp66) := condition833
  have _h1987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic35 _ _ _ _ _ Shared03.fact886 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1990 : Nonempty (sp66) := condition833
  have _h1991 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact96 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1994 : Nonempty (sp66) := condition833
  have _h1995 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact72 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(Finite (sp45)) :=
  have _h1998 : Nonempty (sp66) := condition833
  have _h1999 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact100 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(Countable (sp45)) :=
  have _h2002 : Nonempty (sp66) := condition833
  have _h2003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic36 _ _ _ fact105 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(FirstCountableTopology (sp45)) :=
  have _h2006 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic39 _ _ fact110 («conditional_rule.product-first-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(SecondCountableTopology (sp45)) :=
  have _h2009 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic39 _ _ fact113 («conditional_rule.product-second-countable-first-factor» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic16 _ _ _ fact40 fact78 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact934 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic16 _ _ _ fact933 fact78 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact935 : BaireSpace (sp66) :=
  propLogic85 _ _ fact934 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact936 : BaireSpace (sp45) :=
  have _h2018 : Nonempty (sp66) := condition833
  have _h2019 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition909
  propLogic34 _ _ _ _ _ _ _ fact935 Shared03.fact876 Shared03.fact881 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : T0Space (sp45) :=
  propLogic16 _ _ _ fact118 Shared03.fact922 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : TopologyByExample.TDSpace (sp55) :=
  propLogic30 _ _ fact43 («conditional_rule.open-extension-t-d» (X := (sp66)))
private theorem fact939 : ¬(T1Space (sp55)) :=
  have _h2026 : Nonempty (sp66) := condition833
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact940 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2029 : Nonempty (sp66) := condition833
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact941 : ¬(T2Space (sp55)) :=
  have _h2032 : Nonempty (sp66) := condition833
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact942 : TopologyByExample.DSpace (sp55) :=
  propLogic30 _ _ fact913 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact943 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic89 _ _ _ _ _ _ _ _ _ _ fact40 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact944 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic30 _ _ fact943 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact945 : TopologyByExample.SoberSpace (sp55) :=
  propLogic30 _ _ fact915 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact946 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic29 _ _ fact61 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic29 _ _ fact63 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic29 _ _ fact74 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic29 _ _ fact76 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact950 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic30 _ _ fact83 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact951 : CompactSpace (sp55) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact952 : LocallyCompactSpace (sp55) :=
  propLogic30 _ _ fact82 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact953 : ¬(PrespectralSpace (sp55)) :=
  propLogic29 _ _ fact73 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact954 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic86 _ _ _ _ _ _ _ _ _ _ fact40 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact955 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic30 _ _ fact954 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic29 _ _ fact96 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2065 : Nonempty (sp66) := condition833
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact958 : ¬(Finite (sp55)) :=
  propLogic29 _ _ fact100 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact959 : ¬(Countable (sp55)) :=
  propLogic29 _ _ fact105 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact960 : ¬(FirstCountableTopology (sp55)) :=
  propLogic29 _ _ fact110 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact961 : ¬(SecondCountableTopology (sp55)) :=
  propLogic29 _ _ fact113 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact962 : BaireSpace (sp55) :=
  propLogic30 _ _ fact935 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact963 : T0Space (sp55) :=
  propLogic30 _ _ fact118 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact964 : T2Space (sp66) :=
  propLogic107 _ _ _ fact40 fact78 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact965 : TopologyByExample.TDSpace (sp25) :=
  propLogic64 _ _ _ fact360 Shared01.fact711 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact966 : ¬(T1Space (sp25)) :=
  propLogic47 _ _ _ Shared01.fact713 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact967 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic47 _ _ _ Shared01.fact708 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact968 : ¬(T2Space (sp25)) :=
  propLogic47 _ _ _ Shared01.fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact969 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic47 _ _ _ Shared01.fact705 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact970 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic47 _ _ _ Shared01.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact971 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic47 _ _ _ Shared01.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic50 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic50 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic50 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic50 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(CompactSpace (sp25)) :=
  propLogic50 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic50 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(PrespectralSpace (sp25)) :=
  propLogic50 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic47 _ _ _ Shared01.fact704 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic50 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic50 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(Finite (sp25)) :=
  propLogic50 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(Countable (sp25)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : FirstCountableTopology (sp25) :=
  propLogic64 _ _ _ fact407 Shared01.fact706 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : SecondCountableTopology (sp25) :=
  propLogic64 _ _ _ fact406 Shared01.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact988 : BaireSpace (sp25) :=
  propLogic64 _ _ _ fact987 Shared01.fact703 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : T0Space (sp25) :=
  propLogic64 _ _ _ fact411 Shared01.fact712 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic47 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : ¬(T1Space (sp35)) :=
  propLogic47 _ _ _ Shared03.fact714 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic47 _ _ _ Shared03.fact706 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(T2Space (sp35)) :=
  propLogic47 _ _ _ Shared03.fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : TopologyByExample.DSpace (sp35) :=
  propLogic64 _ _ _ fact417 Shared03.fact702 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic2 _ _ fact391 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact996 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic64 _ _ _ fact995 Shared03.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : TopologyByExample.SoberSpace (sp35) :=
  propLogic64 _ _ _ fact381 Shared03.fact711 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic50 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic50 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic50 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic50 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic50 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(CompactSpace (sp35)) :=
  propLogic50 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic50 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(PrespectralSpace (sp35)) :=
  propLogic50 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic47 _ _ _ Shared03.fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic50 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic50 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(Finite (sp35)) :=
  propLogic50 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(Countable (sp35)) :=
  propLogic50 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : FirstCountableTopology (sp35) :=
  propLogic64 _ _ _ fact407 Shared03.fact705 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : SecondCountableTopology (sp35) :=
  propLogic64 _ _ _ fact406 Shared03.fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : BaireSpace (sp35) :=
  propLogic64 _ _ _ fact987 Shared03.fact692 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : T0Space (sp35) :=
  propLogic64 _ _ _ fact411 Shared03.fact713 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : TopologyByExample.TDSpace (sp7) :=
  propLogic30 _ _ fact965 («conditional_rule.open-extension-t-d» (X := (sp25)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1016 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2184 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1017 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2185 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1016
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2185
  have h2186 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2186
  have h2183 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1018 : Nonempty (sp25) := by
  have h2187 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1017
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2187
  have h2182 : Nonempty (sp25) := inferInstance
  exact h2182
private theorem fact1019 : ¬(T1Space (sp7)) :=
  have _h2188 : Nonempty (sp25) := condition1018
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact1020 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2191 : Nonempty (sp25) := condition1018
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact1021 : ¬(T2Space (sp7)) :=
  have _h2194 : Nonempty (sp25) := condition1018
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact1022 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic29 _ _ fact969 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact1023 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic29 _ _ fact970 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact1024 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic29 _ _ fact971 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact1025 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic29 _ _ fact972 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact1026 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic29 _ _ fact973 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact1027 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic29 _ _ fact974 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact1028 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic29 _ _ fact975 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact1029 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic29 _ _ fact976 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact1030 : CompactSpace (sp7) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact1031 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic29 _ _ fact978 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact1032 : ¬(PrespectralSpace (sp7)) :=
  propLogic29 _ _ fact979 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact1033 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic29 _ _ fact980 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact1034 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic29 _ _ fact981 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact1035 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2223 : Nonempty (sp25) := condition1018
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1036 : ¬(Finite (sp7)) :=
  propLogic29 _ _ fact983 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact1037 : ¬(Countable (sp7)) :=
  propLogic29 _ _ fact984 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact1038 : FirstCountableTopology (sp7) :=
  propLogic30 _ _ fact985 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact1039 : SecondCountableTopology (sp7) :=
  propLogic30 _ _ fact986 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact1040 : BaireSpace (sp7) :=
  propLogic30 _ _ fact988 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact1041 : T0Space (sp7) :=
  propLogic30 _ _ fact989 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact1042 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic29 _ _ fact990 («conditional_rule.open-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1043 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2242 : Nonempty TopologyByExample.Telophase := condition0
  let : Nonempty TopologyByExample.Telophase := h2242
  have h2243 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h2243
  have h2241 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1044 : Nonempty (sp35) := by
  have h2244 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1043
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2244
  have h2240 : Nonempty (sp35) := inferInstance
  exact h2240
private theorem fact1045 : ¬(T1Space (sp13)) :=
  have _h2245 : Nonempty (sp35) := condition1044
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact1046 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2248 : Nonempty (sp35) := condition1044
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact1047 : ¬(T2Space (sp13)) :=
  have _h2251 : Nonempty (sp35) := condition1044
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact1048 : TopologyByExample.DSpace (sp13) :=
  propLogic30 _ _ fact994 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact1049 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic30 _ _ fact996 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact1050 : TopologyByExample.SoberSpace (sp13) :=
  propLogic30 _ _ fact997 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact1051 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic29 _ _ fact998 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact1052 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic29 _ _ fact999 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact1053 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic29 _ _ fact1000 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact1054 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic29 _ _ fact1001 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact1055 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic29 _ _ fact1002 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact1056 : CompactSpace (sp13) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact1057 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic29 _ _ fact1004 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact1058 : ¬(PrespectralSpace (sp13)) :=
  propLogic29 _ _ fact1005 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact1059 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic29 _ _ fact1006 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact1060 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic29 _ _ fact1007 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact1061 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2280 : Nonempty (sp35) := condition1044
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1062 : ¬(Finite (sp13)) :=
  propLogic29 _ _ fact1009 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact1063 : ¬(Countable (sp13)) :=
  propLogic29 _ _ fact1010 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact1064 : FirstCountableTopology (sp13) :=
  propLogic30 _ _ fact1011 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact1065 : SecondCountableTopology (sp13) :=
  propLogic30 _ _ fact1012 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact1066 : BaireSpace (sp13) :=
  propLogic30 _ _ fact1013 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact1067 : T0Space (sp13) :=
  propLogic30 _ _ fact1014 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact1068 : TopologyByExample.TDSpace (sp27) :=
  propLogic30 _ _ fact44 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1069 : Nonempty (sp51) := by
  have h2298 : Nonempty (sp67) := condition46
  let : Nonempty (sp67) := h2298
  have h2299 : Nonempty TopologyByExample.NatUpperSpace := condition47
  let : Nonempty TopologyByExample.NatUpperSpace := h2299
  have h2297 : Nonempty (sp51) := inferInstance
  exact h2297
private theorem fact1070 : ¬(T1Space (sp27)) :=
  have _h2300 : Nonempty (sp51) := condition1069
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1071 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2303 : Nonempty (sp51) := condition1069
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1072 : ¬(T2Space (sp27)) :=
  have _h2306 : Nonempty (sp51) := condition1069
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1073 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic29 _ _ fact54 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1074 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic29 _ _ fact56 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1075 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic29 _ _ fact58 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1076 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic95 _ _ fact212 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1077 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic96 _ _ _ fact213 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1078 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic29 _ _ fact214 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1079 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic29 _ _ fact215 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1080 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic30 _ _ fact84 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1081 : ¬(CompactSpace (sp27)) :=
  propLogic29 _ _ fact86 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1082 : LocallyCompactSpace (sp27) :=
  propLogic30 _ _ fact88 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1083 : ¬(PrespectralSpace (sp27)) :=
  propLogic29 _ _ fact216 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1084 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic29 _ _ fact91 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1085 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic29 _ _ fact217 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1086 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2335 : Nonempty (sp51) := condition1069
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1087 : ¬(Finite (sp27)) :=
  propLogic29 _ _ fact219 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1088 : ¬(Countable (sp27)) :=
  propLogic29 _ _ fact220 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1089 : FirstCountableTopology (sp27) :=
  propLogic30 _ _ fact222 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1090 : SecondCountableTopology (sp27) :=
  propLogic30 _ _ fact224 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1091 : BaireSpace (sp27) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1092 : T0Space (sp27) :=
  propLogic30 _ _ fact119 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1093 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic29 _ _ fact225 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1094 : Nonempty (sp32) := by
  have h2353 : Nonempty (sp67) := condition46
  let : Nonempty (sp67) := h2353
  have h2352 : Nonempty (sp32) := inferInstance
  exact h2352
private theorem fact1095 : ¬(T1Space (sp10)) :=
  have _h2354 : Nonempty (sp32) := condition1094
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1096 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2357 : Nonempty (sp32) := condition1094
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1097 : ¬(T2Space (sp10)) :=
  have _h2360 : Nonempty (sp32) := condition1094
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1098 : TopologyByExample.DSpace (sp10) :=
  propLogic30 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1099 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic29 _ _ fact230 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1100 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic29 _ _ fact231 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1101 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic95 _ _ fact232 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1102 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic96 _ _ _ fact233 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1103 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic29 _ _ fact234 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1104 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic29 _ _ fact235 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1105 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic30 _ _ fact236 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1106 : ¬(CompactSpace (sp10)) :=
  propLogic29 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1107 : LocallyCompactSpace (sp10) :=
  propLogic30 _ _ fact238 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1108 : ¬(PrespectralSpace (sp10)) :=
  propLogic29 _ _ fact239 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1109 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic29 _ _ fact240 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1110 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic29 _ _ fact241 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1111 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2389 : Nonempty (sp32) := condition1094
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1112 : ¬(Finite (sp10)) :=
  propLogic29 _ _ fact243 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1113 : ¬(Countable (sp10)) :=
  propLogic29 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1114 : FirstCountableTopology (sp10) :=
  propLogic30 _ _ fact245 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1115 : SecondCountableTopology (sp10) :=
  propLogic30 _ _ fact246 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1116 : BaireSpace (sp10) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1117 : T0Space (sp10) :=
  propLogic30 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1118 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2404 : Nonempty (sp67) := condition46
  have _h2405 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic33 _ _ _ Shared03.fact203 («conditional_rule.product-t-d» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1119 : ¬(T1Space (sp49)) :=
  have _h2408 : Nonempty (sp67) := condition46
  have _h2409 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic33 _ _ _ Shared03.fact223 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1120 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2412 : Nonempty (sp67) := condition46
  have _h2413 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic41 _ _ _ Shared02.fact176 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1121 : ¬(T2Space (sp49)) :=
  have _h2416 : Nonempty (sp67) := condition46
  have _h2417 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact180 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1122 : TopologyByExample.DSpace (sp49) :=
  propLogic16 _ _ _ Shared02.fact173 Shared03.fact208 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1123 : TopologyByExample.SoberSpace (sp49) :=
  propLogic16 _ _ _ Shared02.fact178 Shared03.fact209 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic2 _ _ fact1123 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1125 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2426 : Nonempty (sp67) := condition46
  have _h2427 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact157 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2430 : Nonempty (sp67) := condition46
  have _h2431 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic40 _ _ _ _ _ Shared02.fact177 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2434 : Nonempty (sp67) := condition46
  have _h2435 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact156 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2438 : Nonempty (sp67) := condition46
  have _h2439 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact162 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic16 _ _ _ Shared02.fact170 Shared03.fact216 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : ¬(CompactSpace (sp49)) :=
  have _h2444 : Nonempty (sp67) := condition46
  have _h2445 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact166 («conditional_rule.product-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : LocallyCompactSpace (sp49) :=
  propLogic16 _ _ _ Shared02.fact169 Shared03.fact207 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : ¬(PrespectralSpace (sp49)) :=
  have _h2450 : Nonempty (sp67) := condition46
  have _h2451 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact155 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2454 : Nonempty (sp67) := condition46
  have _h2455 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic46 _ _ _ _ _ Shared02.fact163 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2458 : Nonempty (sp67) := condition46
  have _h2459 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact174 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2462 : Nonempty (sp67) := condition46
  have _h2463 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact181 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : ¬(Finite (sp49)) :=
  have _h2466 : Nonempty (sp67) := condition46
  have _h2467 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact175 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : ¬(Countable (sp49)) :=
  have _h2470 : Nonempty (sp67) := condition46
  have _h2471 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic36 _ _ _ Shared02.fact172 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : FirstCountableTopology (sp49) :=
  propLogic16 _ _ _ fact221 Shared03.fact220 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : SecondCountableTopology (sp49) :=
  propLogic16 _ _ _ fact223 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : BaireSpace (sp49) :=
  have _h2478 : Nonempty (sp67) := condition46
  have _h2479 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  propLogic34 _ _ _ _ _ _ _ Shared02.fact159 Shared03.fact207 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : T0Space (sp49) :=
  propLogic16 _ _ _ Shared02.fact179 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : TopologyByExample.TDSpace (sp53) :=
  propLogic60 _ _ Shared02.fact161 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1143 : ¬(T1Space (sp53)) :=
  have _h2486 : Nonempty (sp67) := condition46
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1144 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2489 : Nonempty (sp67) := condition46
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1145 : ¬(T2Space (sp53)) :=
  have _h2492 : Nonempty (sp67) := condition46
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1146 : TopologyByExample.DSpace (sp53) :=
  propLogic60 _ _ Shared02.fact173 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1147 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic60 _ _ fact13 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1148 : TopologyByExample.SoberSpace (sp53) :=
  propLogic60 _ _ Shared02.fact178 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1149 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic39 _ _ Shared02.fact157 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1150 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic97 _ _ _ Shared02.fact177 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1151 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact156 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1152 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact162 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1153 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic60 _ _ Shared02.fact170 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1154 : ¬(CompactSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact166 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1155 : LocallyCompactSpace (sp53) :=
  propLogic60 _ _ Shared02.fact169 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1156 : ¬(PrespectralSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact155 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1157 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact163 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1158 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic58 _ _ Shared02.fact174 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1159 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2521 : Nonempty (sp67) := condition46
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1160 : ¬(Finite (sp53)) :=
  propLogic58 _ _ Shared02.fact175 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1161 : ¬(Countable (sp53)) :=
  propLogic58 _ _ Shared02.fact172 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1162 : FirstCountableTopology (sp53) :=
  propLogic60 _ _ fact221 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1163 : SecondCountableTopology (sp53) :=
  propLogic60 _ _ fact223 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1164 : BaireSpace (sp53) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1165 : T0Space (sp53) :=
  propLogic60 _ _ Shared02.fact179 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1166 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic29 _ _ fact297 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1167 : Nonempty (sp9) := by
  have h2539 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition514
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2539
  have h2538 : Nonempty (sp9) := inferInstance
  exact h2538
private theorem fact1168 : ¬(T1Space (sp0)) :=
  have _h2540 : Nonempty (sp9) := condition1167
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1169 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2543 : Nonempty (sp9) := condition1167
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1170 : ¬(T2Space (sp0)) :=
  have _h2546 : Nonempty (sp9) := condition1167
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1171 : TopologyByExample.DSpace (sp0) :=
  propLogic30 _ _ fact302 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1172 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic29 _ _ fact303 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1173 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic29 _ _ fact304 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1174 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic95 _ _ fact305 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic96 _ _ _ fact306 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1176 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic29 _ _ fact307 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1177 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic29 _ _ fact308 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1178 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic30 _ _ fact310 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1179 : ¬(CompactSpace (sp0)) :=
  propLogic29 _ _ fact314 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1180 : LocallyCompactSpace (sp0) :=
  propLogic30 _ _ fact316 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1181 : PrespectralSpace (sp0) :=
  propLogic30 _ _ fact318 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1182 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic29 _ _ fact320 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1183 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic29 _ _ fact322 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1184 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2575 : Nonempty (sp9) := condition1167
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1185 : ¬(Finite (sp0)) :=
  propLogic29 _ _ fact324 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1186 : ¬(Countable (sp0)) :=
  propLogic29 _ _ fact326 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1187 : FirstCountableTopology (sp0) :=
  propLogic30 _ _ fact328 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1188 : SecondCountableTopology (sp0) :=
  propLogic30 _ _ fact330 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1189 : BaireSpace (sp0) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1190 : T0Space (sp0) :=
  propLogic30 _ _ fact333 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1191 : TopologyByExample.TDSpace (sp12) :=
  propLogic30 _ _ fact334 («conditional_rule.closed-extension-t-d» (X := (sp36)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1192 : Nonempty (sp36) := by
  have h2593 : Nonempty TopologyByExample.KhalimskyLine := condition311
  let : Nonempty TopologyByExample.KhalimskyLine := h2593
  have h2592 : Nonempty (sp36) := inferInstance
  exact h2592
private theorem fact1193 : ¬(T1Space (sp12)) :=
  have _h2594 : Nonempty (sp36) := condition1192
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1194 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2597 : Nonempty (sp36) := condition1192
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1195 : ¬(T2Space (sp12)) :=
  have _h2600 : Nonempty (sp36) := condition1192
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1196 : TopologyByExample.DSpace (sp12) :=
  propLogic30 _ _ fact338 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1197 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic29 _ _ fact339 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1198 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic29 _ _ fact340 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1199 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic95 _ _ fact341 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1200 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic96 _ _ _ fact342 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1201 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic29 _ _ fact343 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1202 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic29 _ _ fact344 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1203 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic30 _ _ fact345 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1204 : ¬(CompactSpace (sp12)) :=
  propLogic29 _ _ fact346 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1205 : LocallyCompactSpace (sp12) :=
  propLogic30 _ _ fact347 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1206 : PrespectralSpace (sp12) :=
  propLogic30 _ _ fact348 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1207 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic29 _ _ fact349 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1208 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic29 _ _ fact350 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1209 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2629 : Nonempty (sp36) := condition1192
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1210 : ¬(Finite (sp12)) :=
  propLogic29 _ _ fact352 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1211 : ¬(Countable (sp12)) :=
  propLogic29 _ _ fact353 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1212 : FirstCountableTopology (sp12) :=
  propLogic30 _ _ fact354 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1213 : SecondCountableTopology (sp12) :=
  propLogic30 _ _ fact355 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1214 : BaireSpace (sp12) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1215 : T0Space (sp12) :=
  propLogic30 _ _ fact357 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1216 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic94 _ _ _ Shared03.fact203 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1217 : ¬(T1Space (sp24)) :=
  propLogic94 _ _ _ Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1218 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic94 _ _ _ Shared03.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1219 : ¬(T2Space (sp24)) :=
  propLogic94 _ _ _ Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1220 : TopologyByExample.DSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact208 fact301 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1221 : TopologyByExample.SoberSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact125 Shared03.fact8 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1222 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic2 _ _ fact1221 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1223 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact210 fact1222 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1224 : TopologyByExample.SoberSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact209 fact1221 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1225 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic94 _ _ _ Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2665 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2666 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic52 _ _ _ _ _ Shared03.fact21 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1227 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic93 _ _ _ fact1226 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1228 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2671 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2672 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact5 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic93 _ _ _ fact1228 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2677 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2678 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact4 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1231 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic93 _ _ _ fact1230 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1232 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact216 fact309 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1233 : ¬(CompactSpace (sp24)) :=
  propLogic93 _ _ _ fact313 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1234 : LocallyCompactSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact207 fact315 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1235 : PrespectralSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact215 fact317 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1236 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic93 _ _ _ fact319 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1237 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic93 _ _ _ fact321 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1238 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic94 _ _ _ Shared03.fact226 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1239 : ¬(Finite (sp24)) :=
  propLogic94 _ _ _ Shared03.fact218 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1240 : ¬(Countable (sp24)) :=
  propLogic93 _ _ _ fact325 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1241 : FirstCountableTopology (sp24) :=
  propLogic92 _ _ _ Shared03.fact220 fact327 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1242 : SecondCountableTopology (sp24) :=
  propLogic92 _ _ _ Shared03.fact219 fact329 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1243 : BaireSpace (sp50) :=
  have _h2705 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic56 _ _ _ _ _ _ _ Shared03.fact100 Shared03.fact7 Shared03.fact9 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1244 : BaireSpace (sp24) :=
  propLogic92 _ _ _ Shared03.fact211 fact1243 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1245 : T0Space (sp24) :=
  propLogic92 _ _ _ Shared03.fact202 fact332 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1246 : TopologyByExample.TDSpace (sp50) :=
  propLogic17 _ _ _ Shared03.fact128 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1247 : ¬(T1Space (sp50)) :=
  have _h2714 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic50 _ _ _ Shared03.fact130 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1248 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2718 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2719 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic51 _ _ _ Shared03.fact19 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : ¬(T2Space (sp50)) :=
  have _h2722 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2723 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact24 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1250 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2726 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2727 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact3 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1251 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2730 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2731 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact1 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : ¬(Finite (sp50)) :=
  have _h2734 : Nonempty TopologyByExample.KhalimskyLine := condition311
  have _h2735 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition312
  propLogic47 _ _ _ Shared03.fact16 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : TopologyByExample.TDSpace (sp56) :=
  propLogic62 _ _ _ fact360 Shared01.fact157 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1254 : ¬(T1Space (sp56)) :=
  propLogic33 _ _ _ Shared03.fact846 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1255 : ¬(TopologyByExample.KCSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact821 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1256 : ¬(T2Space (sp56)) :=
  propLogic33 _ _ _ Shared03.fact848 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1257 : ¬(TopologyByExample.DSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact816 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1258 : ¬(TopologyByExample.WellFilteredSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact841 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(TopologyByExample.SoberSpace (sp56)) :=
  propLogic33 _ _ _ Shared03.fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic36 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic36 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic36 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic36 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic36 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(CompactSpace (sp56)) :=
  propLogic36 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic36 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(PrespectralSpace (sp56)) :=
  propLogic36 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic62 _ _ _ fact392 Shared03.fact934 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic36 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(ZeroDimensionalSpace (sp56)) :=
  propLogic36 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(Finite (sp56)) :=
  propLogic36 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(Countable (sp56)) :=
  propLogic36 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : FirstCountableTopology (sp56) :=
  propLogic62 _ _ _ fact407 Shared03.fact904 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : SecondCountableTopology (sp56) :=
  propLogic62 _ _ _ fact406 Shared03.fact917 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : BaireSpace (sp56) :=
  propLogic62 _ _ _ fact987 Shared03.fact800 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : T0Space (sp56) :=
  propLogic62 _ _ _ fact411 Shared03.fact840 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic29 _ _ fact413 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1278 : ¬(T1Space (sp18)) :=
  have _h2788 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1279 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2791 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1280 : ¬(T2Space (sp18)) :=
  have _h2794 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1281 : TopologyByExample.DSpace (sp18) :=
  propLogic30 _ _ fact418 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1282 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic29 _ _ fact419 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1283 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic29 _ _ fact420 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1284 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic95 _ _ fact421 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1285 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic96 _ _ _ fact422 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1286 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic29 _ _ fact423 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1287 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic29 _ _ fact424 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1288 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic29 _ _ fact425 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1289 : ¬(CompactSpace (sp18)) :=
  propLogic29 _ _ fact426 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1290 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic29 _ _ fact427 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1291 : ¬(PrespectralSpace (sp18)) :=
  propLogic29 _ _ fact428 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1292 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic30 _ _ fact429 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1293 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic29 _ _ fact430 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1294 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2823 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1295 : ¬(Finite (sp18)) :=
  propLogic29 _ _ fact432 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1296 : ¬(Countable (sp18)) :=
  propLogic29 _ _ fact433 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1297 : FirstCountableTopology (sp18) :=
  propLogic30 _ _ fact434 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1298 : SecondCountableTopology (sp18) :=
  propLogic30 _ _ fact435 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1299 : BaireSpace (sp18) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1300 : T0Space (sp18) :=
  propLogic30 _ _ fact437 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1301 : TopologyByExample.TDSpace (sp46) :=
  propLogic30 _ _ fact462 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1302 : ¬(T1Space (sp46)) :=
  have _h2840 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1303 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2843 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1304 : ¬(T2Space (sp46)) :=
  have _h2846 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1305 : TopologyByExample.DSpace (sp46) :=
  propLogic30 _ _ fact466 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1306 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic29 _ _ fact467 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1307 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic29 _ _ fact468 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1308 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic95 _ _ fact469 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1309 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic96 _ _ _ fact470 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1310 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic29 _ _ fact471 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1311 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic29 _ _ fact472 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1312 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic29 _ _ fact473 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1313 : ¬(CompactSpace (sp46)) :=
  propLogic29 _ _ fact474 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1314 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic29 _ _ fact475 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1315 : ¬(PrespectralSpace (sp46)) :=
  propLogic29 _ _ fact476 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1316 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic30 _ _ fact477 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1317 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic29 _ _ fact478 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1318 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2875 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1319 : ¬(Finite (sp46)) :=
  propLogic29 _ _ fact480 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1320 : ¬(Countable (sp46)) :=
  propLogic29 _ _ fact481 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1321 : FirstCountableTopology (sp46) :=
  propLogic30 _ _ fact482 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1322 : SecondCountableTopology (sp46) :=
  propLogic30 _ _ fact483 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1323 : BaireSpace (sp46) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1324 : T0Space (sp46) :=
  propLogic30 _ _ fact485 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1325 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic33 _ _ _ Shared03.fact203 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : ¬(T1Space (sp59)) :=
  propLogic33 _ _ _ Shared03.fact223 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic33 _ _ _ Shared03.fact221 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : ¬(T2Space (sp59)) :=
  propLogic33 _ _ _ Shared03.fact224 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : TopologyByExample.DSpace (sp59) :=
  propLogic62 _ _ _ fact417 Shared03.fact208 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic62 _ _ _ fact995 Shared03.fact210 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1331 : TopologyByExample.SoberSpace (sp59) :=
  propLogic62 _ _ _ fact381 Shared03.fact209 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1332 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic36 _ _ _ fact370 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic36 _ _ _ fact372 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1334 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic36 _ _ _ fact378 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1335 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic36 _ _ _ fact377 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1336 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic36 _ _ _ fact382 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1337 : ¬(CompactSpace (sp59)) :=
  propLogic36 _ _ _ fact386 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1338 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic36 _ _ _ fact376 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1339 : ¬(PrespectralSpace (sp59)) :=
  propLogic36 _ _ _ fact389 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1340 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic62 _ _ _ fact392 Shared03.fact213 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1341 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic36 _ _ _ fact394 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1342 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic36 _ _ _ fact397 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(Finite (sp59)) :=
  propLogic36 _ _ _ fact401 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(Countable (sp59)) :=
  propLogic36 _ _ _ fact404 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : FirstCountableTopology (sp59) :=
  propLogic62 _ _ _ fact407 Shared03.fact220 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : SecondCountableTopology (sp59) :=
  propLogic62 _ _ _ fact406 Shared03.fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : BaireSpace (sp59) :=
  propLogic62 _ _ _ fact987 Shared03.fact211 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : T0Space (sp59) :=
  propLogic62 _ _ _ fact411 Shared03.fact202 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1349 : TopologyByExample.TDSpace (sp31) :=
  propLogic30 _ _ fact1253 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1350 : Nonempty (sp56) := by
  have h2941 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1016
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2941
  have h2940 : Nonempty (sp56) := inferInstance
  exact h2940
private theorem fact1351 : ¬(T1Space (sp31)) :=
  have _h2942 : Nonempty (sp56) := condition1350
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1352 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h2945 : Nonempty (sp56) := condition1350
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1353 : ¬(T2Space (sp31)) :=
  have _h2948 : Nonempty (sp56) := condition1350
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1354 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic29 _ _ fact1257 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic29 _ _ fact1258 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1356 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic29 _ _ fact1259 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1357 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic29 _ _ fact1260 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1358 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic29 _ _ fact1261 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1359 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic29 _ _ fact1262 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1360 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic29 _ _ fact1263 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1361 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic29 _ _ fact1264 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1362 : CompactSpace (sp31) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1363 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic29 _ _ fact1266 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1364 : ¬(PrespectralSpace (sp31)) :=
  propLogic29 _ _ fact1267 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1365 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic30 _ _ fact1268 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1366 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic29 _ _ fact1269 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1367 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h2977 : Nonempty (sp56) := condition1350
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1368 : ¬(Finite (sp31)) :=
  propLogic29 _ _ fact1271 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1369 : ¬(Countable (sp31)) :=
  propLogic29 _ _ fact1272 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1370 : FirstCountableTopology (sp31) :=
  propLogic30 _ _ fact1273 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1371 : SecondCountableTopology (sp31) :=
  propLogic30 _ _ fact1274 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1372 : BaireSpace (sp31) :=
  propLogic30 _ _ fact1275 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1373 : T0Space (sp31) :=
  propLogic30 _ _ fact1276 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1374 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic58 _ _ fact511 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1375 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1374 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1376 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic58 _ _ fact520 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1377 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1376 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1378 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic61 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1379 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have _h3004 : Nonempty (sp41) := condition515
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1380 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic39 _ _ fact1379 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1381 : ¬(T2Space (sp4)) :=
  propLogic22 _ _ _ fact1378 fact1380 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1382 : TopologyByExample.DSpace (sp4) :=
  propLogic60 _ _ fact519 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1383 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic58 _ _ fact521 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1384 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic39 _ _ fact522 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1385 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic97 _ _ _ fact523 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1386 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic58 _ _ fact524 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1387 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic58 _ _ fact525 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1388 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic58 _ _ fact526 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1389 : CompactSpace (sp4) :=
  propLogic60 _ _ fact527 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1390 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic58 _ _ fact528 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1391 : ¬(PrespectralSpace (sp4)) :=
  propLogic58 _ _ fact529 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1392 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic60 _ _ fact530 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1393 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic58 _ _ fact531 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1394 : PreconnectedSpace (sp4) :=
  propLogic1 _ _ fact1378 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1395 : ¬(IndiscreteTopology (sp4)) :=
  propLogic0 _ _ fact1393 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1396 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic12 _ _ _ fact1394 fact1395 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1397 : ¬(Finite (sp4)) :=
  propLogic58 _ _ fact533 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1398 : ¬(Countable (sp4)) :=
  propLogic58 _ _ fact534 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1399 : FirstCountableTopology (sp4) :=
  propLogic60 _ _ fact535 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1400 : SecondCountableTopology (sp4) :=
  propLogic60 _ _ fact536 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1401 : BaireSpace (sp4) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1402 : T0Space (sp4) :=
  propLogic60 _ _ fact538 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1403 : TopologyByExample.TDSpace (sp22) :=
  propLogic60 _ _ fact539 («conditional_rule.closed-extension-t-d» (X := (sp48)))
private theorem fact1404 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic61 _ («conditional_rule.closed-extension-path-connected» (X := (sp48)))
private theorem fact1405 : PreconnectedSpace (sp22) :=
  propLogic1 _ _ fact1404 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1406 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic61 _ («conditional_rule.closed-extension-isolated-point» (X := (sp48)))
private theorem fact1407 : PreconnectedSpace (sp48) :=
  propLogic61 _ («conditional_rule.open-extension-connected» (X := (sp65)))
private theorem fact1408 : ¬(TotallyDisconnectedSpace (sp65)) :=
  propLogic47 _ _ _ Shared01.fact52 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1409 : ¬(TopologyByExample.HasDispersionPoint (sp48)) :=
  propLogic112 _ _ fact1408 («conditional_rule.open-extension-dispersion-point» (X := (sp65)))
private theorem fact1410 : ¬(CompletelyNormalSpace (sp65)) :=
  propLogic47 _ _ _ Shared01.fact37 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1411 : ¬(CompletelyNormalSpace (sp48)) :=
  propLogic29 _ _ fact1410 («conditional_rule.open-extension-completely-normal» (X := (sp65)))
private theorem fact1412 : ¬(TopologyByExample.BiconnectedSpace (sp48)) :=
  propLogic114 _ _ _ _ fact541 fact1409 fact1411 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp48)) (h1 := h1) (h3 := h3))
private theorem fact1413 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic115 _ _ _ fact1407 fact1412 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp48)))
private theorem fact1414 : ¬(Subsingleton (sp22)) :=
  propLogic3 _ _ fact1413 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1415 : ¬(T1Space (sp22)) :=
  propLogic4 _ _ _ _ fact1405 fact1406 fact1414 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1416 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic58 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp48)))
private theorem fact1417 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1416 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1418 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp48)) :=
  have _h3083 : Nonempty (sp65) := condition540
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1419 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic39 _ _ fact1418 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp48)))
private theorem fact1420 : ¬(T2Space (sp22)) :=
  propLogic22 _ _ _ fact1404 fact1419 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1421 : TopologyByExample.DSpace (sp22) :=
  propLogic60 _ _ fact544 («conditional_rule.closed-extension-d-space» (X := (sp48)))
private theorem fact1422 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic58 _ _ fact546 («conditional_rule.closed-extension-sober» (X := (sp48)))
private theorem fact1423 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic39 _ _ fact547 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp48)))
private theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic97 _ _ _ fact548 («conditional_rule.closed-extension-scott» (X := (sp48)))
private theorem fact1425 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic58 _ _ fact549 («conditional_rule.closed-extension-b-space» (X := (sp48)))
private theorem fact1426 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic58 _ _ fact550 («conditional_rule.closed-extension-c-space» (X := (sp48)))
private theorem fact1427 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic58 _ _ fact551 («conditional_rule.closed-extension-core-compact» (X := (sp48)))
private theorem fact1428 : CompactSpace (sp22) :=
  propLogic60 _ _ fact552 («conditional_rule.closed-extension-compact» (X := (sp48)))
private theorem fact1429 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic58 _ _ fact553 («conditional_rule.closed-extension-locally-compact» (X := (sp48)))
private theorem fact1430 : ¬(PrespectralSpace (sp22)) :=
  propLogic58 _ _ fact554 («conditional_rule.closed-extension-compact-open-basis» (X := (sp48)))
private theorem fact1431 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic60 _ _ fact555 («conditional_rule.closed-extension-coherent» (X := (sp48)))
private theorem fact1432 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic58 _ _ fact556 («conditional_rule.closed-extension-noetherian» (X := (sp48)))
private theorem fact1433 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1432 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1434 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic12 _ _ _ fact1405 fact1433 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1435 : ¬(Finite (sp22)) :=
  propLogic58 _ _ fact558 («conditional_rule.closed-extension-finite» (X := (sp48)))
private theorem fact1436 : ¬(Countable (sp22)) :=
  propLogic58 _ _ fact559 («conditional_rule.closed-extension-countable» (X := (sp48)))
private theorem fact1437 : FirstCountableTopology (sp22) :=
  propLogic60 _ _ fact560 («conditional_rule.closed-extension-first-countable» (X := (sp48)))
private theorem fact1438 : SecondCountableTopology (sp22) :=
  propLogic60 _ _ fact561 («conditional_rule.closed-extension-second-countable» (X := (sp48)))
private theorem fact1439 : BaireSpace (sp22) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp48)))
private theorem fact1440 : T0Space (sp22) :=
  propLogic60 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp48)))
private theorem fact1441 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic29 _ _ fact1325 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1442 : Nonempty (sp59) := by
  have h3131 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h3131
  have h3130 : Nonempty (sp59) := inferInstance
  exact h3130
private theorem fact1443 : ¬(T1Space (sp37)) :=
  have _h3132 : Nonempty (sp59) := condition1442
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h3135 : Nonempty (sp59) := condition1442
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1445 : ¬(T2Space (sp37)) :=
  have _h3138 : Nonempty (sp59) := condition1442
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1446 : TopologyByExample.DSpace (sp37) :=
  propLogic30 _ _ fact1329 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1447 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic30 _ _ fact1330 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1448 : TopologyByExample.SoberSpace (sp37) :=
  propLogic30 _ _ fact1331 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic29 _ _ fact1332 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic29 _ _ fact1333 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic29 _ _ fact1334 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic29 _ _ fact1335 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1453 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic29 _ _ fact1336 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1454 : CompactSpace (sp37) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1455 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic29 _ _ fact1338 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1456 : ¬(PrespectralSpace (sp37)) :=
  propLogic29 _ _ fact1339 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1457 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic30 _ _ fact1340 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic29 _ _ fact1341 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1459 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h3167 : Nonempty (sp59) := condition1442
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1460 : ¬(Finite (sp37)) :=
  propLogic29 _ _ fact1343 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1461 : ¬(Countable (sp37)) :=
  propLogic29 _ _ fact1344 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1462 : FirstCountableTopology (sp37) :=
  propLogic30 _ _ fact1345 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1463 : SecondCountableTopology (sp37) :=
  propLogic30 _ _ fact1346 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1464 : BaireSpace (sp37) :=
  propLogic30 _ _ fact1347 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1465 : T0Space (sp37) :=
  propLogic30 _ _ fact1348 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1466 : TopologyByExample.TDSpace (sp63) :=
  propLogic30 _ _ fact360 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1467 : TopologyByExample.UltraconnectedSpace (sp63) :=
  propLogic61 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1468 : ¬(LocallyPathConnectedSpace (sp63)) :=
  propLogic29 _ _ fact369 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1469 : ¬(IndiscreteTopology (sp63)) :=
  propLogic0 _ _ fact1468 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp63)))
private theorem fact1470 : ¬(R0Space (sp63)) :=
  propLogic11 _ _ _ fact1467 fact1469 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp63)))
private theorem fact1471 : ¬(T1Space (sp63)) :=
  propLogic3 _ _ fact1470 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp63)))
private theorem fact1472 : FirstCountableTopology (sp63) :=
  propLogic30 _ _ fact407 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1473 : WeaklyLocallyCompactSpace (sp63) :=
  propLogic61 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1474 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1475 : ¬(TopologyByExample.SemiregularSpace (sp63)) :=
  propLogic95 _ _ fact1474 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1476 : ¬(RegularSpace (sp63)) :=
  propLogic0 _ _ fact1475 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp63)))
private theorem fact1477 : ¬(T2Space (sp63)) :=
  propLogic76 _ _ _ fact1473 fact1476 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp63)))
private theorem fact1478 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp63)) :=
  propLogic12 _ _ _ fact1472 fact1477 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp63)))
private theorem fact1479 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic0 _ _ fact1478 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp63)))
private theorem fact1480 : TopologyByExample.DSpace (sp63) :=
  propLogic30 _ _ fact417 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1481 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic30 _ _ fact995 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1482 : TopologyByExample.SoberSpace (sp63) :=
  propLogic30 _ _ fact381 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1483 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic29 _ _ fact370 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1484 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic29 _ _ fact372 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1485 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic29 _ _ fact378 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1486 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic29 _ _ fact377 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1487 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic29 _ _ fact382 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1488 : CompactSpace (sp63) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1489 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic29 _ _ fact376 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1490 : ¬(PrespectralSpace (sp63)) :=
  propLogic29 _ _ fact389 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1491 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic30 _ _ fact392 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1492 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic29 _ _ fact394 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1493 : PreconnectedSpace (sp63) :=
  propLogic61 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1494 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic12 _ _ _ fact1493 fact1469 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp63)))
private theorem fact1495 : ¬(Finite (sp63)) :=
  propLogic29 _ _ fact401 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1496 : ¬(Countable (sp63)) :=
  propLogic29 _ _ fact404 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1497 : SecondCountableTopology (sp63) :=
  propLogic30 _ _ fact406 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1498 : BaireSpace (sp63) :=
  propLogic30 _ _ fact987 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1499 : T0Space (sp63) :=
  propLogic30 _ _ fact411 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1500 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic29 _ _ fact582 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1501 : Nonempty (sp14) := by
  have h3251 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h3251
  have h3250 : Nonempty (sp14) := inferInstance
  exact h3250
private theorem fact1502 : ¬(T1Space (sp1)) :=
  have _h3252 : Nonempty (sp14) := condition1501
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1503 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3255 : Nonempty (sp14) := condition1501
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1504 : ¬(T2Space (sp1)) :=
  have _h3258 : Nonempty (sp14) := condition1501
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1505 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic29 _ _ fact587 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1506 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic29 _ _ fact589 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1507 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic29 _ _ fact591 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1508 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic95 _ _ fact592 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1509 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic96 _ _ _ fact594 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1510 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic29 _ _ fact596 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1511 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic29 _ _ fact598 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1512 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic30 _ _ fact600 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1513 : ¬(CompactSpace (sp1)) :=
  propLogic29 _ _ fact602 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1514 : LocallyCompactSpace (sp1) :=
  propLogic30 _ _ fact604 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1515 : PrespectralSpace (sp1) :=
  propLogic30 _ _ fact606 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1516 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic30 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic29 _ _ fact610 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1518 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3287 : Nonempty (sp14) := condition1501
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1519 : ¬(Finite (sp1)) :=
  propLogic29 _ _ fact612 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1520 : Countable (sp1) :=
  propLogic30 _ _ fact614 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1521 : FirstCountableTopology (sp1) :=
  propLogic30 _ _ fact616 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1522 : SecondCountableTopology (sp1) :=
  propLogic30 _ _ fact618 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1523 : BaireSpace (sp1) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1524 : T0Space (sp1) :=
  propLogic30 _ _ fact622 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1525 : TopologyByExample.TDSpace (sp17) :=
  propLogic30 _ _ fact623 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1526 : Nonempty (sp40) := by
  have h3305 : Nonempty TopologyByExample.KhalimskyLine := condition311
  let : Nonempty TopologyByExample.KhalimskyLine := h3305
  have h3304 : Nonempty (sp40) := inferInstance
  exact h3304
private theorem fact1527 : ¬(T1Space (sp17)) :=
  have _h3306 : Nonempty (sp40) := condition1526
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1528 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3309 : Nonempty (sp40) := condition1526
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1529 : ¬(T2Space (sp17)) :=
  have _h3312 : Nonempty (sp40) := condition1526
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1530 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic29 _ _ fact586 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1531 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic29 _ _ fact588 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1532 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic29 _ _ fact590 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1533 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic95 _ _ fact627 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1534 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic96 _ _ _ fact593 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1535 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic29 _ _ fact595 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1536 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic29 _ _ fact597 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1537 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic30 _ _ fact599 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1538 : ¬(CompactSpace (sp17)) :=
  propLogic29 _ _ fact601 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1539 : LocallyCompactSpace (sp17) :=
  propLogic30 _ _ fact603 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1540 : PrespectralSpace (sp17) :=
  propLogic30 _ _ fact605 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1541 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic30 _ _ fact607 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1542 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic29 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3341 : Nonempty (sp40) := condition1526
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1544 : ¬(Finite (sp17)) :=
  propLogic29 _ _ fact629 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1545 : Countable (sp17) :=
  propLogic30 _ _ fact613 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1546 : FirstCountableTopology (sp17) :=
  propLogic30 _ _ fact615 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1547 : SecondCountableTopology (sp17) :=
  propLogic30 _ _ fact617 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1548 : BaireSpace (sp17) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1549 : T0Space (sp17) :=
  propLogic30 _ _ fact621 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1550 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic29 _ _ fact630 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1551 : ¬(T1Space (sp15)) :=
  have _h3358 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1552 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3361 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1553 : ¬(T2Space (sp15)) :=
  have _h3364 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1554 : TopologyByExample.DSpace (sp15) :=
  propLogic30 _ _ fact634 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1555 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic29 _ _ fact635 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1556 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic29 _ _ fact636 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1557 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic95 _ _ fact637 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1558 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic96 _ _ _ fact638 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1559 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic29 _ _ fact639 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1560 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic29 _ _ fact640 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1561 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic30 _ _ fact641 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1562 : ¬(CompactSpace (sp15)) :=
  propLogic29 _ _ fact642 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1563 : LocallyCompactSpace (sp15) :=
  propLogic30 _ _ fact643 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1564 : PrespectralSpace (sp15) :=
  propLogic30 _ _ fact644 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1565 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic30 _ _ fact645 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1566 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic29 _ _ fact646 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1567 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3393 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1568 : ¬(Finite (sp15)) :=
  propLogic29 _ _ fact648 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1569 : Countable (sp15) :=
  propLogic30 _ _ fact649 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1570 : FirstCountableTopology (sp15) :=
  propLogic30 _ _ fact650 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1571 : SecondCountableTopology (sp15) :=
  propLogic30 _ _ fact651 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1572 : BaireSpace (sp15) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1573 : T0Space (sp15) :=
  propLogic30 _ _ fact653 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1574 : TopologyByExample.TDSpace (sp42) :=
  propLogic30 _ _ fact654 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1575 : ¬(T1Space (sp42)) :=
  have _h3410 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1576 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3413 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1577 : ¬(T2Space (sp42)) :=
  have _h3416 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1578 : TopologyByExample.DSpace (sp42) :=
  propLogic30 _ _ fact658 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1579 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic29 _ _ fact659 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1580 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic29 _ _ fact660 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1581 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic95 _ _ fact661 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1582 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic96 _ _ _ fact662 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1583 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic29 _ _ fact663 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1584 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic29 _ _ fact664 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1585 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic30 _ _ fact665 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1586 : ¬(CompactSpace (sp42)) :=
  propLogic29 _ _ fact666 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1587 : LocallyCompactSpace (sp42) :=
  propLogic30 _ _ fact667 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1588 : PrespectralSpace (sp42) :=
  propLogic30 _ _ fact668 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1589 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic30 _ _ fact669 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1590 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic29 _ _ fact670 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1591 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3445 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1592 : ¬(Finite (sp42)) :=
  propLogic29 _ _ fact672 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1593 : Countable (sp42) :=
  propLogic30 _ _ fact673 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1594 : FirstCountableTopology (sp42) :=
  propLogic30 _ _ fact674 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1595 : SecondCountableTopology (sp42) :=
  propLogic30 _ _ fact675 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1596 : BaireSpace (sp42) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1597 : T0Space (sp42) :=
  propLogic30 _ _ fact677 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1598 : TopologyByExample.DSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact208 Shared03.fact112 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1599 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact210 Shared03.fact132 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1600 : TopologyByExample.SoberSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact209 Shared03.fact125 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1601 : TopologyByExample.ScottTopologySpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact222 Shared03.fact123 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1602 : BaireSpace (sp54) :=
  propLogic64 _ _ _ Shared03.fact211 Shared03.fact100 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1603 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic58 _ _ fact708 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1604 : ¬(T1Space (sp2)) :=
  propLogic3 _ _ fact1603 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1605 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic58 _ _ fact714 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1606 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1605 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1607 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic61 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1608 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3482 : Nonempty (sp39) := condition709
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1609 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic39 _ _ fact1608 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1610 : ¬(T2Space (sp2)) :=
  propLogic22 _ _ _ fact1607 fact1609 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1611 : TopologyByExample.DSpace (sp2) :=
  propLogic60 _ _ fact713 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1612 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic58 _ _ fact715 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1613 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic39 _ _ fact716 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1614 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic97 _ _ _ fact717 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1615 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic58 _ _ fact718 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1616 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic58 _ _ fact719 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1617 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic60 _ _ fact720 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1618 : CompactSpace (sp2) :=
  propLogic60 _ _ fact721 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1619 : LocallyCompactSpace (sp2) :=
  propLogic60 _ _ fact722 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1620 : PrespectralSpace (sp2) :=
  propLogic60 _ _ fact723 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1621 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic60 _ _ fact724 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1622 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic58 _ _ fact725 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1623 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1607 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1624 : ¬(IndiscreteTopology (sp2)) :=
  propLogic0 _ _ fact1622 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1625 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic12 _ _ _ fact1623 fact1624 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1626 : ¬(Finite (sp2)) :=
  propLogic58 _ _ fact727 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1627 : Countable (sp2) :=
  propLogic60 _ _ fact728 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1628 : FirstCountableTopology (sp2) :=
  propLogic60 _ _ fact729 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1629 : SecondCountableTopology (sp2) :=
  propLogic60 _ _ fact730 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1630 : BaireSpace (sp2) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1631 : T0Space (sp2) :=
  propLogic60 _ _ fact732 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1632 : TopologyByExample.TDSpace (sp21) :=
  propLogic60 _ _ fact733 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1633 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic61 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1634 : PreconnectedSpace (sp21) :=
  propLogic1 _ _ fact1633 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1635 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic61 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1636 : PreconnectedSpace (sp44) :=
  propLogic61 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1637 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic47 _ _ _ Shared01.fact52 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1638 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic112 _ _ fact1637 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1639 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic47 _ _ _ Shared01.fact37 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1640 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic29 _ _ fact1639 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1641 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic114 _ _ _ _ fact735 fact1638 fact1640 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1642 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic115 _ _ _ fact1636 fact1641 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1643 : ¬(Subsingleton (sp21)) :=
  propLogic3 _ _ fact1642 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1644 : ¬(T1Space (sp21)) :=
  propLogic4 _ _ _ _ fact1634 fact1635 fact1643 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1645 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic58 _ _ fact739 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1646 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1645 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1647 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3561 : Nonempty (sp64) := condition734
  propLogic32 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1648 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic39 _ _ fact1647 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1649 : ¬(T2Space (sp21)) :=
  propLogic22 _ _ _ fact1633 fact1648 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1650 : TopologyByExample.DSpace (sp21) :=
  propLogic60 _ _ fact738 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1651 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic58 _ _ fact740 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1652 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic39 _ _ fact741 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1653 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic97 _ _ _ fact742 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1654 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic58 _ _ fact743 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1655 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic58 _ _ fact744 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1656 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic60 _ _ fact745 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1657 : CompactSpace (sp21) :=
  propLogic60 _ _ fact746 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1658 : LocallyCompactSpace (sp21) :=
  propLogic60 _ _ fact747 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1659 : PrespectralSpace (sp21) :=
  propLogic60 _ _ fact748 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1660 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic60 _ _ fact749 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1661 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic58 _ _ fact750 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1662 : ¬(IndiscreteTopology (sp21)) :=
  propLogic0 _ _ fact1661 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp21)))
private theorem fact1663 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic12 _ _ _ fact1634 fact1662 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp21)))
private theorem fact1664 : ¬(Finite (sp21)) :=
  propLogic58 _ _ fact752 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1665 : Countable (sp21) :=
  propLogic60 _ _ fact753 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1666 : FirstCountableTopology (sp21) :=
  propLogic60 _ _ fact754 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1667 : SecondCountableTopology (sp21) :=
  propLogic60 _ _ fact755 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1668 : BaireSpace (sp21) :=
  propLogic61 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1669 : T0Space (sp21) :=
  propLogic60 _ _ fact757 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1670 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic29 _ _ Shared01.fact983 («conditional_rule.open-extension-t-d» (X := (sp54)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1671 : Nonempty (sp54) := by
  have h3609 : Nonempty TopologyByExample.NatTopScottSpace := condition513
  let : Nonempty TopologyByExample.NatTopScottSpace := h3609
  have h3608 : Nonempty (sp54) := inferInstance
  exact h3608
private theorem fact1672 : ¬(T1Space (sp30)) :=
  have _h3610 : Nonempty (sp54) := condition1671
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (sp54)))
private theorem fact1673 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3613 : Nonempty (sp54) := condition1671
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (sp54)))
private theorem fact1674 : ¬(T2Space (sp30)) :=
  have _h3616 : Nonempty (sp54) := condition1671
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (sp54)))
private theorem fact1675 : TopologyByExample.DSpace (sp30) :=
  propLogic30 _ _ fact1598 («conditional_rule.open-extension-d-space» (X := (sp54)))
private theorem fact1676 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic30 _ _ fact1599 («conditional_rule.open-extension-well-filtered» (X := (sp54)))
private theorem fact1677 : TopologyByExample.SoberSpace (sp30) :=
  propLogic30 _ _ fact1600 («conditional_rule.open-extension-sober» (X := (sp54)))
private theorem fact1678 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic29 _ _ Shared01.fact967 («conditional_rule.open-extension-alexandrov» (X := (sp54)))
private theorem fact1679 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic30 _ _ fact1601 («conditional_rule.open-extension-scott» (X := (sp54)))
private theorem fact1680 : TopologyByExample.BSpace (sp30) :=
  propLogic30 _ _ Shared01.fact968 («conditional_rule.open-extension-b-space» (X := (sp54)))
private theorem fact1681 : TopologyByExample.CSpace (sp30) :=
  propLogic30 _ _ Shared01.fact969 («conditional_rule.open-extension-c-space» (X := (sp54)))
private theorem fact1682 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic30 _ _ Shared01.fact975 («conditional_rule.open-extension-core-compact» (X := (sp54)))
private theorem fact1683 : CompactSpace (sp30) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (sp54)))
private theorem fact1684 : LocallyCompactSpace (sp30) :=
  propLogic30 _ _ Shared01.fact980 («conditional_rule.open-extension-locally-compact» (X := (sp54)))
private theorem fact1685 : PrespectralSpace (sp30) :=
  propLogic30 _ _ Shared01.fact974 («conditional_rule.open-extension-compact-open-basis» (X := (sp54)))
private theorem fact1686 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic30 _ _ Shared01.fact972 («conditional_rule.open-extension-coherent» (X := (sp54)))
private theorem fact1687 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic29 _ _ Shared01.fact981 («conditional_rule.open-extension-noetherian» (X := (sp54)))
private theorem fact1688 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3645 : Nonempty (sp54) := condition1671
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp54)))
private theorem fact1689 : ¬(Finite (sp30)) :=
  propLogic29 _ _ Shared01.fact977 («conditional_rule.open-extension-finite» (X := (sp54)))
private theorem fact1690 : Countable (sp30) :=
  propLogic30 _ _ Shared01.fact976 («conditional_rule.open-extension-countable» (X := (sp54)))
private theorem fact1691 : FirstCountableTopology (sp30) :=
  propLogic30 _ _ Shared01.fact978 («conditional_rule.open-extension-first-countable» (X := (sp54)))
private theorem fact1692 : SecondCountableTopology (sp30) :=
  propLogic30 _ _ Shared01.fact982 («conditional_rule.open-extension-second-countable» (X := (sp54)))
private theorem fact1693 : BaireSpace (sp30) :=
  propLogic30 _ _ fact1602 («conditional_rule.open-extension-baire» (X := (sp54)))
private theorem fact1694 : T0Space (sp30) :=
  propLogic30 _ _ Shared01.fact984 («conditional_rule.open-extension-t0» (X := (sp54)))
private theorem fact1695 : TopologyByExample.TDSpace (sp61) :=
  propLogic30 _ _ Shared03.fact128 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : ¬(T1Space (sp61)) :=
  have _h3662 : Nonempty TopologyByExample.KhalimskyLine := condition311
  propLogic32 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : ¬(TopologyByExample.KCSpace (sp61)) :=
  have _h3665 : Nonempty TopologyByExample.KhalimskyLine := condition311
  propLogic32 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : ¬(T2Space (sp61)) :=
  have _h3668 : Nonempty TopologyByExample.KhalimskyLine := condition311
  propLogic32 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : TopologyByExample.DSpace (sp61) :=
  propLogic30 _ _ Shared03.fact112 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic30 _ _ Shared03.fact132 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : TopologyByExample.SoberSpace (sp61) :=
  propLogic30 _ _ Shared03.fact125 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : AlexandrovDiscrete (sp61) :=
  propLogic30 _ _ Shared03.fact97 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : TopologyByExample.ScottTopologySpace (sp61) :=
  propLogic30 _ _ Shared03.fact123 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : TopologyByExample.BSpace (sp61) :=
  propLogic30 _ _ Shared03.fact98 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : TopologyByExample.CSpace (sp61) :=
  propLogic30 _ _ Shared03.fact102 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic30 _ _ Shared03.fact110 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : CompactSpace (sp61) :=
  propLogic61 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : LocallyCompactSpace (sp61) :=
  propLogic30 _ _ Shared03.fact109 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : PrespectralSpace (sp61) :=
  propLogic30 _ _ Shared03.fact107 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic30 _ _ Shared03.fact103 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1711 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic29 _ _ Shared03.fact119 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1712 : ¬(ZeroDimensionalSpace (sp61)) :=
  have _h3697 : Nonempty TopologyByExample.KhalimskyLine := condition311
  propLogic32 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1713 : ¬(Finite (sp61)) :=
  propLogic29 _ _ Shared03.fact113 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1714 : Countable (sp61) :=
  propLogic30 _ _ Shared03.fact111 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : FirstCountableTopology (sp61) :=
  propLogic30 _ _ Shared03.fact114 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : SecondCountableTopology (sp61) :=
  propLogic30 _ _ Shared03.fact124 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1717 : BaireSpace (sp61) :=
  propLogic30 _ _ Shared03.fact100 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1718 : T0Space (sp61) :=
  propLogic30 _ _ Shared03.fact127 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared03.fact685, fact2, fact3, fact4, Shared03.fact672, Shared03.fact688, Shared03.fact684, Shared03.fact658, Shared03.fact682, Shared03.fact659, Shared03.fact660, Shared03.fact664, fact5, Shared03.fact675, Shared03.fact663, Shared03.fact662, Shared03.fact676, fact6, Shared03.fact673, Shared03.fact669, Shared03.fact674, Shared03.fact683, fact7⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false Shared03.fact685) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared03.fact672) (dec_false Shared03.fact688) (dec_false Shared03.fact684) (dec_false Shared03.fact658) (dec_false Shared03.fact682) (dec_false Shared03.fact659) (dec_false Shared03.fact660) (dec_false Shared03.fact664) (dec_false fact5) (dec_false Shared03.fact675) (dec_false Shared03.fact663) (dec_false Shared03.fact662) (dec_false Shared03.fact676) (dec_false fact6) (dec_false Shared03.fact673) (dec_false Shared03.fact669) (dec_false Shared03.fact674) (dec_false Shared03.fact683) (dec_false fact7)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared03.fact687, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact8, fact9, fact10, fact11, fact12, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29, fact30, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_true fact12) (dec_true fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact32, realises6⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨Shared01.fact401, fact34, fact35, fact36, Shared01.fact380, Shared01.fact406, Shared01.fact399, Shared01.fact358, Shared01.fact395, Shared01.fact360, Shared01.fact362, Shared01.fact370, Shared01.fact366, Shared01.fact386, Shared01.fact368, Shared01.fact365, Shared01.fact388, fact37, Shared01.fact382, Shared01.fact376, Shared01.fact384, Shared01.fact397, fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false Shared01.fact401) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_true Shared01.fact380) (dec_false Shared01.fact406) (dec_false Shared01.fact399) (dec_false Shared01.fact358) (dec_false Shared01.fact395) (dec_false Shared01.fact360) (dec_false Shared01.fact362) (dec_false Shared01.fact370) (dec_true Shared01.fact366) (dec_false Shared01.fact386) (dec_false Shared01.fact368) (dec_false Shared01.fact365) (dec_false Shared01.fact388) (dec_false fact37) (dec_false Shared01.fact382) (dec_false Shared01.fact376) (dec_false Shared01.fact384) (dec_false Shared01.fact397) (dec_false fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared01.fact404, realises16⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact45, fact49, fact51, fact53, fact55, fact57, fact59, fact62, fact64, fact75, fact77, fact85, fact87, fact89, fact90, fact92, fact97, fact98, fact101, fact106, fact111, fact114, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact45) (dec_false fact49) (dec_false fact51) (dec_false fact53) (dec_false fact55) (dec_false fact57) (dec_false fact59) (dec_false fact62) (dec_false fact64) (dec_false fact75) (dec_false fact77) (dec_true fact85) (dec_false fact87) (dec_true fact89) (dec_false fact90) (dec_false fact92) (dec_false fact97) (dec_false fact98) (dec_false fact101) (dec_false fact106) (dec_false fact111) (dec_false fact114) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact120, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact121, fact122, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151, fact153, fact155, fact157, fact159, fact161, fact163, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact121) (dec_false fact122) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_true fact143) (dec_false fact145) (dec_true fact147) (dec_false fact149) (dec_false fact151) (dec_false fact153) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact163) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact167, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact168, fact169, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150, fact152, fact154, fact156, fact158, fact160, fact162, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact168) (dec_true fact169) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_true fact142) (dec_false fact144) (dec_true fact146) (dec_false fact148) (dec_false fact150) (dec_false fact152) (dec_false fact154) (dec_false fact156) (dec_false fact158) (dec_false fact160) (dec_false fact162) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact166, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact173, fact174, fact176, fact177, fact179, fact181, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact193, fact194, fact199, fact200, fact202, fact203, fact204, fact209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact173) (dec_true fact174) (dec_true fact176) (dec_true fact177) (dec_true fact179) (dec_true fact181) (dec_true fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact193) (dec_false fact194) (dec_false fact199) (dec_false fact200) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact211, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact44, fact48, fact50, fact52, fact54, fact56, fact58, fact212, fact213, fact214, fact215, fact84, fact86, fact88, fact216, fact91, fact217, fact218, fact219, fact220, fact222, fact224, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact44) (dec_false fact48) (dec_false fact50) (dec_false fact52) (dec_false fact54) (dec_false fact56) (dec_false fact58) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact84) (dec_false fact86) (dec_true fact88) (dec_false fact216) (dec_false fact91) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_true fact222) (dec_true fact224) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact119, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_true fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_true fact245) (dec_true fact246) (dec_false fact247)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact248, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact249, fact250, fact251, fact252, fact254, fact256, fact258, fact259, fact261, fact263, fact265, fact267, fact269, fact271, fact273, fact275, fact277, fact278, fact279, fact281, fact283, fact285, fact287⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact254) (dec_false fact256) (dec_false fact258) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_false fact265) (dec_true fact267) (dec_false fact269) (dec_true fact271) (dec_true fact273) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact281) (dec_true fact283) (dec_true fact285) (dec_false fact287)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact289, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact290, fact291, fact292, fact293, fact253, fact255, fact257, fact294, fact260, fact262, fact264, fact266, fact268, fact270, fact272, fact274, fact276, fact295, fact296, fact280, fact282, fact284, fact286⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact253) (dec_false fact255) (dec_false fact257) (dec_false fact294) (dec_false fact260) (dec_false fact262) (dec_false fact264) (dec_true fact266) (dec_false fact268) (dec_true fact270) (dec_true fact272) (dec_false fact274) (dec_false fact276) (dec_false fact295) (dec_false fact296) (dec_false fact280) (dec_true fact282) (dec_true fact284) (dec_false fact286)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact288, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact297, fact298, fact299, fact300, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact310, fact314, fact316, fact318, fact320, fact322, fact323, fact324, fact326, fact328, fact330, fact331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact310) (dec_false fact314) (dec_true fact316) (dec_true fact318) (dec_false fact320) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_false fact326) (dec_true fact328) (dec_true fact330) (dec_false fact331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact333, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact334) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_true fact345) (dec_false fact346) (dec_true fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_true fact354) (dec_true fact355) (dec_false fact356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact357, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact371, fact373, fact379, fact380, fact383, fact387, fact388, fact390, fact393, fact395, fact398, fact402, fact405, fact408, fact409, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact371) (dec_false fact373) (dec_false fact379) (dec_false fact380) (dec_false fact383) (dec_false fact387) (dec_false fact388) (dec_false fact390) (dec_true fact393) (dec_false fact395) (dec_false fact398) (dec_false fact402) (dec_false fact405) (dec_true fact408) (dec_true fact409) (dec_false fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact412, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact413, fact414, fact415, fact416, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_true fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_true fact429) (dec_false fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_true fact434) (dec_true fact435) (dec_false fact436)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact437, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457, fact458, fact459, fact460⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_true fact453) (dec_false fact454) (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_true fact458) (dec_true fact459) (dec_false fact460)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact461, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact462) (dec_true fact463) (dec_false fact464) (dec_false fact465) (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_true fact482) (dec_true fact483) (dec_false fact484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact485, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact486, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507, fact508, fact509⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact486) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_false fact509)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact510, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact511, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact511) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_true fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_true fact535) (dec_true fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact538, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact539, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact539) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_true fact552) (dec_false fact553) (dec_false fact554) (dec_true fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact563, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact172, fact171, fact175, fact170, fact178, fact180, fact182, fact567, fact568, fact572, fact571, fact573, fact576, fact570, fact577, fact192, fact578, fact198, fact580, fact201, fact574, fact581, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact172) (dec_true fact171) (dec_true fact175) (dec_true fact170) (dec_true fact178) (dec_true fact180) (dec_true fact182) (dec_false fact567) (dec_false fact568) (dec_false fact572) (dec_false fact571) (dec_false fact573) (dec_false fact576) (dec_false fact570) (dec_false fact577) (dec_true fact192) (dec_false fact578) (dec_false fact198) (dec_false fact580) (dec_true fact201) (dec_true fact574) (dec_true fact581) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact210, realises461⟩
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
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact706, Shared00.fact868, Shared00.fact846, Shared00.fact873, Shared00.fact836, Shared00.fact874, Shared00.fact860, fact707, Shared00.fact854, fact687, fact689, Shared00.fact835, Shared00.fact828, Shared00.fact847, Shared00.fact832, fact695, Shared00.fact849, Shared00.fact875, Shared00.fact838, fact700, Shared00.fact840, Shared00.fact859, Shared00.fact824⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact706) (dec_false Shared00.fact868) (dec_false Shared00.fact846) (dec_false Shared00.fact873) (dec_false Shared00.fact836) (dec_false Shared00.fact874) (dec_false Shared00.fact860) (dec_true fact707) (dec_true Shared00.fact854) (dec_true fact687) (dec_true fact689) (dec_true Shared00.fact835) (dec_false Shared00.fact828) (dec_true Shared00.fact847) (dec_true Shared00.fact832) (dec_true fact695) (dec_false Shared00.fact849) (dec_false Shared00.fact875) (dec_false Shared00.fact838) (dec_true fact700) (dec_true Shared00.fact840) (dec_true Shared00.fact859) (dec_false Shared00.fact824)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact863, realises477⟩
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
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact758, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact758) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_true fact778) (dec_true fact779) (dec_true fact780) (dec_false fact781)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact782, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact783, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact783) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_true fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_true fact804) (dec_true fact805) (dec_false fact806)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact807, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_true fact830)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact831, realises501⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact832, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact832) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_false fact846) (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_true fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact857, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact858, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact858) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact883, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact884, fact885, fact886, fact887, fact888, fact890, fact889, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_true fact890) (dec_true fact889) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact907, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact908, fact910, fact911, fact912, fact914, fact917, fact916, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact908) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact914) (dec_true fact917) (dec_true fact916) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_true fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact937, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact938, fact939, fact940, fact941, fact942, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_true fact942) (dec_true fact944) (dec_true fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_true fact951) (dec_true fact952) (dec_false fact953) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_true fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact963, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact43, fact42, fact66, fact964, fact913, fact943, fact915, fact61, fact63, fact74, fact76, fact83, fact80, fact82, fact73, fact954, fact96, fact72, fact100, fact105, fact110, fact113, fact935⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact43) (dec_true fact42) (dec_true fact66) (dec_true fact964) (dec_true fact913) (dec_true fact943) (dec_true fact915) (dec_false fact61) (dec_false fact63) (dec_false fact74) (dec_false fact76) (dec_true fact83) (dec_true fact80) (dec_true fact82) (dec_false fact73) (dec_true fact954) (dec_false fact96) (dec_false fact72) (dec_false fact100) (dec_false fact105) (dec_false fact110) (dec_false fact113) (dec_true fact935)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact118, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_true fact985) (dec_true fact986) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact989, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact990, fact991, fact992, fact993, fact994, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_true fact996) (dec_true fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_true fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1014, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1015, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1015) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_true fact1038) (dec_true fact1039) (dec_true fact1040)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1041, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1042, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1042) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_true fact1064) (dec_true fact1065) (dec_true fact1066)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1067, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1068, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1068) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_true fact1090) (dec_true fact1091)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1092, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1093, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1093) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_true fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_true fact1114) (dec_true fact1115) (dec_true fact1116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1117, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1118, fact1119, fact1120, fact1121, fact1122, fact1124, fact1123, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_true fact1124) (dec_true fact1123) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_false fact1137) (dec_true fact1138) (dec_true fact1139) (dec_true fact1140)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1141, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_true fact1146) (dec_true fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_true fact1162) (dec_true fact1163) (dec_true fact1164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1165, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared02.fact161, Shared02.fact160, Shared02.fact176, Shared02.fact180, Shared02.fact173, fact13, Shared02.fact178, Shared02.fact157, Shared02.fact177, Shared02.fact156, Shared02.fact162, Shared02.fact170, Shared02.fact166, Shared02.fact169, Shared02.fact155, Shared02.fact163, Shared02.fact174, Shared02.fact181, Shared02.fact175, Shared02.fact172, fact221, fact223, Shared02.fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared02.fact161) (dec_true Shared02.fact160) (dec_false Shared02.fact176) (dec_false Shared02.fact180) (dec_true Shared02.fact173) (dec_true fact13) (dec_true Shared02.fact178) (dec_false Shared02.fact157) (dec_false Shared02.fact177) (dec_false Shared02.fact156) (dec_false Shared02.fact162) (dec_true Shared02.fact170) (dec_false Shared02.fact166) (dec_true Shared02.fact169) (dec_false Shared02.fact155) (dec_false Shared02.fact163) (dec_false Shared02.fact174) (dec_false Shared02.fact181) (dec_false Shared02.fact175) (dec_false Shared02.fact172) (dec_true fact221) (dec_true fact223) (dec_true Shared02.fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared02.fact179, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1166, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1166) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_true fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_false fact1177) (dec_true fact1178) (dec_false fact1179) (dec_true fact1180) (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1190, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1191, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1191) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_true fact1205) (dec_true fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_true fact1212) (dec_true fact1213) (dec_true fact1214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1215, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1216, fact1217, fact1218, fact1219, fact1220, fact1223, fact1224, fact1225, fact1227, fact1229, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_true fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1227) (dec_false fact1229) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_true fact1241) (dec_true fact1242) (dec_true fact1244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1245, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1246, fact1247, fact1248, fact1249, fact301, fact1222, fact1221, fact1250, fact1226, fact1228, fact1230, fact309, fact313, fact315, fact317, fact319, fact321, fact1251, fact1252, fact325, fact327, fact329, fact1243⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_true fact301) (dec_true fact1222) (dec_true fact1221) (dec_false fact1250) (dec_false fact1226) (dec_false fact1228) (dec_false fact1230) (dec_true fact309) (dec_false fact313) (dec_true fact315) (dec_true fact317) (dec_false fact319) (dec_false fact321) (dec_false fact1251) (dec_false fact1252) (dec_false fact325) (dec_true fact327) (dec_true fact329) (dec_true fact1243)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact332, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_true fact1275)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1276, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_true fact1298) (dec_true fact1299)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1300, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_true fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1322) (dec_true fact1323)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1324, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_true fact1346) (dec_true fact1347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1348, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact360, fact359, fact391, fact358, fact417, fact995, fact381, fact370, fact372, fact378, fact377, fact382, fact386, fact376, fact389, fact392, fact394, fact397, fact401, fact404, fact407, fact406, fact987⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact360) (dec_true fact359) (dec_true fact391) (dec_true fact358) (dec_true fact417) (dec_true fact995) (dec_true fact381) (dec_false fact370) (dec_false fact372) (dec_false fact378) (dec_false fact377) (dec_false fact382) (dec_false fact386) (dec_false fact376) (dec_false fact389) (dec_true fact392) (dec_false fact394) (dec_false fact397) (dec_false fact401) (dec_false fact404) (dec_true fact407) (dec_true fact406) (dec_true fact987)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact411, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1349, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1349) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_true fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1373, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1374, fact1375, fact1377, fact1381, fact1382, fact1376, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1374) (dec_false fact1375) (dec_false fact1377) (dec_false fact1381) (dec_true fact1382) (dec_false fact1376) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_true fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_true fact1399) (dec_true fact1400) (dec_true fact1401)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1402, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1403, fact1415, fact1417, fact1420, fact1421, fact1416, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1403) (dec_false fact1415) (dec_false fact1417) (dec_false fact1420) (dec_true fact1421) (dec_false fact1416) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1440, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1441, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1441) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1465, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1466, fact1471, fact1479, fact1477, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1494, fact1495, fact1496, fact1472, fact1497, fact1498⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1466) (dec_false fact1471) (dec_false fact1479) (dec_false fact1477) (dec_true fact1480) (dec_true fact1481) (dec_true fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1472) (dec_true fact1497) (dec_true fact1498)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1499, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1500, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1500) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516) (dec_false fact1517) (dec_false fact1518) (dec_false fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522) (dec_true fact1523)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1524, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1525, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1525) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541) (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1549, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_true fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_false fact1566) (dec_false fact1567) (dec_false fact1568) (dec_true fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1573, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_false fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_false fact1590) (dec_false fact1591) (dec_false fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1597, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact983, Shared01.fact985, Shared01.fact979, Shared01.fact986, fact1598, fact1599, fact1600, Shared01.fact967, fact1601, Shared01.fact968, Shared01.fact969, Shared01.fact975, Shared01.fact973, Shared01.fact980, Shared01.fact974, Shared01.fact972, Shared01.fact981, Shared01.fact987, Shared01.fact977, Shared01.fact976, Shared01.fact978, Shared01.fact982, fact1602⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact983) (dec_false Shared01.fact985) (dec_false Shared01.fact979) (dec_false Shared01.fact986) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_false Shared01.fact967) (dec_true fact1601) (dec_true Shared01.fact968) (dec_true Shared01.fact969) (dec_true Shared01.fact975) (dec_false Shared01.fact973) (dec_true Shared01.fact980) (dec_true Shared01.fact974) (dec_true Shared01.fact972) (dec_false Shared01.fact981) (dec_false Shared01.fact987) (dec_false Shared01.fact977) (dec_true Shared01.fact976) (dec_true Shared01.fact978) (dec_true Shared01.fact982) (dec_true fact1602)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact984, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact128, Shared03.fact130, Shared03.fact118, Shared03.fact131, Shared03.fact112, Shared03.fact132, Shared03.fact125, Shared03.fact97, Shared03.fact123, Shared03.fact98, Shared03.fact102, Shared03.fact110, Shared03.fact106, Shared03.fact109, Shared03.fact107, Shared03.fact103, Shared03.fact119, Shared03.fact117, Shared03.fact113, Shared03.fact111, Shared03.fact114, Shared03.fact124, Shared03.fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact128) (dec_false Shared03.fact130) (dec_false Shared03.fact118) (dec_false Shared03.fact131) (dec_true Shared03.fact112) (dec_true Shared03.fact132) (dec_true Shared03.fact125) (dec_true Shared03.fact97) (dec_true Shared03.fact123) (dec_true Shared03.fact98) (dec_true Shared03.fact102) (dec_true Shared03.fact110) (dec_false Shared03.fact106) (dec_true Shared03.fact109) (dec_true Shared03.fact107) (dec_true Shared03.fact103) (dec_false Shared03.fact119) (dec_false Shared03.fact117) (dec_false Shared03.fact113) (dec_true Shared03.fact111) (dec_true Shared03.fact114) (dec_true Shared03.fact124) (dec_true Shared03.fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact127, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1603, fact1604, fact1606, fact1610, fact1611, fact1605, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1603) (dec_false fact1604) (dec_false fact1606) (dec_false fact1610) (dec_true fact1611) (dec_false fact1605) (dec_false fact1612) (dec_false fact1613) (dec_false fact1614) (dec_false fact1615) (dec_false fact1616) (dec_true fact1617) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1625) (dec_false fact1626) (dec_true fact1627) (dec_true fact1628) (dec_true fact1629) (dec_true fact1630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1631, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1632, fact1644, fact1646, fact1649, fact1650, fact1645, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1632) (dec_false fact1644) (dec_false fact1646) (dec_false fact1649) (dec_true fact1650) (dec_false fact1645) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_false fact1654) (dec_false fact1655) (dec_true fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_false fact1661) (dec_false fact1663) (dec_false fact1664) (dec_true fact1665) (dec_true fact1666) (dec_true fact1667) (dec_true fact1668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1669, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1670, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1670) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_false fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_false fact1687) (dec_false fact1688) (dec_false fact1689) (dec_true fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1694, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714, fact1715, fact1716, fact1717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710) (dec_false fact1711) (dec_false fact1712) (dec_false fact1713) (dec_true fact1714) (dec_true fact1715) (dec_true fact1716) (dec_true fact1717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1718, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
