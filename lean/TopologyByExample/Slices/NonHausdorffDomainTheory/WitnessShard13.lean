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
import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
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
Generated witness proof shard 13 for explicit study spaces.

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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp7 := (TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp8 := (TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))
private noncomputable abbrev sp10 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp12 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp14 := (TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp21 := (TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))
private noncomputable abbrev sp23 := (TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp24 := (TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := ((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))
private noncomputable abbrev sp28 := (TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp29 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))
private noncomputable abbrev sp30 := TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))
private noncomputable abbrev sp31 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp33 := (Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp34 := (Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp35 := (TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp36 := (TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp37 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp39 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp40 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))
private noncomputable abbrev sp42 := (TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp43 := (TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp44 := (TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)
private noncomputable abbrev sp45 := (TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp46 := (TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp47 := TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))
private noncomputable abbrev sp48 := (TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp49 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp54 := TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)
private noncomputable abbrev sp55 := TopologyByExample.OpenExtension (TopologyByExample.Telophase)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (TopologyByExample.Tangora)
private noncomputable abbrev sp57 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)
private noncomputable abbrev sp58 := (CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp59 := (TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)
private noncomputable abbrev sp60 := (TopologyByExample.ErdosSpace) × (Prop)
private noncomputable abbrev sp61 := (ℚ) ⊕ (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp62 := (TopologyByExample.Tangora) × (Prop)
private noncomputable abbrev sp63 := (TopologyByExample.Telophase) × (ℚ)
private theorem fact0 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic66 _ _ _ Shared02.fact753 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp52)))
private theorem fact1 : ¬(T1Space (sp41)) :=
  propLogic66 _ _ _ Shared02.fact756 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp52)))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic66 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact3 : ¬(T2Space (sp41)) :=
  propLogic66 _ _ _ Shared02.fact758 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp52)))
private theorem fact4 : TopologyByExample.DSpace (sp41) :=
  propLogic65 _ _ _ Shared02.fact803 Shared02.fact746 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp41) :=
  propLogic65 _ _ _ Shared02.fact820 Shared02.fact759 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp52)))
private theorem fact6 : TopologyByExample.SoberSpace (sp41) :=
  propLogic65 _ _ _ Shared02.fact799 Shared02.fact751 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp52)))
private theorem fact7 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h17 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h18 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact892 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact8 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic66 _ _ _ fact7 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp52)))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h23 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h24 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic80 _ _ _ _ _ Shared01.fact900 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact10 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic66 _ _ _ fact9 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp52)))
private theorem fact11 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h29 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h30 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact894 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact12 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic66 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact13 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h35 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h36 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact893 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact14 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic66 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp52)))
private theorem fact15 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic67 _ _ _ Shared02.fact800 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact16 : ¬(CompactSpace (sp41)) :=
  propLogic67 _ _ _ Shared02.fact808 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact17 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic67 _ _ _ Shared02.fact603 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp52)))
private theorem fact18 : ¬(PrespectralSpace (sp52)) :=
  have _h47 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h48 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact719 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact19 : ¬(PrespectralSpace (sp41)) :=
  propLogic66 _ _ _ fact18 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp52)))
private theorem fact20 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic66 _ _ _ Shared02.fact741 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp52)))
private theorem fact21 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h55 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h56 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact993 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact22 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic66 _ _ _ fact21 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp52)))
private theorem fact23 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h61 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h62 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact904 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact24 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic66 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp52)))
private theorem fact25 : ¬(Finite (sp52)) :=
  have _h67 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h68 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact747 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact26 : ¬(Finite (sp41)) :=
  propLogic66 _ _ _ fact25 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp52)))
private theorem fact27 : ¬(Countable (sp41)) :=
  propLogic66 _ _ _ Shared02.fact743 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact28 : ¬(FirstCountableTopology (sp52)) :=
  have _h75 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic31 _ _ Shared01.fact891 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact29 : ¬(FirstCountableTopology (sp41)) :=
  propLogic66 _ _ _ fact28 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact30 : ¬(SecondCountableTopology (sp52)) :=
  have _h80 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic31 _ _ Shared01.fact901 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact31 : ¬(SecondCountableTopology (sp41)) :=
  propLogic66 _ _ _ fact30 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp52)))
private theorem fact32 : ¬(BaireSpace (sp41)) :=
  propLogic67 _ _ _ Shared02.fact604 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp52)))
private theorem fact33 : T0Space (sp41) :=
  propLogic65 _ _ _ Shared02.fact632 Shared02.fact754 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp52)))
private theorem fact34 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic55 _ _ _ Shared02.fact753 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact35 : ¬(T1Space (sp21)) :=
  propLogic55 _ _ _ Shared02.fact756 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic55 _ _ _ Shared02.fact749 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact37 : ¬(T2Space (sp21)) :=
  propLogic55 _ _ _ Shared02.fact758 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact38 : ¬(TopologyByExample.DSpace (sp21)) :=
  propLogic54 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact39 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic54 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact40 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic54 _ _ _ Shared02.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact41 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic55 _ _ _ fact7 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact42 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic55 _ _ _ fact9 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact43 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic55 _ _ _ fact11 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact44 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic55 _ _ _ fact13 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact45 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic26 _ _ _ Shared02.fact989 Shared01.fact586 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact46 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic63 _ _ _ Shared01.fact743 fact45 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact47 : ¬(CompactSpace (sp21)) :=
  propLogic54 _ _ _ Shared01.fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact48 : LocallyCompactSpace (sp52) :=
  propLogic26 _ _ _ Shared02.fact988 Shared02.fact737 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact49 : LocallyCompactSpace (sp21) :=
  propLogic63 _ _ _ Shared01.fact742 fact48 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact50 : ¬(PrespectralSpace (sp21)) :=
  propLogic55 _ _ _ fact18 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact51 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic55 _ _ _ Shared02.fact741 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact52 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic55 _ _ _ fact21 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact53 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic55 _ _ _ fact23 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact54 : ¬(Finite (sp21)) :=
  propLogic55 _ _ _ fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact55 : ¬(Countable (sp21)) :=
  propLogic55 _ _ _ Shared02.fact743 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact56 : ¬(FirstCountableTopology (sp21)) :=
  propLogic55 _ _ _ fact28 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact57 : ¬(SecondCountableTopology (sp21)) :=
  propLogic55 _ _ _ fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact58 : ¬(BaireSpace (sp21)) :=
  propLogic54 _ _ _ Shared01.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact59 : T0Space (sp21) :=
  propLogic63 _ _ _ Shared02.fact348 Shared02.fact754 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (sp52)))
private theorem fact60 : ¬(TopologyByExample.TDSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact619 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact61 : ¬(T1Space (sp23)) :=
  propLogic66 _ _ _ Shared00.fact622 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact62 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact611 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact63 : ¬(T2Space (sp23)) :=
  propLogic66 _ _ _ Shared00.fact624 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact64 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact606 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact65 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact625 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact66 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact618 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact67 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic66 _ _ _ Shared00.fact595 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact68 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact614 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact69 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact596 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact70 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact599 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic65 _ _ _ Shared02.fact989 Shared00.fact604 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact72 : CompactSpace (sp23) :=
  propLogic65 _ _ _ Shared02.fact987 Shared00.fact602 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact73 : LocallyCompactSpace (sp23) :=
  propLogic65 _ _ _ Shared02.fact988 Shared00.fact612 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact74 : ¬(PrespectralSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact75 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact76 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic67 _ _ _ Shared02.fact993 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact77 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact628 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact78 : ¬(Finite (sp23)) :=
  propLogic66 _ _ _ Shared00.fact608 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact79 : ¬(Countable (sp23)) :=
  propLogic66 _ _ _ Shared00.fact605 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact80 : ¬(FirstCountableTopology (sp23)) :=
  propLogic66 _ _ _ Shared00.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact81 : ¬(SecondCountableTopology (sp23)) :=
  propLogic66 _ _ _ Shared00.fact615 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact82 : ¬(BaireSpace (sp23)) :=
  propLogic66 _ _ _ Shared00.fact598 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact83 : T0Space (sp23) :=
  propLogic65 _ _ _ Shared02.fact730 Shared00.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp45)))
private theorem fact84 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact85 : ¬(T1Space (sp32)) :=
  propLogic66 _ _ _ Shared00.fact556 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact547 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact87 : ¬(T2Space (sp32)) :=
  propLogic66 _ _ _ Shared00.fact558 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact88 : TopologyByExample.DSpace (sp32) :=
  propLogic65 _ _ _ Shared02.fact708 Shared00.fact540 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact89 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact559 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact90 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact552 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact91 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic66 _ _ _ Shared00.fact528 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact92 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact549 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact93 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact529 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact94 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact531 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact95 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic65 _ _ _ Shared02.fact989 Shared00.fact536 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact96 : CompactSpace (sp32) :=
  propLogic65 _ _ _ Shared02.fact987 Shared00.fact534 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact97 : LocallyCompactSpace (sp32) :=
  propLogic65 _ _ _ Shared02.fact988 Shared00.fact548 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact98 : ¬(PrespectralSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact99 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact100 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact993 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact101 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact562 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact102 : ¬(Finite (sp32)) :=
  propLogic66 _ _ _ Shared00.fact544 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact103 : ¬(Countable (sp32)) :=
  propLogic66 _ _ _ Shared00.fact538 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact104 : ¬(FirstCountableTopology (sp32)) :=
  propLogic66 _ _ _ Shared00.fact545 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact105 : ¬(SecondCountableTopology (sp32)) :=
  propLogic66 _ _ _ Shared00.fact551 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact106 : ¬(BaireSpace (sp32)) :=
  propLogic66 _ _ _ Shared00.fact530 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact107 : T0Space (sp32) :=
  propLogic65 _ _ _ Shared02.fact730 Shared00.fact554 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp58)))
private theorem fact108 : TopologyByExample.TDSpace (sp14) :=
  propLogic65 _ _ _ Shared00.fact990 Shared03.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact109 : ¬(T1Space (sp14)) :=
  propLogic66 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact111 : ¬(T2Space (sp14)) :=
  propLogic66 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact112 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact113 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact114 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact115 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic66 _ _ _ Shared03.fact487 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact116 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact515 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact117 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact118 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact119 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic65 _ _ _ Shared00.fact1004 Shared03.fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact120 : ¬(CompactSpace (sp14)) :=
  propLogic67 _ _ _ Shared00.fact997 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact121 : LocallyCompactSpace (sp14) :=
  propLogic65 _ _ _ Shared00.fact1002 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact122 : PrespectralSpace (sp14) :=
  propLogic65 _ _ _ Shared00.fact1003 Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact123 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact124 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact514 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact125 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact531 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact126 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared03.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact127 : ¬(Countable (sp14)) :=
  propLogic66 _ _ _ Shared03.fact503 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact128 : ¬(FirstCountableTopology (sp14)) :=
  propLogic67 _ _ _ Shared00.fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact129 : ¬(SecondCountableTopology (sp14)) :=
  propLogic67 _ _ _ Shared00.fact1010 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact130 : ¬(BaireSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact131 : T0Space (sp14) :=
  propLogic65 _ _ _ Shared00.fact1012 Shared03.fact525 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact132 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic67 _ _ _ Shared02.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact133 : ¬(T1Space (sp12)) :=
  propLogic66 _ _ _ Shared03.fact527 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact134 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact511 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact135 : ¬(T2Space (sp12)) :=
  propLogic66 _ _ _ Shared03.fact529 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact136 : ¬(TopologyByExample.DSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact505 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact137 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact138 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact139 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic66 _ _ _ Shared03.fact487 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact140 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact515 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact141 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact142 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact143 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic65 _ _ _ Shared01.fact586 Shared03.fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact144 : CompactSpace (sp12) :=
  propLogic65 _ _ _ Shared01.fact583 Shared03.fact495 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact145 : LocallyCompactSpace (sp12) :=
  propLogic65 _ _ _ Shared02.fact737 Shared03.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact146 : PrespectralSpace (sp12) :=
  propLogic65 _ _ _ Shared02.fact736 Shared03.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact147 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact148 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact514 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact149 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact531 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact150 : ¬(Finite (sp12)) :=
  propLogic66 _ _ _ Shared03.fact507 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact151 : ¬(Countable (sp12)) :=
  propLogic66 _ _ _ Shared03.fact503 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact152 : ¬(FirstCountableTopology (sp12)) :=
  propLogic67 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact153 : ¬(SecondCountableTopology (sp12)) :=
  propLogic67 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact154 : ¬(BaireSpace (sp12)) :=
  propLogic66 _ _ _ Shared03.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact155 : T0Space (sp12) :=
  propLogic65 _ _ _ Shared02.fact744 Shared03.fact525 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact156 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic67 _ _ _ Shared02.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(T1Space (sp24)) :=
  propLogic67 _ _ _ Shared02.fact755 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact158 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact543 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(T2Space (sp24)) :=
  propLogic66 _ _ _ Shared02.fact552 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : TopologyByExample.DSpace (sp24) :=
  propLogic65 _ _ _ Shared02.fact745 Shared02.fact540 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact553 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact548 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic66 _ _ _ Shared02.fact530 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact546 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact531 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact533 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic65 _ _ _ Shared01.fact586 Shared02.fact538 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : CompactSpace (sp24) :=
  propLogic65 _ _ _ Shared01.fact583 Shared02.fact536 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : LocallyCompactSpace (sp24) :=
  propLogic65 _ _ _ Shared02.fact737 Shared02.fact544 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : PrespectralSpace (sp24) :=
  propLogic65 _ _ _ Shared02.fact736 Shared02.fact537 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact534 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact545 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact554 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(Finite (sp24)) :=
  propLogic66 _ _ _ Shared02.fact541 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : ¬(Countable (sp24)) :=
  propLogic66 _ _ _ Shared02.fact539 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(FirstCountableTopology (sp24)) :=
  propLogic67 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : ¬(SecondCountableTopology (sp24)) :=
  propLogic67 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(BaireSpace (sp24)) :=
  propLogic66 _ _ _ Shared02.fact532 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : T0Space (sp24) :=
  propLogic65 _ _ _ Shared02.fact744 Shared02.fact550 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic55 _ _ _ Shared02.fact752 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact181 : ¬(T1Space (sp61)) :=
  propLogic55 _ _ _ Shared02.fact755 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact182 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic55 _ _ _ Shared02.fact748 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact183 : ¬(T2Space (sp61)) :=
  propLogic55 _ _ _ Shared02.fact757 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact184 : TopologyByExample.DSpace (sp61) :=
  propLogic63 _ _ _ Shared02.fact803 Shared02.fact745 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact185 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic63 _ _ _ Shared02.fact820 Shared02.fact739 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact186 : TopologyByExample.SoberSpace (sp61) :=
  propLogic63 _ _ _ Shared02.fact799 Shared02.fact738 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact187 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic54 _ _ _ Shared02.fact786 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact188 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact812 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact189 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact789 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact190 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact788 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact191 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact800 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact192 : ¬(CompactSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact808 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact193 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact603 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact194 : ¬(PrespectralSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact797 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact195 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic63 _ _ _ Shared02.fact794 Shared01.fact896 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact196 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact809 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact197 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact904 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact198 : ¬(Finite (sp61)) :=
  propLogic54 _ _ _ Shared01.fact882 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact199 : ¬(Countable (sp61)) :=
  propLogic55 _ _ _ Shared02.fact742 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact200 : ¬(FirstCountableTopology (sp61)) :=
  propLogic55 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact201 : ¬(SecondCountableTopology (sp61)) :=
  propLogic55 _ _ _ Shared01.fact901 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact202 : ¬(BaireSpace (sp61)) :=
  propLogic54 _ _ _ Shared02.fact604 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact203 : T0Space (sp61) :=
  propLogic63 _ _ _ Shared02.fact632 Shared02.fact744 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact204 : T0Space Prop := inferInstance
private theorem fact205 : Finite Prop := inferInstance
private theorem fact206 : AlexandrovDiscrete Prop :=
  propLogic3 _ _ fact205 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
private theorem fact207 : TopologyByExample.TDSpace Prop :=
  propLogic5 _ _ _ fact204 fact206 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
private theorem fact208 : TopologyByExample.TDSpace (sp59) :=
  propLogic26 _ _ _ Shared03.fact183 fact207 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact209 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
private theorem fact210 : ¬(T1Space (sp59)) :=
  have _h434 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h435 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact209 («conditional_rule.product-t1» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact211 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
private theorem fact212 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
private theorem fact213 : ¬(TopologyByExample.KCSpace (sp59)) :=
  have _h442 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h443 : Nonempty Prop := inferInstance
  propLogic59 _ _ _ fact212 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact214 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
private theorem fact215 : ¬(T2Space (sp59)) :=
  have _h448 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h449 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact214 («conditional_rule.product-t2» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact216 : TopologyByExample.SoberSpace Prop :=
  propLogic18 _ _ _ fact205 fact204 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
private theorem fact217 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic4 _ _ fact216 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
private theorem fact218 : TopologyByExample.DSpace Prop :=
  propLogic11 _ _ _ fact204 fact217 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
private theorem fact219 : TopologyByExample.DSpace (sp59) :=
  propLogic26 _ _ _ Shared03.fact203 fact218 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact220 : TopologyByExample.WellFilteredSpace (sp59) :=
  have _h460 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h461 : Nonempty Prop := inferInstance
  propLogic118 _ _ _ _ _ Shared03.fact213 fact205 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact221 : TopologyByExample.SoberSpace (sp59) :=
  propLogic26 _ _ _ Shared03.fact198 fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact222 : ¬(AlexandrovDiscrete (sp59)) :=
  have _h466 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h467 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact180 («conditional_rule.product-alexandrov» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact223 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  have _h470 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h471 : Nonempty Prop := inferInstance
  propLogic60 _ _ _ _ _ Shared03.fact208 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact224 : ¬(TopologyByExample.BSpace (sp59)) :=
  have _h474 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h475 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact185 («conditional_rule.product-b-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact225 : ¬(TopologyByExample.CSpace (sp59)) :=
  have _h478 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h479 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact184 («conditional_rule.product-c-space» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact226 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  have _h482 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h483 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact199 («conditional_rule.product-core-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact227 : ¬(CompactSpace (sp59)) :=
  have _h486 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h487 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact192 («conditional_rule.product-compact» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact228 : ¬(LocallyCompactSpace (sp59)) :=
  have _h490 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h491 : Nonempty Prop := inferInstance
  propLogic97 _ _ _ Shared03.fact196 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact229 : ¬(PrespectralSpace (sp59)) :=
  have _h494 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h495 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact197 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact230 : TopologyByExample.CoherentSpace (sp59) :=
  have _h498 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h499 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ Shared03.fact189 fact205 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact231 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  have _h502 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h503 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact207 («conditional_rule.product-noetherian» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact232 : ¬(ZeroDimensionalSpace (sp59)) :=
  have _h506 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h507 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact214 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact233 : ¬(Finite (sp59)) :=
  have _h510 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h511 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact205 («conditional_rule.product-finite» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact234 : ¬(Countable (sp59)) :=
  have _h514 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h515 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact202 («conditional_rule.product-countable» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact235 : ¬(FirstCountableTopology (sp59)) :=
  have _h518 : Nonempty Prop := inferInstance
  propLogic31 _ _ Shared03.fact206 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact236 : ¬(SecondCountableTopology (sp59)) :=
  have _h521 : Nonempty Prop := inferInstance
  propLogic31 _ _ Shared03.fact209 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact237 : ¬(BaireSpace (sp59)) :=
  have _h524 : Nonempty TopologyByExample.MisraSparse.EnumeratedLimit := inferInstance
  have _h525 : Nonempty Prop := inferInstance
  propLogic82 _ _ _ _ _ _ _ Shared03.fact187 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact238 : T0Space (sp59) :=
  propLogic26 _ _ _ Shared03.fact210 fact204 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.MisraSparse.EnumeratedLimit)) (Y := (Prop)))
private theorem fact239 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic54 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact240 : ¬(T1Space (sp16)) :=
  propLogic54 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact241 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic54 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact242 : ¬(T2Space (sp16)) :=
  propLogic54 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact243 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
private theorem fact244 : T1Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
private theorem fact245 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact246 : TopologyByExample.DSpace (sp43) :=
  propLogic26 _ _ _ fact245 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact247 : TopologyByExample.DSpace (sp16) :=
  propLogic63 _ _ _ Shared03.fact356 fact246 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact248 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
private theorem fact249 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
private theorem fact250 : T25Space TopologyByExample.Tangora :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
private theorem fact251 : T2Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
private theorem fact252 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
private theorem fact253 : TopologyByExample.SoberSpace (sp43) :=
  propLogic26 _ _ _ fact252 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact254 : TopologyByExample.WellFilteredSpace (sp43) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp43)))
private theorem fact255 : TopologyByExample.WellFilteredSpace (sp16) :=
  propLogic63 _ _ _ Shared03.fact394 fact254 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact256 : TopologyByExample.SoberSpace (sp16) :=
  propLogic63 _ _ _ Shared03.fact393 fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact257 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic54 _ _ _ Shared03.fact725 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact258 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h565 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h566 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic80 _ _ _ _ _ Shared03.fact481 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic55 _ _ _ fact258 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h571 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h572 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact458 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact261 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic55 _ _ _ fact260 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact262 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h577 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h578 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact457 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact263 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic55 _ _ _ fact262 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact264 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
private theorem fact265 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
private theorem fact266 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic17 _ _ _ fact251 fact265 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact267 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact268 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic9 _ _ _ fact252 fact267 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact269 : ¬(TopologyByExample.CoreCompactSpace (sp43)) :=
  have _h591 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h592 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ fact268 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact270 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic55 _ _ _ fact269 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact271 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
private theorem fact272 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
private theorem fact273 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
private theorem fact274 : ¬(CompactSpace (sp43)) :=
  have _h601 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h602 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ fact273 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact275 : ¬(CompactSpace (sp16)) :=
  propLogic55 _ _ _ fact274 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact276 : ¬(LocallyCompactSpace (sp43)) :=
  have _h607 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h608 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic97 _ _ _ fact267 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact277 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic55 _ _ _ fact276 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact278 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact251 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
private theorem fact279 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact265 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
private theorem fact280 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact279 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
private theorem fact281 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic2 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact282 : ¬(PrespectralSpace (sp43)) :=
  have _h621 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h622 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ fact281 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact283 : ¬(PrespectralSpace (sp16)) :=
  propLogic55 _ _ _ fact282 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact284 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h627 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h628 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact424 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact285 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic55 _ _ _ fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h633 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact513 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact287 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic55 _ _ _ fact286 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact288 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic54 _ _ _ Shared03.fact770 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact289 : ¬(Finite (sp16)) :=
  propLogic54 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact290 : ¬(Countable (sp43)) :=
  have _h643 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h644 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact502 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact291 : ¬(Countable (sp16)) :=
  propLogic55 _ _ _ fact290 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact292 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
private theorem fact293 : FirstCountableTopology (sp43) :=
  propLogic26 _ _ _ fact292 Shared03.fact476 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact294 : FirstCountableTopology (sp16) :=
  propLogic63 _ _ _ Shared03.fact478 fact293 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact295 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
private theorem fact296 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic77 _ _ fact295 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact297 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
private theorem fact298 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
private theorem fact299 : ¬(SecondCountableTopology (sp43)) :=
  have _h659 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic31 _ _ fact298 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact300 : ¬(SecondCountableTopology (sp16)) :=
  propLogic55 _ _ _ fact299 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact301 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
private theorem fact302 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h665 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
private theorem fact303 : ¬(BaireSpace (sp43)) :=
  have _h667 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h668 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic82 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact304 : ¬(BaireSpace (sp16)) :=
  propLogic55 _ _ _ fact303 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact305 : T0Space TopologyByExample.Tangora :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
private theorem fact306 : T0Space (sp43) :=
  propLogic26 _ _ _ fact305 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact307 : T0Space (sp16) :=
  propLogic63 _ _ _ Shared03.fact387 fact306 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp43)))
private theorem fact308 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact309 : TopologyByExample.TDSpace (sp36) :=
  propLogic26 _ _ _ fact308 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact310 : ¬(T1Space (sp36)) :=
  have _h682 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact697 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h686 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h687 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic59 _ _ _ Shared00.fact159 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact312 : ¬(T2Space (sp36)) :=
  have _h690 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h691 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact166 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact313 : TopologyByExample.DSpace (sp36) :=
  propLogic26 _ _ _ fact245 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact314 : TopologyByExample.SoberSpace (sp36) :=
  propLogic26 _ _ _ fact252 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact315 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic4 _ _ fact314 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp36)))
private theorem fact316 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
private theorem fact317 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
private theorem fact318 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp36)) :=
  have _h704 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h705 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact318 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact308 fact318 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  have _h710 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h711 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic60 _ _ _ _ _ fact320 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact322 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic10 _ _ _ fact308 fact318 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact323 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact324 : ¬(TopologyByExample.BSpace (sp36)) :=
  have _h718 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h719 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact323 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact325 : ¬(TopologyByExample.CSpace (sp36)) :=
  have _h722 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact322 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact326 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  have _h726 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h727 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact268 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact327 : ¬(CompactSpace (sp36)) :=
  have _h730 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h731 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact273 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact328 : ¬(LocallyCompactSpace (sp36)) :=
  have _h734 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h735 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic97 _ _ _ fact267 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact329 : ¬(PrespectralSpace (sp36)) :=
  have _h738 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact281 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact330 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  have _h742 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h743 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact679 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact331 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  have _h746 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared01.fact521 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact332 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h750 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact169 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact333 : ¬(Finite (sp36)) :=
  have _h754 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic55 _ _ _ Shared00.fact157 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact334 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
private theorem fact335 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic77 _ _ fact334 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
private theorem fact336 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic1 _ _ fact335 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
private theorem fact337 : ¬(Countable (sp36)) :=
  have _h762 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h763 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic54 _ _ _ fact336 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact338 : FirstCountableTopology (sp36) :=
  propLogic26 _ _ _ fact292 Shared02.fact437 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact339 : ¬(SecondCountableTopology (sp36)) :=
  have _h768 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic31 _ _ fact298 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact340 : ¬(BaireSpace (sp36)) :=
  have _h771 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h772 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  propLogic82 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact341 : T0Space (sp36) :=
  propLogic26 _ _ _ fact305 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact342 : TopologyByExample.TDSpace (sp43) :=
  propLogic26 _ _ _ fact308 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact343 : T1Space (sp43) :=
  propLogic26 _ _ _ fact244 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact344 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h781 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h782 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic59 _ _ _ Shared03.fact510 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact345 : ¬(T2Space (sp43)) :=
  have _h785 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h786 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact528 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h789 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h790 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact455 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact347 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h793 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h794 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact453 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact348 : ¬(Finite (sp43)) :=
  have _h797 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h798 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact506 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact349 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic79 _ _ fact239 («conditional_rule.open-extension-t-d» (X := (sp16)))
private theorem fact350 : ¬(T1Space (sp2)) :=
  have h804 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h804
  have _h803 : Nonempty (sp16) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp16)))
private theorem fact351 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have h808 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h808
  have _h807 : Nonempty (sp16) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp16)))
private theorem fact352 : ¬(T2Space (sp2)) :=
  have h812 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h812
  have _h811 : Nonempty (sp16) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp16)))
private theorem fact353 : TopologyByExample.DSpace (sp2) :=
  propLogic69 _ _ fact247 («conditional_rule.open-extension-d-space» (X := (sp16)))
private theorem fact354 : TopologyByExample.WellFilteredSpace (sp2) :=
  propLogic69 _ _ fact255 («conditional_rule.open-extension-well-filtered» (X := (sp16)))
private theorem fact355 : TopologyByExample.SoberSpace (sp2) :=
  propLogic69 _ _ fact256 («conditional_rule.open-extension-sober» (X := (sp16)))
private theorem fact356 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic79 _ _ fact257 («conditional_rule.open-extension-alexandrov» (X := (sp16)))
private theorem fact357 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic79 _ _ fact259 («conditional_rule.open-extension-scott» (X := (sp16)))
private theorem fact358 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic79 _ _ fact261 («conditional_rule.open-extension-b-space» (X := (sp16)))
private theorem fact359 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic79 _ _ fact263 («conditional_rule.open-extension-c-space» (X := (sp16)))
private theorem fact360 : ¬(TopologyByExample.CoreCompactSpace (sp2)) :=
  propLogic79 _ _ fact270 («conditional_rule.open-extension-core-compact» (X := (sp16)))
private theorem fact361 : CompactSpace (sp2) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp16)))
private theorem fact362 : ¬(LocallyCompactSpace (sp2)) :=
  propLogic79 _ _ fact277 («conditional_rule.open-extension-locally-compact» (X := (sp16)))
private theorem fact363 : ¬(PrespectralSpace (sp2)) :=
  propLogic79 _ _ fact283 («conditional_rule.open-extension-compact-open-basis» (X := (sp16)))
private theorem fact364 : ¬(TopologyByExample.CoherentSpace (sp2)) :=
  propLogic79 _ _ fact285 («conditional_rule.open-extension-coherent» (X := (sp16)))
private theorem fact365 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic79 _ _ fact287 («conditional_rule.open-extension-noetherian» (X := (sp16)))
private theorem fact366 : ¬(ZeroDimensionalSpace (sp2)) :=
  have h842 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h842
  have _h841 : Nonempty (sp16) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact367 : ¬(Finite (sp2)) :=
  propLogic79 _ _ fact289 («conditional_rule.open-extension-finite» (X := (sp16)))
private theorem fact368 : ¬(Countable (sp2)) :=
  propLogic79 _ _ fact291 («conditional_rule.open-extension-countable» (X := (sp16)))
private theorem fact369 : FirstCountableTopology (sp2) :=
  propLogic69 _ _ fact294 («conditional_rule.open-extension-first-countable» (X := (sp16)))
private theorem fact370 : ¬(SecondCountableTopology (sp2)) :=
  propLogic79 _ _ fact300 («conditional_rule.open-extension-second-countable» (X := (sp16)))
private theorem fact371 : ¬(BaireSpace (sp2)) :=
  propLogic79 _ _ fact304 («conditional_rule.open-extension-baire» (X := (sp16)))
private theorem fact372 : T0Space (sp2) :=
  propLogic69 _ _ fact307 («conditional_rule.open-extension-t0» (X := (sp16)))
private theorem fact373 : TopologyByExample.TDSpace (sp20) :=
  propLogic69 _ _ fact342 («conditional_rule.open-extension-t-d» (X := (sp43)))
private theorem fact374 : ¬(T1Space (sp20)) :=
  have h860 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h860
  have h861 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h861
  have _h859 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp43)))
private theorem fact375 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h865 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h865
  have h866 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h866
  have _h864 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp43)))
private theorem fact376 : ¬(T2Space (sp20)) :=
  have h870 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h870
  have h871 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h871
  have _h869 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp43)))
private theorem fact377 : TopologyByExample.DSpace (sp20) :=
  propLogic69 _ _ fact246 («conditional_rule.open-extension-d-space» (X := (sp43)))
private theorem fact378 : TopologyByExample.WellFilteredSpace (sp20) :=
  propLogic69 _ _ fact254 («conditional_rule.open-extension-well-filtered» (X := (sp43)))
private theorem fact379 : TopologyByExample.SoberSpace (sp20) :=
  propLogic69 _ _ fact253 («conditional_rule.open-extension-sober» (X := (sp43)))
private theorem fact380 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic79 _ _ fact346 («conditional_rule.open-extension-alexandrov» (X := (sp43)))
private theorem fact381 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic79 _ _ fact258 («conditional_rule.open-extension-scott» (X := (sp43)))
private theorem fact382 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic79 _ _ fact260 («conditional_rule.open-extension-b-space» (X := (sp43)))
private theorem fact383 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic79 _ _ fact262 («conditional_rule.open-extension-c-space» (X := (sp43)))
private theorem fact384 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic79 _ _ fact269 («conditional_rule.open-extension-core-compact» (X := (sp43)))
private theorem fact385 : CompactSpace (sp20) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp43)))
private theorem fact386 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic79 _ _ fact276 («conditional_rule.open-extension-locally-compact» (X := (sp43)))
private theorem fact387 : ¬(PrespectralSpace (sp20)) :=
  propLogic79 _ _ fact282 («conditional_rule.open-extension-compact-open-basis» (X := (sp43)))
private theorem fact388 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic79 _ _ fact284 («conditional_rule.open-extension-coherent» (X := (sp43)))
private theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic79 _ _ fact286 («conditional_rule.open-extension-noetherian» (X := (sp43)))
private theorem fact390 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h901 : Nonempty TopologyByExample.Tangora := inferInstance
  let : Nonempty TopologyByExample.Tangora := h901
  have h902 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h902
  have _h900 : Nonempty (sp43) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact391 : ¬(Finite (sp20)) :=
  propLogic79 _ _ fact348 («conditional_rule.open-extension-finite» (X := (sp43)))
private theorem fact392 : ¬(Countable (sp20)) :=
  propLogic79 _ _ fact290 («conditional_rule.open-extension-countable» (X := (sp43)))
private theorem fact393 : FirstCountableTopology (sp20) :=
  propLogic69 _ _ fact293 («conditional_rule.open-extension-first-countable» (X := (sp43)))
private theorem fact394 : ¬(SecondCountableTopology (sp20)) :=
  propLogic79 _ _ fact299 («conditional_rule.open-extension-second-countable» (X := (sp43)))
private theorem fact395 : ¬(BaireSpace (sp20)) :=
  propLogic79 _ _ fact303 («conditional_rule.open-extension-baire» (X := (sp43)))
private theorem fact396 : T0Space (sp20) :=
  propLogic69 _ _ fact306 («conditional_rule.open-extension-t0» (X := (sp43)))
private theorem fact397 : ¬(TopologyByExample.TDSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact398 : ¬(T1Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact399 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact400 : ¬(T2Space (sp49)) :=
  propLogic44 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact401 : TopologyByExample.DSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact356 fact245 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact402 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact403 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact394 fact402 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact404 : TopologyByExample.SoberSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact393 fact252 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact405 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic44 _ _ _ Shared03.fact725 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact406 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic41 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact407 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic41 _ _ _ fact323 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact408 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic41 _ _ _ fact322 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact409 : ¬(TopologyByExample.CoreCompactSpace (sp49)) :=
  propLogic41 _ _ _ fact268 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact410 : ¬(CompactSpace (sp49)) :=
  propLogic41 _ _ _ fact273 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact411 : ¬(LocallyCompactSpace (sp49)) :=
  propLogic41 _ _ _ fact267 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact412 : ¬(PrespectralSpace (sp49)) :=
  propLogic41 _ _ _ fact281 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact413 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic3 _ _ fact278 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact414 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic64 _ _ _ Shared03.fact338 fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact415 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact273 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
private theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic41 _ _ _ fact415 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact417 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic44 _ _ _ Shared03.fact770 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact418 : ¬(Finite (sp49)) :=
  propLogic44 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact419 : ¬(Countable (sp49)) :=
  propLogic41 _ _ _ fact336 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact420 : FirstCountableTopology (sp49) :=
  propLogic64 _ _ _ Shared03.fact478 fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact421 : ¬(SecondCountableTopology (sp49)) :=
  propLogic41 _ _ _ fact298 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact422 : ¬(BaireSpace (sp49)) :=
  propLogic41 _ _ _ fact302 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact423 : T0Space (sp49) :=
  propLogic64 _ _ _ Shared03.fact387 fact305 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.Tangora)))
private theorem fact424 : TopologyByExample.TDSpace (sp62) :=
  propLogic26 _ _ _ fact308 fact207 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact425 : ¬(T1Space (sp62)) :=
  have _h973 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h974 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact209 («conditional_rule.product-t1» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact426 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h977 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h978 : Nonempty Prop := inferInstance
  propLogic59 _ _ _ fact212 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact427 : ¬(T2Space (sp62)) :=
  have _h981 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h982 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact214 («conditional_rule.product-t2» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact428 : TopologyByExample.DSpace (sp62) :=
  propLogic26 _ _ _ fact245 fact218 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact429 : TopologyByExample.WellFilteredSpace (sp62) :=
  have _h987 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h988 : Nonempty Prop := inferInstance
  propLogic118 _ _ _ _ _ fact402 fact205 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact430 : TopologyByExample.SoberSpace (sp62) :=
  propLogic26 _ _ _ fact252 fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact431 : ¬(AlexandrovDiscrete (sp62)) :=
  have _h993 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h994 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact318 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact432 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  have _h997 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h998 : Nonempty Prop := inferInstance
  propLogic60 _ _ _ _ _ fact320 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact433 : ¬(TopologyByExample.BSpace (sp62)) :=
  have _h1001 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1002 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact323 («conditional_rule.product-b-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact434 : ¬(TopologyByExample.CSpace (sp62)) :=
  have _h1005 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1006 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact322 («conditional_rule.product-c-space» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact435 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  have _h1009 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1010 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact268 («conditional_rule.product-core-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact436 : ¬(CompactSpace (sp62)) :=
  have _h1013 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1014 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact273 («conditional_rule.product-compact» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact437 : ¬(LocallyCompactSpace (sp62)) :=
  have _h1017 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1018 : Nonempty Prop := inferInstance
  propLogic97 _ _ _ fact267 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact438 : ¬(PrespectralSpace (sp62)) :=
  have _h1021 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1022 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact281 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact439 : TopologyByExample.CoherentSpace (sp62) :=
  have _h1025 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1026 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ fact413 fact205 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact440 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  have _h1029 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1030 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact415 («conditional_rule.product-noetherian» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact441 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
private theorem fact442 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic6 _ _ _ fact204 fact441 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
private theorem fact443 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h1037 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1038 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact442 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact444 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact445 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h1043 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * - 
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h1042 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact444 fact316 h1043
  exact h1042
private theorem fact446 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic16 _ _ _ fact244 fact445 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
private theorem fact447 : ¬(Finite (sp62)) :=
  have _h1045 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1046 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact446 («conditional_rule.product-finite» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact448 : ¬(Countable (sp62)) :=
  have _h1049 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1050 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ fact336 («conditional_rule.product-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact449 : SecondCountableTopology Prop :=
  propLogic4 _ _ fact205 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
private theorem fact450 : FirstCountableTopology Prop :=
  propLogic3 _ _ fact449 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
private theorem fact451 : FirstCountableTopology (sp62) :=
  propLogic26 _ _ _ fact292 fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact452 : ¬(SecondCountableTopology (sp62)) :=
  have _h1059 : Nonempty Prop := inferInstance
  propLogic31 _ _ fact298 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact453 : ¬(BaireSpace (sp62)) :=
  have _h1062 : Nonempty TopologyByExample.Tangora := inferInstance
  have _h1063 : Nonempty Prop := inferInstance
  propLogic82 _ _ _ _ _ _ _ fact302 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact454 : T0Space (sp62) :=
  propLogic26 _ _ _ fact305 fact204 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Tangora)) (Y := (Prop)))
private theorem fact455 : TopologyByExample.TDSpace (sp33) :=
  propLogic64 _ _ _ Shared03.fact571 Shared02.fact817 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact456 : ¬(T1Space (sp33)) :=
  propLogic44 _ _ _ Shared03.fact574 («conditional_rule.sum-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact563 («conditional_rule.sum-kc-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact458 : ¬(T2Space (sp33)) :=
  propLogic44 _ _ _ Shared03.fact576 («conditional_rule.sum-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact459 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact554 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact460 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact562 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact461 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact569 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact462 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic41 _ _ _ Shared02.fact787 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact463 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact557 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact464 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact465 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact792 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact466 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact801 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact467 : CompactSpace (sp33) :=
  propLogic64 _ _ _ Shared03.fact544 Shared02.fact796 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact468 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact807 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact469 : ¬(PrespectralSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact798 («conditional_rule.sum-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact470 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic64 _ _ _ Shared02.fact43 Shared02.fact795 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact471 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact810 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact472 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic44 _ _ _ Shared03.fact584 («conditional_rule.sum-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact473 : ¬(Finite (sp33)) :=
  propLogic44 _ _ _ Shared03.fact558 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact474 : ¬(Countable (sp33)) :=
  propLogic44 _ _ _ Shared03.fact552 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact475 : FirstCountableTopology (sp33) :=
  propLogic64 _ _ _ Shared03.fact560 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact476 : ¬(SecondCountableTopology (sp33)) :=
  propLogic44 _ _ _ Shared03.fact567 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact477 : ¬(BaireSpace (sp33)) :=
  propLogic41 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact478 : T0Space (sp33) :=
  propLogic64 _ _ _ Shared03.fact556 Shared02.fact818 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact479 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic79 _ _ fact397 («conditional_rule.open-extension-t-d» (X := (sp49)))
private theorem fact480 : ¬(T1Space (sp27)) :=
  have h1119 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1119
  have _h1118 : Nonempty (sp49) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp49)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h1123 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1123
  have _h1122 : Nonempty (sp49) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp49)))
private theorem fact482 : ¬(T2Space (sp27)) :=
  have h1127 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1127
  have _h1126 : Nonempty (sp49) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp49)))
private theorem fact483 : TopologyByExample.DSpace (sp27) :=
  propLogic69 _ _ fact401 («conditional_rule.open-extension-d-space» (X := (sp49)))
private theorem fact484 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic69 _ _ fact403 («conditional_rule.open-extension-well-filtered» (X := (sp49)))
private theorem fact485 : TopologyByExample.SoberSpace (sp27) :=
  propLogic69 _ _ fact404 («conditional_rule.open-extension-sober» (X := (sp49)))
private theorem fact486 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic79 _ _ fact405 («conditional_rule.open-extension-alexandrov» (X := (sp49)))
private theorem fact487 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic79 _ _ fact406 («conditional_rule.open-extension-scott» (X := (sp49)))
private theorem fact488 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic79 _ _ fact407 («conditional_rule.open-extension-b-space» (X := (sp49)))
private theorem fact489 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic79 _ _ fact408 («conditional_rule.open-extension-c-space» (X := (sp49)))
private theorem fact490 : ¬(TopologyByExample.CoreCompactSpace (sp27)) :=
  propLogic79 _ _ fact409 («conditional_rule.open-extension-core-compact» (X := (sp49)))
private theorem fact491 : CompactSpace (sp27) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp49)))
private theorem fact492 : ¬(LocallyCompactSpace (sp27)) :=
  propLogic79 _ _ fact411 («conditional_rule.open-extension-locally-compact» (X := (sp49)))
private theorem fact493 : ¬(PrespectralSpace (sp27)) :=
  propLogic79 _ _ fact412 («conditional_rule.open-extension-compact-open-basis» (X := (sp49)))
private theorem fact494 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic69 _ _ fact414 («conditional_rule.open-extension-coherent» (X := (sp49)))
private theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic79 _ _ fact416 («conditional_rule.open-extension-noetherian» (X := (sp49)))
private theorem fact496 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h1157 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1157
  have _h1156 : Nonempty (sp49) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp49)))
private theorem fact497 : ¬(Finite (sp27)) :=
  propLogic79 _ _ fact418 («conditional_rule.open-extension-finite» (X := (sp49)))
private theorem fact498 : ¬(Countable (sp27)) :=
  propLogic79 _ _ fact419 («conditional_rule.open-extension-countable» (X := (sp49)))
private theorem fact499 : FirstCountableTopology (sp27) :=
  propLogic69 _ _ fact420 («conditional_rule.open-extension-first-countable» (X := (sp49)))
private theorem fact500 : ¬(SecondCountableTopology (sp27)) :=
  propLogic79 _ _ fact421 («conditional_rule.open-extension-second-countable» (X := (sp49)))
private theorem fact501 : ¬(BaireSpace (sp27)) :=
  propLogic79 _ _ fact422 («conditional_rule.open-extension-baire» (X := (sp49)))
private theorem fact502 : T0Space (sp27) :=
  propLogic69 _ _ fact423 («conditional_rule.open-extension-t0» (X := (sp49)))
private theorem fact503 : TopologyByExample.TDSpace (sp56) :=
  propLogic27 _ _ fact308 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Tangora)))
private theorem fact504 : ¬(T1Space (sp56)) :=
  have _h1174 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Tangora)))
private theorem fact505 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1177 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Tangora)))
private theorem fact506 : ¬(T2Space (sp56)) :=
  have _h1180 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Tangora)))
private theorem fact507 : TopologyByExample.DSpace (sp56) :=
  propLogic27 _ _ fact245 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Tangora)))
private theorem fact508 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic27 _ _ fact402 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Tangora)))
private theorem fact509 : TopologyByExample.SoberSpace (sp56) :=
  propLogic27 _ _ fact252 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Tangora)))
private theorem fact510 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic38 _ _ fact318 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Tangora)))
private theorem fact511 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic38 _ _ fact320 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Tangora)))
private theorem fact512 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic38 _ _ fact323 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Tangora)))
private theorem fact513 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic38 _ _ fact322 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Tangora)))
private theorem fact514 : ¬(TopologyByExample.CoreCompactSpace (sp56)) :=
  propLogic38 _ _ fact268 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Tangora)))
private theorem fact515 : CompactSpace (sp56) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Tangora)))
private theorem fact516 : ¬(LocallyCompactSpace (sp56)) :=
  propLogic38 _ _ fact267 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Tangora)))
private theorem fact517 : ¬(PrespectralSpace (sp56)) :=
  propLogic38 _ _ fact281 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Tangora)))
private theorem fact518 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic27 _ _ fact413 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Tangora)))
private theorem fact519 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic38 _ _ fact415 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Tangora)))
private theorem fact520 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1209 : Nonempty TopologyByExample.Tangora := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Tangora)))
private theorem fact521 : ¬(Finite (sp56)) :=
  propLogic38 _ _ fact446 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Tangora)))
private theorem fact522 : ¬(Countable (sp56)) :=
  propLogic38 _ _ fact336 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Tangora)))
private theorem fact523 : FirstCountableTopology (sp56) :=
  propLogic27 _ _ fact292 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Tangora)))
private theorem fact524 : ¬(SecondCountableTopology (sp56)) :=
  propLogic38 _ _ fact298 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Tangora)))
private theorem fact525 : ¬(BaireSpace (sp56)) :=
  propLogic38 _ _ fact302 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Tangora)))
private theorem fact526 : T0Space (sp56) :=
  propLogic27 _ _ fact305 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Tangora)))
private theorem fact527 : TopologyByExample.TDSpace (sp40) :=
  propLogic65 _ _ _ Shared02.fact811 Shared01.fact806 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp51)))
private theorem fact528 : ¬(T1Space (sp40)) :=
  propLogic66 _ _ _ Shared01.fact809 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp51)))
private theorem fact529 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact798 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact530 : ¬(T2Space (sp40)) :=
  propLogic66 _ _ _ Shared01.fact811 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp51)))
private theorem fact531 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact791 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact532 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact812 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp51)))
private theorem fact533 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact804 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp51)))
private theorem fact534 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic66 _ _ _ Shared01.fact771 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp51)))
private theorem fact535 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact800 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp51)))
private theorem fact536 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact772 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact537 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact776 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp51)))
private theorem fact538 : ¬(TopologyByExample.CoreCompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact800 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact539 : ¬(CompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact808 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact540 : ¬(LocallyCompactSpace (sp40)) :=
  propLogic67 _ _ _ Shared02.fact603 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp51)))
private theorem fact541 : ¬(PrespectralSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact782 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp51)))
private theorem fact542 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact777 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp51)))
private theorem fact543 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1257 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1258 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact993 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact544 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic66 _ _ _ fact543 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp51)))
private theorem fact545 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h1263 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1264 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact266 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic66 _ _ _ fact545 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp51)))
private theorem fact547 : ¬(Finite (sp51)) :=
  have _h1269 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1270 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic55 _ _ _ Shared02.fact254 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(Finite (sp40)) :=
  propLogic66 _ _ _ fact547 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp51)))
private theorem fact549 : ¬(Countable (sp40)) :=
  propLogic66 _ _ _ Shared01.fact789 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact550 : FirstCountableTopology (sp40) :=
  propLogic65 _ _ _ Shared02.fact805 Shared01.fact795 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact551 : SecondCountableTopology (sp51) :=
  propLogic26 _ _ _ Shared02.fact990 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : SecondCountableTopology (sp40) :=
  propLogic65 _ _ _ Shared02.fact814 fact551 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp51)))
private theorem fact553 : ¬(BaireSpace (sp40)) :=
  propLogic66 _ _ _ Shared01.fact774 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp51)))
private theorem fact554 : T0Space (sp40) :=
  propLogic65 _ _ _ Shared02.fact632 Shared01.fact807 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp51)))
private theorem fact555 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact556 : ¬(T1Space (sp25)) :=
  propLogic55 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact558 : ¬(T2Space (sp25)) :=
  propLogic55 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact559 : TopologyByExample.DSpace (sp63) :=
  propLogic11 _ _ _ Shared02.fact708 Shared02.fact803 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact560 : TopologyByExample.DSpace (sp25) :=
  propLogic63 _ _ _ fact559 Shared03.fact615 («conditional_rule.sum-d-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact562 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact563 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic55 _ _ _ Shared03.fact590 («conditional_rule.sum-alexandrov» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact565 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact597 («conditional_rule.sum-b-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact566 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact567 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  have _h1311 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1312 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact800 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact568 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic54 _ _ _ fact567 («conditional_rule.sum-core-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact569 : ¬(CompactSpace (sp63)) :=
  have _h1317 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1318 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact808 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact570 : ¬(CompactSpace (sp25)) :=
  propLogic54 _ _ _ fact569 («conditional_rule.sum-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact571 : ¬(LocallyCompactSpace (sp63)) :=
  have _h1323 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1324 : Nonempty ℚ := inferInstance
  propLogic45 _ _ _ Shared02.fact603 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact572 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic54 _ _ _ fact571 («conditional_rule.sum-locally-compact» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(PrespectralSpace (sp63)) :=
  have _h1329 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1330 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact797 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact574 : ¬(PrespectralSpace (sp25)) :=
  propLogic54 _ _ _ fact573 («conditional_rule.sum-compact-open-basis» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(TopologyByExample.CoherentSpace (sp63)) :=
  have _h1335 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1336 : Nonempty ℚ := inferInstance
  propLogic56 _ _ _ _ _ Shared02.fact695 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact576 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic54 _ _ _ fact575 («conditional_rule.sum-coherent» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  have _h1341 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1342 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact809 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact578 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic54 _ _ _ fact577 («conditional_rule.sum-noetherian» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(Finite (sp25)) :=
  propLogic55 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(Countable (sp63)) :=
  have _h1351 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1352 : Nonempty ℚ := inferInstance
  propLogic44 _ _ _ Shared02.fact705 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact582 : ¬(Countable (sp25)) :=
  propLogic54 _ _ _ fact581 («conditional_rule.sum-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : FirstCountableTopology (sp63) :=
  propLogic11 _ _ _ Shared02.fact991 Shared02.fact805 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact584 : FirstCountableTopology (sp25) :=
  propLogic63 _ _ _ fact583 Shared03.fact622 («conditional_rule.sum-first-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : SecondCountableTopology (sp63) :=
  propLogic11 _ _ _ Shared02.fact990 Shared02.fact814 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact586 : SecondCountableTopology (sp25) :=
  propLogic63 _ _ _ fact585 Shared03.fact629 («conditional_rule.sum-second-countable» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : ¬(BaireSpace (sp25)) :=
  propLogic55 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : T0Space (sp63) :=
  propLogic11 _ _ _ Shared02.fact730 Shared02.fact632 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact589 : T0Space (sp25) :=
  propLogic63 _ _ _ fact588 Shared03.fact633 («conditional_rule.sum-t0» (X := (sp63)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact675 («conditional_rule.sum-t-d» (X := (ℚ)) (Y := (sp48)))
private theorem fact591 : ¬(T1Space (sp37)) :=
  propLogic66 _ _ _ Shared00.fact678 («conditional_rule.sum-t1» (X := (ℚ)) (Y := (sp48)))
private theorem fact592 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact668 («conditional_rule.sum-kc-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact593 : ¬(T2Space (sp37)) :=
  propLogic66 _ _ _ Shared00.fact679 («conditional_rule.sum-t2» (X := (ℚ)) (Y := (sp48)))
private theorem fact594 : TopologyByExample.DSpace (sp37) :=
  propLogic65 _ _ _ Shared02.fact803 Shared00.fact664 («conditional_rule.sum-d-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact595 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic65 _ _ _ Shared02.fact820 Shared00.fact680 («conditional_rule.sum-well-filtered» (X := (ℚ)) (Y := (sp48)))
private theorem fact596 : TopologyByExample.SoberSpace (sp37) :=
  propLogic65 _ _ _ Shared02.fact799 Shared00.fact674 («conditional_rule.sum-sober» (X := (ℚ)) (Y := (sp48)))
private theorem fact597 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic66 _ _ _ Shared00.fact644 («conditional_rule.sum-alexandrov» (X := (ℚ)) (Y := (sp48)))
private theorem fact598 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact671 («conditional_rule.sum-scott» (X := (ℚ)) (Y := (sp48)))
private theorem fact599 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact647 («conditional_rule.sum-b-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact600 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact654 («conditional_rule.sum-c-space» (X := (ℚ)) (Y := (sp48)))
private theorem fact601 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact800 («conditional_rule.sum-core-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact602 : ¬(CompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact808 («conditional_rule.sum-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact603 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact603 («conditional_rule.sum-locally-compact» (X := (ℚ)) (Y := (sp48)))
private theorem fact604 : ¬(PrespectralSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact659 («conditional_rule.sum-compact-open-basis» (X := (ℚ)) (Y := (sp48)))
private theorem fact605 : ¬(TopologyByExample.CoherentSpace (sp37)) :=
  propLogic66 _ _ _ Shared00.fact656 («conditional_rule.sum-coherent» (X := (ℚ)) (Y := (sp48)))
private theorem fact606 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  have _h1403 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1404 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact993 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact607 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic66 _ _ _ fact606 («conditional_rule.sum-noetherian» (X := (ℚ)) (Y := (sp48)))
private theorem fact608 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h1409 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1410 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact770 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact609 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic66 _ _ _ fact608 («conditional_rule.sum-zero-dimensional» (X := (ℚ)) (Y := (sp48)))
private theorem fact610 : ¬(Finite (sp48)) :=
  have _h1415 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1416 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact748 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact611 : ¬(Finite (sp37)) :=
  propLogic66 _ _ _ fact610 («conditional_rule.sum-finite» (X := (ℚ)) (Y := (sp48)))
private theorem fact612 : ¬(Countable (sp48)) :=
  have _h1421 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1422 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic54 _ _ _ Shared02.fact705 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact613 : ¬(Countable (sp37)) :=
  propLogic66 _ _ _ fact612 («conditional_rule.sum-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact614 : FirstCountableTopology (sp37) :=
  propLogic65 _ _ _ Shared02.fact805 Shared00.fact667 («conditional_rule.sum-first-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact615 : SecondCountableTopology (sp37) :=
  propLogic65 _ _ _ Shared02.fact814 Shared00.fact672 («conditional_rule.sum-second-countable» (X := (ℚ)) (Y := (sp48)))
private theorem fact616 : ¬(BaireSpace (sp37)) :=
  propLogic67 _ _ _ Shared02.fact604 («conditional_rule.sum-baire» (X := (ℚ)) (Y := (sp48)))
private theorem fact617 : T0Space (sp37) :=
  propLogic65 _ _ _ Shared02.fact632 Shared00.fact677 («conditional_rule.sum-t0» (X := (ℚ)) (Y := (sp48)))
private theorem fact618 : TopologyByExample.TDSpace (sp63) :=
  propLogic11 _ _ _ Shared02.fact718 Shared02.fact811 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact619 : T1Space (sp63) :=
  propLogic11 _ _ _ Shared02.fact707 Shared02.fact618 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h1438 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1439 : Nonempty ℚ := inferInstance
  propLogic48 _ _ _ Shared02.fact992 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact621 : ¬(T2Space (sp63)) :=
  have _h1442 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1443 : Nonempty ℚ := inferInstance
  propLogic44 _ _ _ Shared02.fact994 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact622 : TopologyByExample.SoberSpace (sp63) :=
  propLogic11 _ _ _ Shared02.fact750 Shared02.fact799 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact623 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic4 _ _ fact622 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp63)))
private theorem fact624 : ¬(AlexandrovDiscrete (sp63)) :=
  have _h1450 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1451 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact786 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact625 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  have _h1454 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1455 : Nonempty ℚ := inferInstance
  propLogic46 _ _ _ _ _ Shared02.fact812 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact626 : ¬(TopologyByExample.BSpace (sp63)) :=
  have _h1458 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1459 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact789 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact627 : ¬(TopologyByExample.CSpace (sp63)) :=
  have _h1462 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1463 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared02.fact788 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact628 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h1466 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1467 : Nonempty ℚ := inferInstance
  propLogic44 _ _ _ Shared02.fact996 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact629 : ¬(Finite (sp63)) :=
  have _h1470 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1471 : Nonempty ℚ := inferInstance
  propLogic41 _ _ _ Shared01.fact882 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact630 : ¬(BaireSpace (sp63)) :=
  have _h1474 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h1475 : Nonempty ℚ := inferInstance
  propLogic61 _ _ _ _ _ _ _ Shared02.fact604 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
private theorem fact631 : TopologyByExample.TDSpace (sp19) :=
  propLogic69 _ _ fact527 («conditional_rule.open-extension-t-d» (X := (sp40)))
private theorem fact632 : ¬(T1Space (sp19)) :=
  have h1481 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1481
  have _h1480 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact633 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have h1485 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1485
  have _h1484 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact634 : ¬(T2Space (sp19)) :=
  have h1489 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1489
  have _h1488 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact635 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic79 _ _ fact531 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact636 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic79 _ _ fact532 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact637 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic79 _ _ fact533 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact638 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic79 _ _ fact534 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact639 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic79 _ _ fact535 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact640 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic79 _ _ fact536 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact641 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic79 _ _ fact537 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact642 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic79 _ _ fact538 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact643 : CompactSpace (sp19) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact644 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic79 _ _ fact540 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact645 : ¬(PrespectralSpace (sp19)) :=
  propLogic79 _ _ fact541 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact646 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic79 _ _ fact542 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact647 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic79 _ _ fact544 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact648 : ¬(ZeroDimensionalSpace (sp19)) :=
  have h1519 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1519
  have _h1518 : Nonempty (sp40) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact649 : ¬(Finite (sp19)) :=
  propLogic79 _ _ fact548 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact650 : ¬(Countable (sp19)) :=
  propLogic79 _ _ fact549 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact651 : FirstCountableTopology (sp19) :=
  propLogic69 _ _ fact550 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact652 : SecondCountableTopology (sp19) :=
  propLogic69 _ _ fact552 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact653 : ¬(BaireSpace (sp19)) :=
  propLogic79 _ _ fact553 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact654 : T0Space (sp19) :=
  propLogic69 _ _ fact554 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact655 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic79 _ _ fact555 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact656 : ¬(T1Space (sp6)) :=
  have h1538 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1538
  have h1539 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1539
  have h1537 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h1537
  have _h1536 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact657 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have h1544 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1544
  have h1545 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1545
  have h1543 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h1543
  have _h1542 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact658 : ¬(T2Space (sp6)) :=
  have h1550 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1550
  have h1551 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1551
  have h1549 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h1549
  have _h1548 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact659 : TopologyByExample.DSpace (sp6) :=
  propLogic69 _ _ fact560 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact660 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic79 _ _ fact561 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact661 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic79 _ _ fact562 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact662 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic79 _ _ fact563 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact663 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic79 _ _ fact564 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact664 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic79 _ _ fact565 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact665 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic79 _ _ fact566 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact666 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic79 _ _ fact568 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact667 : CompactSpace (sp6) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact668 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic79 _ _ fact572 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact669 : ¬(PrespectralSpace (sp6)) :=
  propLogic79 _ _ fact574 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact670 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic79 _ _ fact576 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact671 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic79 _ _ fact578 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact672 : ¬(ZeroDimensionalSpace (sp6)) :=
  have h1582 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1582
  have h1583 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1583
  have h1581 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h1581
  have _h1580 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact673 : ¬(Finite (sp6)) :=
  propLogic79 _ _ fact580 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact674 : ¬(Countable (sp6)) :=
  propLogic79 _ _ fact582 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact675 : FirstCountableTopology (sp6) :=
  propLogic69 _ _ fact584 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact676 : SecondCountableTopology (sp6) :=
  propLogic69 _ _ fact586 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact677 : ¬(BaireSpace (sp6)) :=
  propLogic79 _ _ fact587 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact678 : T0Space (sp6) :=
  propLogic69 _ _ fact589 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact679 : TopologyByExample.TDSpace (sp47) :=
  propLogic69 _ _ fact618 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact680 : TopologyByExample.TDSpace (sp29) :=
  propLogic64 _ _ _ Shared03.fact626 fact679 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact681 : ¬(T1Space (sp47)) :=
  have h1604 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1604
  have h1605 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1605
  have _h1603 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact682 : ¬(T1Space (sp29)) :=
  propLogic41 _ _ _ fact681 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact683 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact684 : ¬(T2Space (sp29)) :=
  propLogic44 _ _ _ Shared03.fact636 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact685 : TopologyByExample.DSpace (sp47) :=
  propLogic69 _ _ fact559 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact686 : TopologyByExample.DSpace (sp29) :=
  propLogic64 _ _ _ Shared03.fact592 fact685 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact594 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact689 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic44 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact627 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact596 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact693 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic79 _ _ fact567 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact694 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic41 _ _ _ fact693 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact695 : CompactSpace (sp47) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact696 : CompactSpace (sp29) :=
  propLogic64 _ _ _ Shared03.fact607 fact695 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact697 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic79 _ _ fact571 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact698 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic41 _ _ _ fact697 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact699 : ¬(PrespectralSpace (sp47)) :=
  propLogic79 _ _ fact573 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact700 : ¬(PrespectralSpace (sp29)) :=
  propLogic41 _ _ _ fact699 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact701 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  propLogic79 _ _ fact575 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact702 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic41 _ _ _ fact701 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact703 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic79 _ _ fact577 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic41 _ _ _ fact703 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact705 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact640 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact706 : ¬(Finite (sp29)) :=
  propLogic44 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact707 : ¬(Countable (sp47)) :=
  propLogic79 _ _ fact581 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact708 : ¬(Countable (sp29)) :=
  propLogic41 _ _ _ fact707 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact709 : FirstCountableTopology (sp47) :=
  propLogic69 _ _ fact583 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact710 : FirstCountableTopology (sp29) :=
  propLogic64 _ _ _ Shared03.fact621 fact709 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact711 : SecondCountableTopology (sp47) :=
  propLogic69 _ _ fact585 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact712 : SecondCountableTopology (sp29) :=
  propLogic64 _ _ _ Shared03.fact620 fact711 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact713 : ¬(BaireSpace (sp29)) :=
  propLogic44 _ _ _ Shared03.fact601 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact714 : T0Space (sp47) :=
  propLogic69 _ _ fact588 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact715 : T0Space (sp29) :=
  propLogic64 _ _ _ Shared03.fact632 fact714 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (sp47)))
private theorem fact716 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic79 _ _ fact590 («conditional_rule.open-extension-t-d» (X := (sp37)))
private theorem fact717 : ¬(T1Space (sp18)) :=
  have h1678 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1678
  have _h1677 : Nonempty (sp37) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact718 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h1682 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1682
  have _h1681 : Nonempty (sp37) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact719 : ¬(T2Space (sp18)) :=
  have h1686 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1686
  have _h1685 : Nonempty (sp37) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact720 : TopologyByExample.DSpace (sp18) :=
  propLogic69 _ _ fact594 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact721 : TopologyByExample.WellFilteredSpace (sp18) :=
  propLogic69 _ _ fact595 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact722 : TopologyByExample.SoberSpace (sp18) :=
  propLogic69 _ _ fact596 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact723 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic79 _ _ fact597 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact724 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic79 _ _ fact598 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact725 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic79 _ _ fact599 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact726 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic79 _ _ fact600 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact727 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic79 _ _ fact601 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact728 : CompactSpace (sp18) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact729 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic79 _ _ fact603 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact730 : ¬(PrespectralSpace (sp18)) :=
  propLogic79 _ _ fact604 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact731 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic79 _ _ fact605 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact732 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic79 _ _ fact607 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact733 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h1716 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1716
  have _h1715 : Nonempty (sp37) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact734 : ¬(Finite (sp18)) :=
  propLogic79 _ _ fact611 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact735 : ¬(Countable (sp18)) :=
  propLogic79 _ _ fact613 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact736 : FirstCountableTopology (sp18) :=
  propLogic69 _ _ fact614 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact737 : SecondCountableTopology (sp18) :=
  propLogic69 _ _ fact615 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact738 : ¬(BaireSpace (sp18)) :=
  propLogic79 _ _ fact616 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact739 : T0Space (sp18) :=
  propLogic69 _ _ fact617 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact740 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have h1732 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1732
  have h1733 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1733
  have _h1731 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact741 : ¬(T2Space (sp47)) :=
  have h1737 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1737
  have h1738 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1738
  have _h1736 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact742 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic69 _ _ fact623 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact743 : TopologyByExample.SoberSpace (sp47) :=
  propLogic69 _ _ fact622 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact744 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic79 _ _ fact624 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact745 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic79 _ _ fact625 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact746 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic79 _ _ fact626 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact747 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic79 _ _ fact627 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact748 : ¬(ZeroDimensionalSpace (sp47)) :=
  have h1754 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1754
  have h1755 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h1755
  have _h1753 : Nonempty (sp63) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact749 : ¬(Finite (sp47)) :=
  propLogic79 _ _ fact629 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact750 : ¬(BaireSpace (sp47)) :=
  propLogic79 _ _ fact630 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact751 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic54 _ _ _ Shared02.fact354 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact752 : ¬(T1Space (sp44)) :=
  propLogic55 _ _ _ Shared02.fact677 («conditional_rule.sum-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic55 _ _ _ Shared02.fact661 («conditional_rule.sum-kc-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact754 : ¬(T2Space (sp44)) :=
  propLogic55 _ _ _ Shared02.fact679 («conditional_rule.sum-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact755 : ¬(TopologyByExample.DSpace (sp44)) :=
  propLogic54 _ _ _ Shared02.fact332 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic54 _ _ _ Shared02.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic54 _ _ _ Shared02.fact350 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact758 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic54 _ _ _ Shared00.fact712 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact759 : TopologyByExample.ScottTopologySpace (sp44) :=
  propLogic63 _ _ _ Shared00.fact727 Shared01.fact1166 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact760 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic54 _ _ _ Shared00.fact714 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact761 : TopologyByExample.CSpace (sp44) :=
  propLogic63 _ _ _ Shared01.fact741 Shared03.fact733 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic63 _ _ _ Shared01.fact743 Shared03.fact742 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact763 : ¬(CompactSpace (sp44)) :=
  propLogic54 _ _ _ Shared01.fact737 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact764 : LocallyCompactSpace (sp44) :=
  propLogic63 _ _ _ Shared01.fact742 Shared03.fact741 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact765 : ¬(PrespectralSpace (sp44)) :=
  propLogic54 _ _ _ Shared01.fact739 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact766 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact735 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic55 _ _ _ Shared03.fact755 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic55 _ _ _ Shared02.fact684 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact769 : ¬(Finite (sp44)) :=
  propLogic55 _ _ _ Shared00.fact308 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact770 : ¬(Countable (sp44)) :=
  propLogic54 _ _ _ Shared00.fact711 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact771 : FirstCountableTopology (sp44) :=
  propLogic63 _ _ _ Shared01.fact750 Shared03.fact750 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact772 : SecondCountableTopology (sp44) :=
  propLogic63 _ _ _ Shared01.fact749 Shared03.fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact773 : ¬(BaireSpace (sp44)) :=
  propLogic54 _ _ _ Shared01.fact733 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact774 : T0Space (sp44) :=
  propLogic63 _ _ _ Shared02.fact348 Shared03.fact763 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.PosetTwoZeros)))
private theorem fact775 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic79 _ _ Shared02.fact355 («conditional_rule.open-extension-t-d» (X := (sp35)))
private theorem fact776 : ¬(T1Space (sp17)) :=
  have h1813 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1813
  have h1814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1814
  have _h1812 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h1818 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1818
  have h1819 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1819
  have _h1817 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact778 : ¬(T2Space (sp17)) :=
  have h1823 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1823
  have h1824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1824
  have _h1822 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact779 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic79 _ _ Shared02.fact333 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact780 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic79 _ _ Shared02.fact361 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact781 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic79 _ _ Shared02.fact351 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact782 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic79 _ _ Shared01.fact731 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact783 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic79 _ _ Shared01.fact756 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic79 _ _ Shared01.fact732 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact785 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic79 _ _ Shared01.fact735 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact786 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic69 _ _ Shared01.fact744 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact787 : CompactSpace (sp17) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact788 : LocallyCompactSpace (sp17) :=
  propLogic69 _ _ Shared01.fact754 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact789 : ¬(PrespectralSpace (sp17)) :=
  propLogic79 _ _ Shared01.fact740 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact790 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic79 _ _ Shared02.fact322 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact791 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic79 _ _ Shared01.fact755 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact792 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h1854 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1854
  have h1855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1855
  have _h1853 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact793 : ¬(Finite (sp17)) :=
  propLogic79 _ _ Shared01.fact748 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact794 : ¬(Countable (sp17)) :=
  propLogic79 _ _ Shared01.fact745 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact795 : FirstCountableTopology (sp17) :=
  propLogic69 _ _ Shared01.fact751 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact796 : SecondCountableTopology (sp17) :=
  propLogic69 _ _ Shared01.fact757 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact797 : ¬(BaireSpace (sp17)) :=
  propLogic79 _ _ Shared01.fact734 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact798 : T0Space (sp17) :=
  propLogic69 _ _ Shared02.fact358 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact799 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact800 : ¬(T1Space (sp31)) :=
  propLogic66 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact801 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact802 : ¬(T2Space (sp31)) :=
  propLogic66 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact803 : TopologyByExample.DSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact708 Shared03.fact615 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact805 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact806 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic66 _ _ _ Shared03.fact590 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact807 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact808 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact809 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact810 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact989 Shared03.fact613 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact811 : CompactSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact987 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact812 : LocallyCompactSpace (sp31) :=
  propLogic65 _ _ _ Shared02.fact988 Shared03.fact625 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact813 : ¬(PrespectralSpace (sp31)) :=
  propLogic67 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact814 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic67 _ _ _ Shared02.fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact815 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic67 _ _ _ Shared02.fact993 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact816 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact817 : ¬(Finite (sp31)) :=
  propLogic66 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact818 : ¬(Countable (sp31)) :=
  propLogic67 _ _ _ Shared02.fact705 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact819 : FirstCountableTopology (sp31) :=
  propLogic65 _ _ _ Shared02.fact991 Shared03.fact622 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact820 : SecondCountableTopology (sp31) :=
  propLogic65 _ _ _ Shared02.fact990 Shared03.fact629 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact821 : ¬(BaireSpace (sp31)) :=
  propLogic66 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact822 : T0Space (sp31) :=
  propLogic65 _ _ _ Shared02.fact730 Shared03.fact633 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact823 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic79 _ _ fact751 («conditional_rule.open-extension-t-d» (X := (sp44)))
private theorem fact824 : ¬(T1Space (sp22)) :=
  have h1921 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1921
  have _h1920 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (sp44)))
private theorem fact825 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have h1925 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1925
  have _h1924 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (sp44)))
private theorem fact826 : ¬(T2Space (sp22)) :=
  have h1929 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1929
  have _h1928 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (sp44)))
private theorem fact827 : ¬(TopologyByExample.DSpace (sp22)) :=
  propLogic79 _ _ fact755 («conditional_rule.open-extension-d-space» (X := (sp44)))
private theorem fact828 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic79 _ _ fact756 («conditional_rule.open-extension-well-filtered» (X := (sp44)))
private theorem fact829 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic79 _ _ fact757 («conditional_rule.open-extension-sober» (X := (sp44)))
private theorem fact830 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic79 _ _ fact758 («conditional_rule.open-extension-alexandrov» (X := (sp44)))
private theorem fact831 : TopologyByExample.ScottTopologySpace (sp22) :=
  propLogic69 _ _ fact759 («conditional_rule.open-extension-scott» (X := (sp44)))
private theorem fact832 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic79 _ _ fact760 («conditional_rule.open-extension-b-space» (X := (sp44)))
private theorem fact833 : TopologyByExample.CSpace (sp22) :=
  propLogic69 _ _ fact761 («conditional_rule.open-extension-c-space» (X := (sp44)))
private theorem fact834 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic69 _ _ fact762 («conditional_rule.open-extension-core-compact» (X := (sp44)))
private theorem fact835 : CompactSpace (sp22) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (sp44)))
private theorem fact836 : LocallyCompactSpace (sp22) :=
  propLogic69 _ _ fact764 («conditional_rule.open-extension-locally-compact» (X := (sp44)))
private theorem fact837 : ¬(PrespectralSpace (sp22)) :=
  propLogic79 _ _ fact765 («conditional_rule.open-extension-compact-open-basis» (X := (sp44)))
private theorem fact838 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic79 _ _ fact766 («conditional_rule.open-extension-coherent» (X := (sp44)))
private theorem fact839 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic79 _ _ fact767 («conditional_rule.open-extension-noetherian» (X := (sp44)))
private theorem fact840 : ¬(ZeroDimensionalSpace (sp22)) :=
  have h1959 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h1959
  have _h1958 : Nonempty (sp44) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact841 : ¬(Finite (sp22)) :=
  propLogic79 _ _ fact769 («conditional_rule.open-extension-finite» (X := (sp44)))
private theorem fact842 : ¬(Countable (sp22)) :=
  propLogic79 _ _ fact770 («conditional_rule.open-extension-countable» (X := (sp44)))
private theorem fact843 : FirstCountableTopology (sp22) :=
  propLogic69 _ _ fact771 («conditional_rule.open-extension-first-countable» (X := (sp44)))
private theorem fact844 : SecondCountableTopology (sp22) :=
  propLogic69 _ _ fact772 («conditional_rule.open-extension-second-countable» (X := (sp44)))
private theorem fact845 : ¬(BaireSpace (sp22)) :=
  propLogic79 _ _ fact773 («conditional_rule.open-extension-baire» (X := (sp44)))
private theorem fact846 : T0Space (sp22) :=
  propLogic69 _ _ fact774 («conditional_rule.open-extension-t0» (X := (sp44)))
private theorem fact847 : TopologyByExample.TDSpace (sp60) :=
  propLogic26 _ _ _ Shared03.fact26 fact207 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact848 : ¬(T1Space (sp60)) :=
  have _h1976 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h1977 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact209 («conditional_rule.product-t1» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact849 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h1980 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h1981 : Nonempty Prop := inferInstance
  propLogic59 _ _ _ fact212 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact850 : ¬(T2Space (sp60)) :=
  have _h1984 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h1985 : Nonempty Prop := inferInstance
  propLogic55 _ _ _ fact214 («conditional_rule.product-t2» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact851 : TopologyByExample.DSpace (sp60) :=
  propLogic26 _ _ _ Shared03.fact22 fact218 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact852 : TopologyByExample.WellFilteredSpace (sp60) :=
  have _h1990 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h1991 : Nonempty Prop := inferInstance
  propLogic118 _ _ _ _ _ Shared03.fact29 fact205 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact853 : TopologyByExample.SoberSpace (sp60) :=
  propLogic26 _ _ _ Shared03.fact19 fact216 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact854 : ¬(AlexandrovDiscrete (sp60)) :=
  have _h1996 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h1997 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact5 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact855 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  have _h2000 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2001 : Nonempty Prop := inferInstance
  propLogic60 _ _ _ _ _ Shared03.fact27 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact856 : ¬(TopologyByExample.BSpace (sp60)) :=
  have _h2004 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2005 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact8 («conditional_rule.product-b-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact857 : ¬(TopologyByExample.CSpace (sp60)) :=
  have _h2008 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2009 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact16 («conditional_rule.product-c-space» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact858 : ¬(TopologyByExample.CoreCompactSpace (sp60)) :=
  have _h2012 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2013 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact20 («conditional_rule.product-core-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact859 : ¬(CompactSpace (sp60)) :=
  have _h2016 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2017 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact18 («conditional_rule.product-compact» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact860 : ¬(LocallyCompactSpace (sp60)) :=
  have _h2020 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2021 : Nonempty Prop := inferInstance
  propLogic97 _ _ _ Shared03.fact15 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact861 : ¬(PrespectralSpace (sp60)) :=
  have _h2024 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2025 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact7 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact862 : TopologyByExample.CoherentSpace (sp60) :=
  have _h2028 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2029 : Nonempty Prop := inferInstance
  propLogic119 _ _ _ _ _ Shared03.fact17 fact205 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact863 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  have _h2032 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2033 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact25 («conditional_rule.product-noetherian» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact864 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h2036 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2037 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact3 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact865 : ¬(Finite (sp60)) :=
  have _h2040 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2041 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact23 («conditional_rule.product-finite» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact866 : ¬(Countable (sp60)) :=
  have _h2044 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2045 : Nonempty Prop := inferInstance
  propLogic54 _ _ _ Shared03.fact21 («conditional_rule.product-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact867 : FirstCountableTopology (sp60) :=
  propLogic26 _ _ _ Shared03.fact24 fact450 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact868 : SecondCountableTopology (sp60) :=
  propLogic26 _ _ _ Shared03.fact11 fact449 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact869 : ¬(BaireSpace (sp60)) :=
  have _h2052 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  have _h2053 : Nonempty Prop := inferInstance
  propLogic82 _ _ _ _ _ _ _ Shared03.fact10 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact870 : T0Space (sp60) :=
  propLogic26 _ _ _ Shared03.fact28 fact204 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ErdosSpace)) (Y := (Prop)))
private theorem fact871 : ¬(TopologyByExample.TDSpace (sp50)) :=
  propLogic38 _ _ Shared02.fact354 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.RealScottSpace)))
private theorem fact872 : ¬(T1Space (sp50)) :=
  have _h2060 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.RealScottSpace)))
private theorem fact873 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2063 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact874 : ¬(T2Space (sp50)) :=
  have _h2066 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.RealScottSpace)))
private theorem fact875 : ¬(TopologyByExample.DSpace (sp50)) :=
  propLogic38 _ _ Shared02.fact332 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact876 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic38 _ _ Shared02.fact349 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.RealScottSpace)))
private theorem fact877 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic38 _ _ Shared02.fact350 («conditional_rule.open-extension-sober» (X := (TopologyByExample.RealScottSpace)))
private theorem fact878 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic38 _ _ Shared00.fact712 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.RealScottSpace)))
private theorem fact879 : TopologyByExample.ScottTopologySpace (sp50) :=
  propLogic27 _ _ Shared00.fact727 («conditional_rule.open-extension-scott» (X := (TopologyByExample.RealScottSpace)))
private theorem fact880 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic38 _ _ Shared00.fact714 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact881 : TopologyByExample.CSpace (sp50) :=
  propLogic27 _ _ Shared01.fact741 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.RealScottSpace)))
private theorem fact882 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic27 _ _ Shared01.fact743 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact883 : CompactSpace (sp50) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact884 : LocallyCompactSpace (sp50) :=
  propLogic27 _ _ Shared01.fact742 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.RealScottSpace)))
private theorem fact885 : ¬(PrespectralSpace (sp50)) :=
  propLogic38 _ _ Shared01.fact739 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
private theorem fact886 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic27 _ _ Shared00.fact717 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.RealScottSpace)))
private theorem fact887 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic38 _ _ Shared00.fact726 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.RealScottSpace)))
private theorem fact888 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2095 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.RealScottSpace)))
private theorem fact889 : ¬(Finite (sp50)) :=
  propLogic38 _ _ Shared00.fact722 («conditional_rule.open-extension-finite» (X := (TopologyByExample.RealScottSpace)))
private theorem fact890 : ¬(Countable (sp50)) :=
  propLogic38 _ _ Shared00.fact711 («conditional_rule.open-extension-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact891 : FirstCountableTopology (sp50) :=
  propLogic27 _ _ Shared01.fact750 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact892 : SecondCountableTopology (sp50) :=
  propLogic27 _ _ Shared01.fact749 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.RealScottSpace)))
private theorem fact893 : ¬(BaireSpace (sp50)) :=
  propLogic38 _ _ Shared01.fact733 («conditional_rule.open-extension-baire» (X := (TopologyByExample.RealScottSpace)))
private theorem fact894 : T0Space (sp50) :=
  propLogic27 _ _ Shared02.fact348 («conditional_rule.open-extension-t0» (X := (TopologyByExample.RealScottSpace)))
private theorem fact895 : T1Space (ℕ → ℚ) :=
  propLogic27 _ _ Shared02.fact618 («conditional_rule.countable-power-t1» (X := (ℚ)))
private theorem fact896 : TopologyByExample.TDSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → ℚ)))
private theorem fact897 : T2Space (ℕ → ℚ) :=
  propLogic27 _ _ Shared02.fact601 («conditional_rule.countable-power-t2» (X := (ℚ)))
private theorem fact898 : TopologyByExample.KCSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact897 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → ℚ)))
private theorem fact899 : TopologyByExample.DSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ → ℚ)))
private theorem fact900 : TopologyByExample.WellFilteredSpace (ℕ → ℚ) :=
  propLogic4 _ _ fact898 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ → ℚ)))
private theorem fact901 : TopologyByExample.SoberSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact897 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ → ℚ)))
private theorem fact902 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
private theorem fact903 : ¬(Subsingleton ℚ) :=
  have _h2128 : Nonempty ℚ := inferInstance
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
private theorem fact904 : ¬(TopologyByExample.ArcConnectedSpace ℚ) :=
  propLogic2 _ _ _ Shared02.fact598 fact903 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℚ)))
private theorem fact905 : ¬(TopologyByExample.PathPreconnectedSpace ℚ) :=
  propLogic10 _ _ _ Shared02.fact601 fact904 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (ℚ)))
private theorem fact906 : ¬(LocallyPathConnectedSpace (ℕ → ℚ)) :=
  propLogic33 _ _ _ fact905 («conditional_rule.countable-power-locally-path-connected» (X := (ℚ)))
private theorem fact907 : ¬(AlexandrovDiscrete (ℕ → ℚ)) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → ℚ)))
private theorem fact908 : ¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ)) :=
  propLogic10 _ _ _ fact896 fact907 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → ℚ)))
private theorem fact909 : ¬(WeaklyLocallyCompactSpace (ℕ → ℚ)) :=
  propLogic96 _ _ Shared02.fact808 («conditional_rule.countable-power-weakly-locally-compact» (X := (ℚ)))
private theorem fact910 : ¬(LocallyCompactSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact909 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → ℚ)))
private theorem fact911 : ¬(TopologyByExample.CSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact912 : ¬(TopologyByExample.BSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact911 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → ℚ)))
private theorem fact913 : ¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ)) :=
  propLogic9 _ _ _ fact901 fact910 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact914 : ¬(CompactSpace (ℕ → ℚ)) :=
  propLogic38 _ _ Shared02.fact808 («conditional_rule.countable-power-compact» (X := (ℚ)))
private theorem fact915 : ¬(PrespectralSpace (ℕ → ℚ)) :=
  propLogic0 _ _ fact910 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℕ → ℚ)))
private theorem fact916 : TopologyByExample.CoherentSpace (ℕ → ℚ) :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → ℚ)))
private theorem fact917 : ¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ)) :=
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ → ℚ)))
private theorem fact918 : ZeroDimensionalSpace (ℕ → ℚ) :=
  propLogic27 _ _ Shared01.fact890 («conditional_rule.countable-power-zero-dimensional» (X := (ℚ)))
private theorem fact919 : ¬(Finite (ℕ → ℚ)) :=
  propLogic1 _ _ fact914 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℕ → ℚ)))
private theorem fact920 : ¬(SigmaCompactSpace (ℕ → ℚ)) :=
  propLogic96 _ _ Shared02.fact808 («conditional_rule.countable-power-sigma-compact» (X := (ℚ)))
private theorem fact921 : ¬(Countable (ℕ → ℚ)) :=
  propLogic0 _ _ fact920 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℚ)))
private theorem fact922 : FirstCountableTopology (ℕ → ℚ) :=
  propLogic27 _ _ Shared02.fact805 («conditional_rule.countable-power-first-countable» (X := (ℚ)))
private theorem fact923 : SecondCountableTopology (ℕ → ℚ) :=
  propLogic27 _ _ Shared02.fact814 («conditional_rule.countable-power-second-countable» (X := (ℚ)))
private theorem fact924 : ¬(¬ IsMeagre (Set.univ : Set ℚ)) :=
  propLogic50 _ _ _ _ Shared02.fact598 Shared02.fact618 fact902 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (ℚ)) (h3 := h3))
private theorem fact925 : ¬(¬ IsMeagre (Set.univ : Set (ℕ → ℚ))) :=
  propLogic31 _ _ fact924 («conditional_rule.countable-power-second-category» (X := (ℚ)))
private theorem fact926 : ¬(BaireSpace (ℕ → ℚ)) :=
  have _h2171 : Nonempty (ℕ → ℚ) := inferInstance
  propLogic0 _ _ fact925 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (ℕ → ℚ)))
private theorem fact927 : T0Space (ℕ → ℚ) :=
  propLogic27 _ _ Shared02.fact632 («conditional_rule.countable-power-t0» (X := (ℚ)))
private theorem fact928 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact929 : ¬(T1Space (sp15)) :=
  propLogic54 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact930 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact931 : ¬(T2Space (sp15)) :=
  propLogic54 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact932 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic44 _ _ _ Shared03.fact504 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact933 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic55 _ _ _ fact932 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact934 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic44 _ _ _ Shared03.fact520 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact935 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic55 _ _ _ fact934 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact936 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic44 _ _ _ Shared03.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact937 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic55 _ _ _ fact936 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact938 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic54 _ _ _ Shared03.fact725 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact939 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact813 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic55 _ _ _ fact939 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact941 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact942 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic55 _ _ _ fact941 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact943 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact792 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic55 _ _ _ fact943 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact945 : ¬(TopologyByExample.CoreCompactSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact801 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact946 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic55 _ _ _ fact945 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact947 : CompactSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact494 Shared02.fact796 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact948 : CompactSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact468 fact947 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact949 : ¬(LocallyCompactSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact807 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact950 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic55 _ _ _ fact949 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact951 : ¬(PrespectralSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact798 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact952 : ¬(PrespectralSpace (sp15)) :=
  propLogic55 _ _ _ fact951 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact953 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic64 _ _ _ Shared02.fact247 Shared02.fact795 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact954 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic63 _ _ _ Shared03.fact338 fact953 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic41 _ _ _ Shared02.fact810 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact956 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic55 _ _ _ fact955 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact957 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic54 _ _ _ Shared03.fact770 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact958 : ¬(Finite (sp15)) :=
  propLogic54 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact959 : Countable (sp42) :=
  propLogic64 _ _ _ Shared03.fact516 Shared02.fact802 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact960 : Countable (sp15) :=
  propLogic63 _ _ _ Shared03.fact352 fact959 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact961 : FirstCountableTopology (sp42) :=
  propLogic64 _ _ _ Shared03.fact508 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact962 : FirstCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared03.fact478 fact961 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact963 : SecondCountableTopology (sp42) :=
  propLogic64 _ _ _ Shared03.fact517 Shared02.fact815 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact964 : SecondCountableTopology (sp15) :=
  propLogic63 _ _ _ Shared03.fact477 fact963 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact965 : ¬(BaireSpace (sp42)) :=
  propLogic44 _ _ _ Shared03.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact966 : ¬(BaireSpace (sp15)) :=
  propLogic55 _ _ _ fact965 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact967 : T0Space (sp42) :=
  propLogic64 _ _ _ Shared03.fact519 Shared02.fact818 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact968 : T0Space (sp15) :=
  propLogic63 _ _ _ Shared03.fact387 fact967 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact969 : TopologyByExample.TDSpace (sp42) :=
  propLogic64 _ _ _ Shared03.fact523 Shared02.fact817 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact970 : ¬(T1Space (sp42)) :=
  propLogic44 _ _ _ Shared03.fact526 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact971 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic44 _ _ _ Shared02.fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact972 : ¬(T2Space (sp42)) :=
  propLogic44 _ _ _ Shared02.fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact973 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic41 _ _ _ Shared02.fact787 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact974 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic44 _ _ _ Shared02.fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact975 : ¬(Finite (sp42)) :=
  propLogic44 _ _ _ Shared02.fact254 («conditional_rule.sum-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact976 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact631 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact977 : ¬(T1Space (sp28)) :=
  propLogic66 _ _ _ Shared03.fact635 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact978 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact624 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact979 : ¬(T2Space (sp28)) :=
  propLogic66 _ _ _ Shared03.fact637 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact980 : TopologyByExample.DSpace (sp28) :=
  propLogic65 _ _ _ Shared02.fact804 Shared03.fact615 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact981 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact638 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact982 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact630 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact983 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic66 _ _ _ Shared03.fact590 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact984 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact628 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact985 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact597 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact986 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact603 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact987 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic67 _ _ _ Shared02.fact801 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact988 : CompactSpace (sp28) :=
  propLogic65 _ _ _ Shared02.fact796 Shared03.fact608 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact989 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic67 _ _ _ Shared02.fact807 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact990 : ¬(PrespectralSpace (sp28)) :=
  propLogic67 _ _ _ Shared02.fact798 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact991 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic65 _ _ _ Shared02.fact795 Shared03.fact606 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact992 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic67 _ _ _ Shared02.fact810 («conditional_rule.sum-noetherian» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact993 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact641 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact994 : ¬(Finite (sp28)) :=
  propLogic66 _ _ _ Shared03.fact619 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact995 : Countable (sp28) :=
  propLogic65 _ _ _ Shared02.fact802 Shared03.fact614 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : FirstCountableTopology (sp28) :=
  propLogic65 _ _ _ Shared02.fact806 Shared03.fact622 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : SecondCountableTopology (sp28) :=
  propLogic65 _ _ _ Shared02.fact815 Shared03.fact629 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(BaireSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact602 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : T0Space (sp28) :=
  propLogic65 _ _ _ Shared02.fact818 Shared03.fact633 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension ℚ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : TopologyByExample.TDSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact626 Shared02.fact817 («conditional_rule.sum-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1001 : ¬(T1Space (sp57)) :=
  propLogic41 _ _ _ Shared02.fact819 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1002 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact623 («conditional_rule.sum-kc-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1003 : ¬(T2Space (sp57)) :=
  propLogic44 _ _ _ Shared03.fact636 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1004 : TopologyByExample.DSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact592 Shared02.fact804 («conditional_rule.sum-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1005 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact593 («conditional_rule.sum-well-filtered» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1006 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact594 («conditional_rule.sum-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1007 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic44 _ _ _ Shared03.fact589 («conditional_rule.sum-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1008 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact627 («conditional_rule.sum-scott» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1009 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact596 («conditional_rule.sum-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1010 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact595 («conditional_rule.sum-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1011 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact801 («conditional_rule.sum-core-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1012 : CompactSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact607 Shared02.fact796 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1013 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact807 («conditional_rule.sum-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1014 : ¬(PrespectralSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact798 («conditional_rule.sum-compact-open-basis» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1015 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared02.fact286 Shared02.fact795 («conditional_rule.sum-coherent» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1016 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic41 _ _ _ Shared02.fact810 («conditional_rule.sum-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1017 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact640 («conditional_rule.sum-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1018 : ¬(Finite (sp57)) :=
  propLogic44 _ _ _ Shared03.fact618 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1019 : Countable (sp57) :=
  propLogic64 _ _ _ Shared03.fact598 Shared02.fact802 («conditional_rule.sum-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1020 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact621 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1021 : SecondCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact620 Shared02.fact815 («conditional_rule.sum-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1022 : ¬(BaireSpace (sp57)) :=
  propLogic44 _ _ _ Shared03.fact601 («conditional_rule.sum-baire» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1023 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared03.fact632 Shared02.fact818 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1024 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact384 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1025 : ¬(T1Space (sp39)) :=
  propLogic44 _ _ _ Shared03.fact634 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1026 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact752 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1027 : ¬(T2Space (sp39)) :=
  propLogic44 _ _ _ Shared03.fact766 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1028 : TopologyByExample.DSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact356 Shared02.fact804 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1029 : TopologyByExample.WellFilteredSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact394 Shared02.fact821 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1030 : TopologyByExample.SoberSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact393 Shared02.fact816 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1031 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic44 _ _ _ Shared03.fact725 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1032 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact813 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1033 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1034 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact792 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1035 : ¬(TopologyByExample.CoreCompactSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact801 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1036 : CompactSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact468 Shared02.fact796 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1037 : ¬(LocallyCompactSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact807 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1038 : ¬(PrespectralSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact798 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1039 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact338 Shared02.fact795 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1040 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact810 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1041 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic44 _ _ _ Shared03.fact770 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1042 : ¬(Finite (sp39)) :=
  propLogic44 _ _ _ Shared03.fact748 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1043 : Countable (sp39) :=
  propLogic64 _ _ _ Shared03.fact352 Shared02.fact802 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1044 : FirstCountableTopology (sp39) :=
  propLogic64 _ _ _ Shared03.fact478 Shared02.fact806 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1045 : SecondCountableTopology (sp39) :=
  propLogic64 _ _ _ Shared03.fact477 Shared02.fact815 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1046 : ¬(BaireSpace (sp39)) :=
  propLogic41 _ _ _ Shared02.fact791 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1047 : T0Space (sp39) :=
  propLogic64 _ _ _ Shared03.fact387 Shared02.fact818 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.OpenExtension ℚ)))
private theorem fact1048 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic79 _ _ fact34 («conditional_rule.closed-extension-t-d» (X := (sp21)))
private theorem fact1049 : ¬(T1Space (sp3)) :=
  have h2419 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2419
  have _h2418 : Nonempty (sp21) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact1050 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h2423 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2423
  have _h2422 : Nonempty (sp21) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact1051 : ¬(T2Space (sp3)) :=
  have h2427 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2427
  have _h2426 : Nonempty (sp21) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact1052 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic79 _ _ fact38 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact1053 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic79 _ _ fact39 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact1054 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic79 _ _ fact40 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact1055 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact41 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic94 _ _ _ fact42 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact1057 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic79 _ _ fact43 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact1058 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic79 _ _ fact44 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact1059 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic69 _ _ fact46 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact1060 : ¬(CompactSpace (sp3)) :=
  propLogic79 _ _ fact47 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact1061 : LocallyCompactSpace (sp3) :=
  propLogic69 _ _ fact49 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact1062 : ¬(PrespectralSpace (sp3)) :=
  propLogic79 _ _ fact50 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact1063 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic79 _ _ fact51 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact1064 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic79 _ _ fact52 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact1065 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h2457 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h2457
  have _h2456 : Nonempty (sp21) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact1066 : ¬(Finite (sp3)) :=
  propLogic79 _ _ fact54 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact1067 : ¬(Countable (sp3)) :=
  propLogic79 _ _ fact55 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact1068 : ¬(FirstCountableTopology (sp3)) :=
  propLogic79 _ _ fact56 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact1069 : ¬(SecondCountableTopology (sp3)) :=
  propLogic79 _ _ fact57 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact1070 : BaireSpace (sp3) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact1071 : T0Space (sp3) :=
  propLogic69 _ _ fact59 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact1072 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact466 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1073 : ¬(T1Space (sp11)) :=
  propLogic66 _ _ _ Shared00.fact469 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1074 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact460 («conditional_rule.sum-kc-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1075 : ¬(T2Space (sp11)) :=
  propLogic66 _ _ _ Shared00.fact470 («conditional_rule.sum-t2» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1076 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact457 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1077 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact471 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1078 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact464 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1079 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic66 _ _ _ Shared00.fact438 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1080 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact462 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1081 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact441 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1082 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact448 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1083 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact989 Shared00.fact455 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1084 : CompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact987 Shared00.fact452 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1085 : LocallyCompactSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact988 Shared00.fact461 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1086 : ¬(PrespectralSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact719 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1087 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact695 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1088 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic67 _ _ _ Shared02.fact993 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1089 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic66 _ _ _ Shared00.fact472 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1090 : ¬(Finite (sp11)) :=
  propLogic66 _ _ _ Shared00.fact458 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1091 : ¬(Countable (sp11)) :=
  propLogic66 _ _ _ Shared00.fact456 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1092 : ¬(FirstCountableTopology (sp11)) :=
  propLogic66 _ _ _ Shared00.fact459 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1093 : ¬(SecondCountableTopology (sp11)) :=
  propLogic66 _ _ _ Shared00.fact463 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1094 : BaireSpace (sp11) :=
  propLogic65 _ _ _ Shared02.fact734 Shared00.fact447 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1095 : T0Space (sp11) :=
  propLogic65 _ _ _ Shared02.fact730 Shared00.fact468 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := (sp34)))
private theorem fact1096 : CompactSpace (sp52) :=
  propLogic26 _ _ _ Shared02.fact987 Shared01.fact583 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1097 : TopologyByExample.TDSpace (sp8) :=
  propLogic65 _ _ _ Shared00.fact990 Shared00.fact379 («conditional_rule.sum-t-d» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1098 : ¬(T1Space (sp8)) :=
  propLogic66 _ _ _ Shared00.fact383 («conditional_rule.sum-t1» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1099 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact364 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1100 : ¬(T2Space (sp8)) :=
  propLogic66 _ _ _ Shared00.fact385 («conditional_rule.sum-t2» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1101 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact356 («conditional_rule.sum-d-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1102 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1103 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact376 («conditional_rule.sum-sober» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1104 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic66 _ _ _ Shared00.fact329 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1105 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact369 («conditional_rule.sum-scott» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1106 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact332 («conditional_rule.sum-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1107 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1108 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic65 _ _ _ Shared00.fact1004 Shared00.fact352 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1109 : ¬(CompactSpace (sp8)) :=
  propLogic67 _ _ _ Shared00.fact997 («conditional_rule.sum-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1110 : LocallyCompactSpace (sp8) :=
  propLogic65 _ _ _ Shared00.fact1002 Shared00.fact365 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1111 : PrespectralSpace (sp8) :=
  propLogic65 _ _ _ Shared00.fact1003 Shared00.fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1112 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact367 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1114 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic66 _ _ _ Shared00.fact387 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1115 : ¬(Finite (sp8)) :=
  propLogic66 _ _ _ Shared00.fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1116 : ¬(Countable (sp8)) :=
  propLogic66 _ _ _ Shared00.fact354 («conditional_rule.sum-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1117 : ¬(FirstCountableTopology (sp8)) :=
  propLogic67 _ _ _ Shared00.fact985 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1118 : ¬(SecondCountableTopology (sp8)) :=
  propLogic66 _ _ _ Shared00.fact372 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1119 : BaireSpace (sp8) :=
  propLogic65 _ _ _ Shared00.fact994 Shared00.fact338 («conditional_rule.sum-baire» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1120 : T0Space (sp8) :=
  propLogic65 _ _ _ Shared00.fact1012 Shared00.fact381 («conditional_rule.sum-t0» (X := (TopologyByExample.ThomasPlank)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1121 : TopologyByExample.TDSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact990 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1122 : T1Space (sp38) :=
  propLogic26 _ _ _ Shared00.fact989 Shared03.fact431 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1123 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h2574 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2575 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic59 _ _ _ Shared03.fact510 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1124 : ¬(T2Space (sp38)) :=
  have _h2578 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2579 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact528 («conditional_rule.product-t2» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1125 : TopologyByExample.DSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact1008 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1126 : TopologyByExample.SoberSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact1011 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1127 : TopologyByExample.WellFilteredSpace (sp38) :=
  propLogic4 _ _ fact1126 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp38)))
private theorem fact1128 : ¬(AlexandrovDiscrete (sp38)) :=
  have _h2588 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2589 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact455 («conditional_rule.product-alexandrov» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1129 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  have _h2592 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2593 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic80 _ _ _ _ _ Shared03.fact481 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1130 : ¬(TopologyByExample.BSpace (sp38)) :=
  have _h2596 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact458 («conditional_rule.product-b-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1131 : ¬(TopologyByExample.CSpace (sp38)) :=
  have _h2600 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2601 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact457 («conditional_rule.product-c-space» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1132 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact1004 Shared03.fact429 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1133 : ¬(CompactSpace (sp38)) :=
  have _h2606 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2607 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ Shared00.fact997 («conditional_rule.product-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1134 : LocallyCompactSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact1002 Shared03.fact428 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1135 : PrespectralSpace (sp38) :=
  propLogic26 _ _ _ Shared00.fact1003 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1136 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  have _h2614 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ Shared03.fact424 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1137 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  have _h2618 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2619 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact513 («conditional_rule.product-noetherian» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1138 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h2622 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2623 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact453 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1139 : ¬(Finite (sp38)) :=
  have _h2626 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2627 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact506 («conditional_rule.product-finite» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1140 : ¬(Countable (sp38)) :=
  have _h2630 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2631 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact502 («conditional_rule.product-countable» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1141 : ¬(FirstCountableTopology (sp38)) :=
  have _h2634 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic31 _ _ Shared00.fact985 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1142 : ¬(SecondCountableTopology (sp38)) :=
  have _h2637 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic31 _ _ Shared00.fact1010 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1143 : BaireSpace (sp38) :=
  have _h2640 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  have _h2641 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ _ _ _ _ Shared00.fact994 Shared03.fact428 Shared03.fact461 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1144 : T0Space (sp38) :=
  propLogic26 _ _ _ Shared00.fact1012 Shared03.fact441 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ThomasPlank)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1145 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic67 _ _ _ Shared02.fact752 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1146 : ¬(T1Space (sp7)) :=
  propLogic66 _ _ _ Shared00.fact383 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1147 : ¬(TopologyByExample.KCSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact364 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1148 : ¬(T2Space (sp7)) :=
  propLogic66 _ _ _ Shared00.fact385 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1149 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact356 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1150 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact386 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1151 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact376 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1152 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic66 _ _ _ Shared00.fact329 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1153 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact369 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1154 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact332 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1155 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact339 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1156 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact586 Shared00.fact352 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1157 : CompactSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact583 Shared00.fact344 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1158 : LocallyCompactSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact737 Shared00.fact365 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1159 : PrespectralSpace (sp7) :=
  propLogic65 _ _ _ Shared02.fact736 Shared00.fact347 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1160 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact341 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1161 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact367 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1162 : ¬(ZeroDimensionalSpace (sp7)) :=
  propLogic66 _ _ _ Shared00.fact387 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1163 : ¬(Finite (sp7)) :=
  propLogic66 _ _ _ Shared00.fact358 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1164 : ¬(Countable (sp7)) :=
  propLogic66 _ _ _ Shared00.fact354 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1165 : ¬(FirstCountableTopology (sp7)) :=
  propLogic67 _ _ _ Shared01.fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1166 : ¬(SecondCountableTopology (sp7)) :=
  propLogic66 _ _ _ Shared00.fact372 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1167 : BaireSpace (sp7) :=
  propLogic65 _ _ _ Shared01.fact895 Shared00.fact338 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1168 : T0Space (sp7) :=
  propLogic65 _ _ _ Shared02.fact744 Shared00.fact381 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h2694 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2695 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact892 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1170 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h2698 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2699 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic46 _ _ _ _ _ Shared01.fact900 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h2702 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2703 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact894 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2706 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2707 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact893 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1173 : CompactSpace (sp46) :=
  propLogic11 _ _ _ Shared03.fact737 Shared01.fact583 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1174 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h2712 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2713 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared03.fact755 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1175 : ¬(Finite (sp46)) :=
  have _h2716 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2717 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared00.fact308 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1176 : ¬(Countable (sp46)) :=
  have _h2720 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  have _h2721 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared02.fact742 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1177 : ¬(SecondCountableTopology (sp46)) :=
  have _h2724 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic31 _ _ Shared01.fact901 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact1178 : TopologyByExample.TDSpace (sp53) :=
  propLogic27 _ _ Shared00.fact990 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1179 : ¬(T1Space (sp53)) :=
  have _h2729 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1180 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2732 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1181 : ¬(T2Space (sp53)) :=
  have _h2735 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1182 : TopologyByExample.DSpace (sp53) :=
  propLogic27 _ _ Shared00.fact1008 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1183 : TopologyByExample.KCSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ Shared00.fact988 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1184 : TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank :=
  propLogic4 _ _ fact1183 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1185 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic27 _ _ fact1184 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1186 : TopologyByExample.SoberSpace (sp53) :=
  propLogic27 _ _ Shared00.fact1011 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1187 : ¬(AlexandrovDiscrete (sp53)) :=
  propLogic31 _ _ Shared00.fact986 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1188 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  propLogic95 _ _ _ Shared00.fact1009 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1189 : ¬(TopologyByExample.BSpace (sp53)) :=
  propLogic38 _ _ Shared00.fact992 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1190 : ¬(TopologyByExample.CSpace (sp53)) :=
  propLogic38 _ _ Shared00.fact991 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1191 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic27 _ _ Shared00.fact1004 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1192 : ¬(CompactSpace (sp53)) :=
  propLogic38 _ _ Shared00.fact997 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1193 : LocallyCompactSpace (sp53) :=
  propLogic27 _ _ Shared00.fact1002 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1194 : PrespectralSpace (sp53) :=
  propLogic27 _ _ Shared00.fact1003 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1195 : TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank :=
  propLogic3 _ _ fact1183 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1196 : TopologyByExample.CoherentSpace (sp53) :=
  propLogic27 _ _ fact1195 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank) :=
  propLogic1 _ _ Shared00.fact997 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  propLogic38 _ _ fact1197 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1199 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2772 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1200 : ¬(Finite TopologyByExample.ThomasPlank) :=
  propLogic0 _ _ Shared00.fact1010 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1201 : ¬(Finite (sp53)) :=
  propLogic38 _ _ fact1200 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1202 : ¬(Countable (sp53)) :=
  propLogic38 _ _ Shared00.fact1007 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1203 : ¬(FirstCountableTopology (sp53)) :=
  propLogic38 _ _ Shared00.fact985 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1204 : ¬(SecondCountableTopology (sp53)) :=
  propLogic38 _ _ Shared00.fact1010 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1205 : BaireSpace (sp53) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1206 : T0Space (sp53) :=
  propLogic27 _ _ Shared00.fact1012 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1207 : TopologyByExample.TDSpace (sp54) :=
  propLogic27 _ _ Shared00.fact990 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1208 : ¬(T1Space (sp54)) :=
  have _h2791 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1209 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2794 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1210 : ¬(T2Space (sp54)) :=
  have _h2797 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1211 : TopologyByExample.DSpace (sp54) :=
  propLogic27 _ _ Shared00.fact1008 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1212 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic27 _ _ fact1184 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1213 : TopologyByExample.SoberSpace (sp54) :=
  propLogic27 _ _ Shared00.fact1011 («conditional_rule.open-extension-sober» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1214 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic38 _ _ Shared00.fact986 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1215 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic38 _ _ Shared00.fact1009 («conditional_rule.open-extension-scott» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1216 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact992 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1217 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic38 _ _ Shared00.fact991 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1218 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic27 _ _ Shared00.fact1004 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1219 : CompactSpace (sp54) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1220 : LocallyCompactSpace (sp54) :=
  propLogic27 _ _ Shared00.fact1002 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1221 : PrespectralSpace (sp54) :=
  propLogic27 _ _ Shared00.fact1003 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1222 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic27 _ _ fact1195 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1223 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic38 _ _ fact1197 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1224 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2826 : Nonempty TopologyByExample.ThomasPlank := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1225 : ¬(Finite (sp54)) :=
  propLogic38 _ _ fact1200 («conditional_rule.open-extension-finite» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1226 : ¬(Countable (sp54)) :=
  propLogic38 _ _ Shared00.fact1007 («conditional_rule.open-extension-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1227 : ¬(FirstCountableTopology (sp54)) :=
  propLogic38 _ _ Shared00.fact985 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1228 : ¬(SecondCountableTopology (sp54)) :=
  propLogic38 _ _ Shared00.fact1010 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1229 : BaireSpace (sp54) :=
  propLogic27 _ _ Shared00.fact994 («conditional_rule.open-extension-baire» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1230 : T0Space (sp54) :=
  propLogic27 _ _ Shared00.fact1012 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ThomasPlank)))
private theorem fact1231 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic79 _ _ fact555 («conditional_rule.closed-extension-t-d» (X := (sp25)))
private theorem fact1232 : ¬(T1Space (sp4)) :=
  have h2845 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2845
  have h2846 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2846
  have h2844 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2844
  have _h2843 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp25)))
private theorem fact1233 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have h2851 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2851
  have h2852 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2852
  have h2850 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2850
  have _h2849 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp25)))
private theorem fact1234 : ¬(T2Space (sp4)) :=
  have h2857 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2857
  have h2858 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2858
  have h2856 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2856
  have _h2855 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp25)))
private theorem fact1235 : TopologyByExample.DSpace (sp4) :=
  propLogic69 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp25)))
private theorem fact1236 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic79 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp25)))
private theorem fact1237 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic79 _ _ fact562 («conditional_rule.closed-extension-sober» (X := (sp25)))
private theorem fact1238 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic93 _ _ fact563 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp25)))
private theorem fact1239 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic94 _ _ _ fact564 («conditional_rule.closed-extension-scott» (X := (sp25)))
private theorem fact1240 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic79 _ _ fact565 («conditional_rule.closed-extension-b-space» (X := (sp25)))
private theorem fact1241 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic79 _ _ fact566 («conditional_rule.closed-extension-c-space» (X := (sp25)))
private theorem fact1242 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic79 _ _ fact568 («conditional_rule.closed-extension-core-compact» (X := (sp25)))
private theorem fact1243 : ¬(CompactSpace (sp4)) :=
  propLogic79 _ _ fact570 («conditional_rule.closed-extension-compact» (X := (sp25)))
private theorem fact1244 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic79 _ _ fact572 («conditional_rule.closed-extension-locally-compact» (X := (sp25)))
private theorem fact1245 : ¬(PrespectralSpace (sp4)) :=
  propLogic79 _ _ fact574 («conditional_rule.closed-extension-compact-open-basis» (X := (sp25)))
private theorem fact1246 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic79 _ _ fact576 («conditional_rule.closed-extension-coherent» (X := (sp25)))
private theorem fact1247 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic79 _ _ fact578 («conditional_rule.closed-extension-noetherian» (X := (sp25)))
private theorem fact1248 : ¬(ZeroDimensionalSpace (sp4)) :=
  have h2889 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2889
  have h2890 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2890
  have h2888 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2888
  have _h2887 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact1249 : ¬(Finite (sp4)) :=
  propLogic79 _ _ fact580 («conditional_rule.closed-extension-finite» (X := (sp25)))
private theorem fact1250 : ¬(Countable (sp4)) :=
  propLogic79 _ _ fact582 («conditional_rule.closed-extension-countable» (X := (sp25)))
private theorem fact1251 : FirstCountableTopology (sp4) :=
  propLogic69 _ _ fact584 («conditional_rule.closed-extension-first-countable» (X := (sp25)))
private theorem fact1252 : SecondCountableTopology (sp4) :=
  propLogic69 _ _ fact586 («conditional_rule.closed-extension-second-countable» (X := (sp25)))
private theorem fact1253 : BaireSpace (sp4) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp25)))
private theorem fact1254 : T0Space (sp4) :=
  propLogic69 _ _ fact589 («conditional_rule.closed-extension-t0» (X := (sp25)))
private theorem fact1255 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic38 _ _ fact655 («conditional_rule.closed-extension-t-d» (X := (sp6)))
private theorem fact1256 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1255 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp0)))
private theorem fact1257 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic38 _ _ fact670 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1258 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1257 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1259 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp6)))
private theorem fact1260 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp6)) :=
  have h2919 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2919
  have h2920 : Nonempty ℚ := inferInstance
  let : Nonempty ℚ := h2920
  have h2918 : Nonempty (sp63) := inferInstance
  let : Nonempty (sp63) := h2918
  have _h2917 : Nonempty (sp25) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp25)))
private theorem fact1261 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic31 _ _ fact1260 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp6)))
private theorem fact1262 : ¬(T2Space (sp0)) :=
  propLogic21 _ _ _ fact1259 fact1261 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1263 : TopologyByExample.DSpace (sp0) :=
  propLogic27 _ _ fact659 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1264 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic38 _ _ fact660 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1265 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic38 _ _ fact661 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1266 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic31 _ _ fact662 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1267 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic95 _ _ _ fact663 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1268 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic38 _ _ fact664 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1269 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic38 _ _ fact665 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1270 : ¬(TopologyByExample.CoreCompactSpace (sp0)) :=
  propLogic38 _ _ fact666 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1271 : CompactSpace (sp0) :=
  propLogic27 _ _ fact667 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1272 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic38 _ _ fact668 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1273 : ¬(PrespectralSpace (sp0)) :=
  propLogic38 _ _ fact669 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic38 _ _ fact671 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1275 : LocallyPathConnectedSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp6)))
private theorem fact1276 : LocallyConnectedSpace (sp0) :=
  propLogic3 _ _ fact1275 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp0)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic17 _ _ _ fact1276 fact1266 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp0)))
private theorem fact1278 : ¬(Finite (sp0)) :=
  propLogic38 _ _ fact673 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1279 : ¬(Countable (sp0)) :=
  propLogic38 _ _ fact674 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1280 : FirstCountableTopology (sp0) :=
  propLogic27 _ _ fact675 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1281 : SecondCountableTopology (sp0) :=
  propLogic27 _ _ fact676 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1282 : BaireSpace (sp0) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1283 : T0Space (sp0) :=
  propLogic27 _ _ fact678 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1284 : TopologyByExample.TDSpace (sp9) :=
  propLogic69 _ _ fact680 («conditional_rule.closed-extension-t-d» (X := (sp29)))
private theorem fact1285 : ¬(T1Space (sp9)) :=
  have h2971 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2971
  have h2970 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2971
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2970
  have _h2969 : Nonempty (sp29) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have h2976 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2976
  have h2975 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2976
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2975
  have _h2974 : Nonempty (sp29) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1287 : ¬(T2Space (sp9)) :=
  have h2981 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2981
  have h2980 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2981
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2980
  have _h2979 : Nonempty (sp29) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1288 : TopologyByExample.DSpace (sp9) :=
  propLogic69 _ _ fact686 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1289 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic79 _ _ fact687 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1290 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic79 _ _ fact688 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic93 _ _ fact689 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic94 _ _ _ fact690 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic79 _ _ fact691 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1294 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic79 _ _ fact692 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1295 : ¬(TopologyByExample.CoreCompactSpace (sp9)) :=
  propLogic79 _ _ fact694 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1296 : CompactSpace (sp9) :=
  propLogic69 _ _ fact696 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1297 : ¬(LocallyCompactSpace (sp9)) :=
  propLogic79 _ _ fact698 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1298 : ¬(PrespectralSpace (sp9)) :=
  propLogic79 _ _ fact700 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1299 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic79 _ _ fact702 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic79 _ _ fact704 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp9)) :=
  have h3012 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3012
  have h3011 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3012
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3011
  have _h3010 : Nonempty (sp29) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1302 : ¬(Finite (sp9)) :=
  propLogic79 _ _ fact706 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1303 : ¬(Countable (sp9)) :=
  propLogic79 _ _ fact708 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1304 : FirstCountableTopology (sp9) :=
  propLogic69 _ _ fact710 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1305 : SecondCountableTopology (sp9) :=
  propLogic69 _ _ fact712 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1306 : BaireSpace (sp9) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1307 : T0Space (sp9) :=
  propLogic69 _ _ fact715 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1308 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic79 _ _ Shared02.fact355 («conditional_rule.closed-extension-t-d» (X := (sp35)))
private theorem fact1309 : ¬(T1Space (sp13)) :=
  have h3030 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3030
  have h3031 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3031
  have _h3029 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1310 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h3035 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3035
  have h3036 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3036
  have _h3034 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1311 : ¬(T2Space (sp13)) :=
  have h3040 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3040
  have h3041 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3041
  have _h3039 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1312 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic79 _ _ Shared02.fact333 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1313 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic79 _ _ Shared02.fact361 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1314 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic79 _ _ Shared02.fact351 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1315 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic93 _ _ Shared01.fact731 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1316 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic94 _ _ _ Shared01.fact756 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1317 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic79 _ _ Shared01.fact732 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1318 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic79 _ _ Shared01.fact735 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1319 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic69 _ _ Shared01.fact744 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1320 : ¬(CompactSpace (sp13)) :=
  propLogic79 _ _ Shared01.fact738 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1321 : LocallyCompactSpace (sp13) :=
  propLogic69 _ _ Shared01.fact754 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1322 : ¬(PrespectralSpace (sp13)) :=
  propLogic79 _ _ Shared01.fact740 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1323 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic79 _ _ Shared02.fact322 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1324 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic79 _ _ Shared01.fact755 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1325 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h3071 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3071
  have h3072 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3072
  have _h3070 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1326 : ¬(Finite (sp13)) :=
  propLogic79 _ _ Shared01.fact748 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1327 : ¬(Countable (sp13)) :=
  propLogic79 _ _ Shared01.fact745 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1328 : FirstCountableTopology (sp13) :=
  propLogic69 _ _ Shared01.fact751 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1329 : SecondCountableTopology (sp13) :=
  propLogic69 _ _ Shared01.fact757 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1330 : BaireSpace (sp13) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1331 : T0Space (sp13) :=
  propLogic69 _ _ Shared02.fact358 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1332 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic38 _ _ fact775 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1333 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic38 _ _ fact779 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1334 : ¬(T1Space (sp1)) :=
  propLogic1 _ _ fact1333 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp1)))
private theorem fact1335 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic38 _ _ fact790 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp1)) :=
  propLogic1 _ _ fact1335 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp1)))
private theorem fact1337 : TopologyByExample.PathPreconnectedSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1338 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have h3102 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  let : Nonempty TopologyByExample.RealScottSpace := h3102
  have h3103 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h3103
  have _h3101 : Nonempty (sp35) := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp35)))
private theorem fact1339 : ¬(TopologyByExample.ArcConnectedSpace (sp1)) :=
  propLogic31 _ _ fact1338 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1340 : ¬(T2Space (sp1)) :=
  propLogic21 _ _ _ fact1337 fact1339 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp1)))
private theorem fact1341 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic38 _ _ fact780 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1342 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic38 _ _ fact781 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic31 _ _ fact782 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic95 _ _ _ fact783 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic38 _ _ fact784 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic38 _ _ fact785 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1347 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic27 _ _ fact786 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1348 : CompactSpace (sp1) :=
  propLogic27 _ _ fact787 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1349 : LocallyCompactSpace (sp1) :=
  propLogic27 _ _ fact788 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1350 : ¬(PrespectralSpace (sp1)) :=
  propLogic38 _ _ fact789 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1351 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic38 _ _ fact791 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1352 : ¬(ZeroDimensionalSpace (sp1)) :=
  propLogic21 _ _ _ fact1349 fact1350 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp1)))
private theorem fact1353 : ¬(Finite (sp1)) :=
  propLogic38 _ _ fact793 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1354 : ¬(Countable (sp1)) :=
  propLogic38 _ _ fact794 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1355 : FirstCountableTopology (sp1) :=
  propLogic27 _ _ fact795 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1356 : SecondCountableTopology (sp1) :=
  propLogic27 _ _ fact796 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1357 : BaireSpace (sp1) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1358 : T0Space (sp1) :=
  propLogic27 _ _ fact798 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1359 : TopologyByExample.TDSpace (sp26) :=
  propLogic69 _ _ Shared01.fact806 («conditional_rule.closed-extension-t-d» (X := (sp51)))
private theorem fact1360 : ¬(T1Space (sp26)) :=
  have h3147 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3147
  have h3148 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3148
  have _h3146 : Nonempty (sp51) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1361 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have h3152 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3152
  have h3153 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3153
  have _h3151 : Nonempty (sp51) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1362 : ¬(T2Space (sp26)) :=
  have h3157 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3157
  have h3158 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3158
  have _h3156 : Nonempty (sp51) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1363 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact791 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1364 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact812 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1365 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact804 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic93 _ _ Shared01.fact771 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1367 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic94 _ _ _ Shared01.fact800 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1368 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact772 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1369 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact776 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1370 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic69 _ _ Shared01.fact788 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1371 : CompactSpace (sp26) :=
  propLogic69 _ _ Shared01.fact781 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1372 : LocallyCompactSpace (sp26) :=
  propLogic69 _ _ Shared01.fact799 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1373 : ¬(PrespectralSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact782 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1374 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic79 _ _ Shared01.fact777 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1375 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic79 _ _ fact543 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1376 : ¬(ZeroDimensionalSpace (sp26)) :=
  have h3188 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3188
  have h3189 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h3189
  have _h3187 : Nonempty (sp51) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1377 : ¬(Finite (sp26)) :=
  propLogic79 _ _ fact547 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1378 : ¬(Countable (sp26)) :=
  propLogic79 _ _ Shared01.fact789 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1379 : FirstCountableTopology (sp26) :=
  propLogic69 _ _ Shared01.fact795 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1380 : SecondCountableTopology (sp26) :=
  propLogic69 _ _ fact551 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1381 : BaireSpace (sp26) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1382 : T0Space (sp26) :=
  propLogic69 _ _ Shared01.fact807 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1383 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic79 _ _ fact799 («conditional_rule.closed-extension-t-d» (X := (sp31)))
private theorem fact1384 : ¬(T1Space (sp10)) :=
  have h3207 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3207
  have _h3206 : Nonempty (sp31) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp31)))
private theorem fact1385 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h3211 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3211
  have _h3210 : Nonempty (sp31) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp31)))
private theorem fact1386 : ¬(T2Space (sp10)) :=
  have h3215 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3215
  have _h3214 : Nonempty (sp31) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp31)))
private theorem fact1387 : TopologyByExample.DSpace (sp10) :=
  propLogic69 _ _ fact803 («conditional_rule.closed-extension-d-space» (X := (sp31)))
private theorem fact1388 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic79 _ _ fact804 («conditional_rule.closed-extension-well-filtered» (X := (sp31)))
private theorem fact1389 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic79 _ _ fact805 («conditional_rule.closed-extension-sober» (X := (sp31)))
private theorem fact1390 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic93 _ _ fact806 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp31)))
private theorem fact1391 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic94 _ _ _ fact807 («conditional_rule.closed-extension-scott» (X := (sp31)))
private theorem fact1392 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic79 _ _ fact808 («conditional_rule.closed-extension-b-space» (X := (sp31)))
private theorem fact1393 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic79 _ _ fact809 («conditional_rule.closed-extension-c-space» (X := (sp31)))
private theorem fact1394 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic69 _ _ fact810 («conditional_rule.closed-extension-core-compact» (X := (sp31)))
private theorem fact1395 : CompactSpace (sp10) :=
  propLogic69 _ _ fact811 («conditional_rule.closed-extension-compact» (X := (sp31)))
private theorem fact1396 : LocallyCompactSpace (sp10) :=
  propLogic69 _ _ fact812 («conditional_rule.closed-extension-locally-compact» (X := (sp31)))
private theorem fact1397 : ¬(PrespectralSpace (sp10)) :=
  propLogic79 _ _ fact813 («conditional_rule.closed-extension-compact-open-basis» (X := (sp31)))
private theorem fact1398 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic79 _ _ fact814 («conditional_rule.closed-extension-coherent» (X := (sp31)))
private theorem fact1399 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic79 _ _ fact815 («conditional_rule.closed-extension-noetherian» (X := (sp31)))
private theorem fact1400 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h3245 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h3245
  have _h3244 : Nonempty (sp31) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1401 : ¬(Finite (sp10)) :=
  propLogic79 _ _ fact817 («conditional_rule.closed-extension-finite» (X := (sp31)))
private theorem fact1402 : ¬(Countable (sp10)) :=
  propLogic79 _ _ fact818 («conditional_rule.closed-extension-countable» (X := (sp31)))
private theorem fact1403 : FirstCountableTopology (sp10) :=
  propLogic69 _ _ fact819 («conditional_rule.closed-extension-first-countable» (X := (sp31)))
private theorem fact1404 : SecondCountableTopology (sp10) :=
  propLogic69 _ _ fact820 («conditional_rule.closed-extension-second-countable» (X := (sp31)))
private theorem fact1405 : BaireSpace (sp10) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp31)))
private theorem fact1406 : T0Space (sp10) :=
  propLogic69 _ _ fact822 («conditional_rule.closed-extension-t0» (X := (sp31)))
private theorem fact1407 : TopologyByExample.TDSpace (sp55) :=
  propLogic27 _ _ Shared02.fact718 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.Telophase)))
private theorem fact1408 : ¬(T1Space (sp55)) :=
  have _h3262 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Telophase)))
private theorem fact1409 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3265 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.Telophase)))
private theorem fact1410 : ¬(T2Space (sp55)) :=
  have _h3268 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Telophase)))
private theorem fact1411 : TopologyByExample.DSpace (sp55) :=
  propLogic27 _ _ Shared02.fact708 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.Telophase)))
private theorem fact1412 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic27 _ _ Shared02.fact995 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.Telophase)))
private theorem fact1413 : TopologyByExample.SoberSpace (sp55) :=
  propLogic27 _ _ Shared02.fact750 («conditional_rule.open-extension-sober» (X := (TopologyByExample.Telophase)))
private theorem fact1414 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic38 _ _ Shared02.fact721 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.Telophase)))
private theorem fact1415 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic38 _ _ Shared02.fact722 («conditional_rule.open-extension-scott» (X := (TopologyByExample.Telophase)))
private theorem fact1416 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic38 _ _ Shared02.fact720 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.Telophase)))
private theorem fact1417 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic38 _ _ Shared02.fact986 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.Telophase)))
private theorem fact1418 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic27 _ _ Shared02.fact989 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1419 : CompactSpace (sp55) :=
  propLogic29 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1420 : LocallyCompactSpace (sp55) :=
  propLogic27 _ _ Shared02.fact988 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.Telophase)))
private theorem fact1421 : ¬(PrespectralSpace (sp55)) :=
  propLogic38 _ _ Shared02.fact719 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.Telophase)))
private theorem fact1422 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic38 _ _ Shared02.fact695 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.Telophase)))
private theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic38 _ _ Shared02.fact993 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.Telophase)))
private theorem fact1424 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3297 : Nonempty TopologyByExample.Telophase := inferInstance
  propLogic72 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Telophase)))
private theorem fact1425 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Telophase) :=
  propLogic49 _ _ _ Shared02.fact702 Shared02.fact704 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
private theorem fact1426 : ¬(Finite TopologyByExample.Telophase) :=
  propLogic16 _ _ _ Shared02.fact730 fact1425 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Telophase)))
private theorem fact1427 : ¬(Finite (sp55)) :=
  propLogic38 _ _ fact1426 («conditional_rule.open-extension-finite» (X := (TopologyByExample.Telophase)))
private theorem fact1428 : ¬(Countable (sp55)) :=
  propLogic38 _ _ Shared02.fact705 («conditional_rule.open-extension-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1429 : FirstCountableTopology (sp55) :=
  propLogic27 _ _ Shared02.fact991 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1430 : SecondCountableTopology (sp55) :=
  propLogic27 _ _ Shared02.fact990 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.Telophase)))
private theorem fact1431 : BaireSpace (sp55) :=
  propLogic27 _ _ Shared02.fact734 («conditional_rule.open-extension-baire» (X := (TopologyByExample.Telophase)))
private theorem fact1432 : T0Space (sp55) :=
  propLogic27 _ _ Shared02.fact730 («conditional_rule.open-extension-t0» (X := (TopologyByExample.Telophase)))
private theorem fact1433 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic79 _ _ fact976 («conditional_rule.closed-extension-t-d» (X := (sp28)))
private theorem fact1434 : ¬(T1Space (sp5)) :=
  have h3321 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3321
  have h3320 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3321
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3320
  have h3322 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3322
  have h3319 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3319
  have _h3318 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp28)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h3328 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3328
  have h3327 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3328
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3327
  have h3329 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3329
  have h3326 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3326
  have _h3325 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp28)))
private theorem fact1436 : ¬(T2Space (sp5)) :=
  have h3335 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3335
  have h3334 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3335
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3334
  have h3336 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3336
  have h3333 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3333
  have _h3332 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp28)))
private theorem fact1437 : TopologyByExample.DSpace (sp5) :=
  propLogic69 _ _ fact980 («conditional_rule.closed-extension-d-space» (X := (sp28)))
private theorem fact1438 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic79 _ _ fact981 («conditional_rule.closed-extension-well-filtered» (X := (sp28)))
private theorem fact1439 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic79 _ _ fact982 («conditional_rule.closed-extension-sober» (X := (sp28)))
private theorem fact1440 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic93 _ _ fact983 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp28)))
private theorem fact1441 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic94 _ _ _ fact984 («conditional_rule.closed-extension-scott» (X := (sp28)))
private theorem fact1442 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic79 _ _ fact985 («conditional_rule.closed-extension-b-space» (X := (sp28)))
private theorem fact1443 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic79 _ _ fact986 («conditional_rule.closed-extension-c-space» (X := (sp28)))
private theorem fact1444 : ¬(TopologyByExample.CoreCompactSpace (sp5)) :=
  propLogic79 _ _ fact987 («conditional_rule.closed-extension-core-compact» (X := (sp28)))
private theorem fact1445 : CompactSpace (sp5) :=
  propLogic69 _ _ fact988 («conditional_rule.closed-extension-compact» (X := (sp28)))
private theorem fact1446 : ¬(LocallyCompactSpace (sp5)) :=
  propLogic79 _ _ fact989 («conditional_rule.closed-extension-locally-compact» (X := (sp28)))
private theorem fact1447 : ¬(PrespectralSpace (sp5)) :=
  propLogic79 _ _ fact990 («conditional_rule.closed-extension-compact-open-basis» (X := (sp28)))
private theorem fact1448 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic69 _ _ fact991 («conditional_rule.closed-extension-coherent» (X := (sp28)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic79 _ _ fact992 («conditional_rule.closed-extension-noetherian» (X := (sp28)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h3368 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3368
  have h3367 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3368
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3367
  have h3369 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3369
  have h3366 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3366
  have _h3365 : Nonempty (sp28) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact1451 : ¬(Finite (sp5)) :=
  propLogic79 _ _ fact994 («conditional_rule.closed-extension-finite» (X := (sp28)))
private theorem fact1452 : Countable (sp5) :=
  propLogic69 _ _ fact995 («conditional_rule.closed-extension-countable» (X := (sp28)))
private theorem fact1453 : FirstCountableTopology (sp5) :=
  propLogic69 _ _ fact996 («conditional_rule.closed-extension-first-countable» (X := (sp28)))
private theorem fact1454 : SecondCountableTopology (sp5) :=
  propLogic69 _ _ fact997 («conditional_rule.closed-extension-second-countable» (X := (sp28)))
private theorem fact1455 : BaireSpace (sp5) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp28)))
private theorem fact1456 : T0Space (sp5) :=
  propLogic69 _ _ fact999 («conditional_rule.closed-extension-t0» (X := (sp28)))
private theorem fact1457 : TopologyByExample.TDSpace (sp30) :=
  propLogic69 _ _ fact1000 («conditional_rule.closed-extension-t-d» (X := (sp57)))
private theorem fact1458 : ¬(T1Space (sp30)) :=
  have h3388 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3388
  have h3387 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3388
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3387
  have _h3386 : Nonempty (sp57) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t1» (X := (sp57)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h3393 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3393
  have h3392 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3393
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3392
  have _h3391 : Nonempty (sp57) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp57)))
private theorem fact1460 : ¬(T2Space (sp30)) :=
  have h3398 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3398
  have h3397 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3398
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3397
  have _h3396 : Nonempty (sp57) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-t2» (X := (sp57)))
private theorem fact1461 : TopologyByExample.DSpace (sp30) :=
  propLogic69 _ _ fact1004 («conditional_rule.closed-extension-d-space» (X := (sp57)))
private theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic79 _ _ fact1005 («conditional_rule.closed-extension-well-filtered» (X := (sp57)))
private theorem fact1463 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic79 _ _ fact1006 («conditional_rule.closed-extension-sober» (X := (sp57)))
private theorem fact1464 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic93 _ _ fact1007 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp57)))
private theorem fact1465 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic94 _ _ _ fact1008 («conditional_rule.closed-extension-scott» (X := (sp57)))
private theorem fact1466 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic79 _ _ fact1009 («conditional_rule.closed-extension-b-space» (X := (sp57)))
private theorem fact1467 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic79 _ _ fact1010 («conditional_rule.closed-extension-c-space» (X := (sp57)))
private theorem fact1468 : ¬(TopologyByExample.CoreCompactSpace (sp30)) :=
  propLogic79 _ _ fact1011 («conditional_rule.closed-extension-core-compact» (X := (sp57)))
private theorem fact1469 : CompactSpace (sp30) :=
  propLogic69 _ _ fact1012 («conditional_rule.closed-extension-compact» (X := (sp57)))
private theorem fact1470 : ¬(LocallyCompactSpace (sp30)) :=
  propLogic79 _ _ fact1013 («conditional_rule.closed-extension-locally-compact» (X := (sp57)))
private theorem fact1471 : ¬(PrespectralSpace (sp30)) :=
  propLogic79 _ _ fact1014 («conditional_rule.closed-extension-compact-open-basis» (X := (sp57)))
private theorem fact1472 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic69 _ _ fact1015 («conditional_rule.closed-extension-coherent» (X := (sp57)))
private theorem fact1473 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic79 _ _ fact1016 («conditional_rule.closed-extension-noetherian» (X := (sp57)))
private theorem fact1474 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h3429 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3429
  have h3428 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3429
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3428
  have _h3427 : Nonempty (sp57) := inferInstance
  propLogic72 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1475 : ¬(Finite (sp30)) :=
  propLogic79 _ _ fact1018 («conditional_rule.closed-extension-finite» (X := (sp57)))
private theorem fact1476 : Countable (sp30) :=
  propLogic69 _ _ fact1019 («conditional_rule.closed-extension-countable» (X := (sp57)))
private theorem fact1477 : FirstCountableTopology (sp30) :=
  propLogic69 _ _ fact1020 («conditional_rule.closed-extension-first-countable» (X := (sp57)))
private theorem fact1478 : SecondCountableTopology (sp30) :=
  propLogic69 _ _ fact1021 («conditional_rule.closed-extension-second-countable» (X := (sp57)))
private theorem fact1479 : BaireSpace (sp30) :=
  propLogic29 _ («conditional_rule.closed-extension-baire» (X := (sp57)))
private theorem fact1480 : T0Space (sp30) :=
  propLogic69 _ _ fact1023 («conditional_rule.closed-extension-t0» (X := (sp57)))
-- 00001110000000000000000: sum(rationals, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness8 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact8, fact10, fact12, fact14, fact15, fact16, fact17, fact19, fact20, fact22, fact24, fact26, fact27, fact29, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises8 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (112 : Nat).testBit i.val) :=
  Core.mk_realises 112 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_true fact6) (dec_false fact8) (dec_false fact10) (dec_false fact12) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_false fact20) (dec_false fact22) (dec_false fact24) (dec_false fact26) (dec_false fact27) (dec_false fact29) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow8 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (112 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact33, realises8⟩
-- 00000000000101000000000: sum(real-scott, product(telophase, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness27 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact41, fact42, fact43, fact44, fact46, fact47, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact56, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises27 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (10240 : Nat).testBit i.val) :=
  Core.mk_realises 10240 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact43) (dec_false fact44) (dec_true fact46) (dec_false fact47) (dec_true fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow27 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10240 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))), inferInstance, fact59, realises27⟩
-- 00000000000111000000000: sum(telophase, product(nat-upper-alexandrov, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness35 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))) := ⟨fact60, fact61, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact75, fact76, fact77, fact78, fact79, fact80, fact81, fact82⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises35 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14336 : Nat).testBit i.val) :=
  Core.mk_realises 14336 (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_false fact82)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow35 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14336 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))), inferInstance, fact83, realises35⟩
-- 00001000000111000000000: sum(telophase, product(cofinite-naturals, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness37 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))) := ⟨fact84, fact85, fact86, fact87, fact88, fact89, fact90, fact91, fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises37 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (14352 : Nat).testBit i.val) :=
  Core.mk_realises 14352 (dec_false fact84) (dec_false fact85) (dec_false fact86) (dec_false fact87) (dec_true fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact95) (dec_true fact96) (dec_true fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow37 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (14352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))), inferInstance, fact107, realises37⟩
-- 10000000000101100000000: sum(thomas-plank, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact108, fact109, fact110, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (26625 : Nat).testBit i.val) :=
  Core.mk_realises 26625 (dec_true fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_true fact119) (dec_false fact120) (dec_true fact121) (dec_true fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (26625 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact131, realises44⟩
-- 00000000000111100000000: sum(spec-reals, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness51 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact132, fact133, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises51 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (30720 : Nat).testBit i.val) :=
  Core.mk_realises 30720 (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact143) (dec_true fact144) (dec_true fact145) (dec_true fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_false fact153) (dec_false fact154)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow51 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30720 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact155, realises51⟩
-- 00001000000111100000000: sum(spec-reals, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness53 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact156, fact157, fact158, fact159, fact160, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises53 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (30736 : Nat).testBit i.val) :=
  Core.mk_realises 30736 (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_true fact167) (dec_true fact168) (dec_true fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow53 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (30736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact179, realises53⟩
-- 00001110000000010000000: sum(rationals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness68 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(CompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoherentSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)))) := ⟨fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises68 : Core.studyRow ((ℚ) ⊕ (TopologyByExample.SpecRealSpace)) = (fun i ↦ (32880 : Nat).testBit i.val) :=
  Core.mk_realises 32880 (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_true fact185) (dec_true fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow68 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32880 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ (TopologyByExample.SpecRealSpace)), inferInstance, fact203, realises68⟩
-- 10001110000000010000000: product(misra-sparse-limit, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness69 : (TopologyByExample.TDSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)))) := ⟨fact208, fact210, fact213, fact215, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises69 : Core.studyRow ((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)) = (fun i ↦ (32881 : Nat).testBit i.val) :=
  Core.mk_realises 32881 (dec_true fact208) (dec_false fact210) (dec_false fact213) (dec_false fact215) (dec_true fact219) (dec_true fact220) (dec_true fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_true fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow69 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (32881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.MisraSparse.EnumeratedLimit) × (Prop)), inferInstance, fact238, realises69⟩
-- 00000000000111111000000: product(nat-upper-alexandrov, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact619, Shared00.fact622, Shared00.fact611, Shared00.fact624, Shared00.fact606, Shared00.fact625, Shared00.fact618, Shared00.fact595, Shared00.fact614, Shared00.fact596, Shared00.fact599, Shared00.fact604, Shared00.fact602, Shared00.fact612, Shared00.fact603, Shared00.fact601, Shared00.fact600, Shared00.fact628, Shared00.fact608, Shared00.fact605, Shared00.fact609, Shared00.fact615, Shared00.fact598⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129024 : Nat).testBit i.val) :=
  Core.mk_realises 129024 (dec_false Shared00.fact619) (dec_false Shared00.fact622) (dec_false Shared00.fact611) (dec_false Shared00.fact624) (dec_false Shared00.fact606) (dec_false Shared00.fact625) (dec_false Shared00.fact618) (dec_false Shared00.fact595) (dec_false Shared00.fact614) (dec_false Shared00.fact596) (dec_false Shared00.fact599) (dec_true Shared00.fact604) (dec_true Shared00.fact602) (dec_true Shared00.fact612) (dec_true Shared00.fact603) (dec_true Shared00.fact601) (dec_true Shared00.fact600) (dec_false Shared00.fact628) (dec_false Shared00.fact608) (dec_false Shared00.fact605) (dec_false Shared00.fact609) (dec_false Shared00.fact615) (dec_false Shared00.fact598)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact620, realises122⟩
-- 00001000000111111000000: product(cofinite-naturals, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness124 : (¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)))) := ⟨Shared00.fact553, Shared00.fact556, Shared00.fact547, Shared00.fact558, Shared00.fact540, Shared00.fact559, Shared00.fact552, Shared00.fact528, Shared00.fact549, Shared00.fact529, Shared00.fact531, Shared00.fact536, Shared00.fact534, Shared00.fact548, Shared00.fact535, Shared00.fact533, Shared00.fact532, Shared00.fact562, Shared00.fact544, Shared00.fact538, Shared00.fact545, Shared00.fact551, Shared00.fact530⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises124 : Core.studyRow ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (129040 : Nat).testBit i.val) :=
  Core.mk_realises 129040 (dec_false Shared00.fact553) (dec_false Shared00.fact556) (dec_false Shared00.fact547) (dec_false Shared00.fact558) (dec_true Shared00.fact540) (dec_false Shared00.fact559) (dec_false Shared00.fact552) (dec_false Shared00.fact528) (dec_false Shared00.fact549) (dec_false Shared00.fact529) (dec_false Shared00.fact531) (dec_true Shared00.fact536) (dec_true Shared00.fact534) (dec_true Shared00.fact548) (dec_true Shared00.fact535) (dec_true Shared00.fact533) (dec_true Shared00.fact532) (dec_false Shared00.fact562) (dec_false Shared00.fact544) (dec_false Shared00.fact538) (dec_false Shared00.fact545) (dec_false Shared00.fact551) (dec_false Shared00.fact530)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow124 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (129040 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact554, realises124⟩
-- 00001110000000000000100: sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness216 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact239, fact240, fact241, fact242, fact247, fact255, fact256, fact257, fact259, fact261, fact263, fact270, fact275, fact277, fact283, fact285, fact287, fact288, fact289, fact291, fact294, fact300, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises216 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  Core.mk_realises 1048688 (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact247) (dec_true fact255) (dec_true fact256) (dec_false fact257) (dec_false fact259) (dec_false fact261) (dec_false fact263) (dec_false fact270) (dec_false fact275) (dec_false fact277) (dec_false fact283) (dec_false fact285) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact291) (dec_true fact294) (dec_false fact300) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow216 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048688 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact307, realises216⟩
-- 10001110000000000000100: product(tangora-connected-space, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness217 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)))) := ⟨fact309, fact310, fact311, fact312, fact313, fact315, fact314, fact319, fact321, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact337, fact338, fact339, fact340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises217 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  Core.mk_realises 1048689 (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_true fact313) (dec_true fact315) (dec_true fact314) (dec_false fact319) (dec_false fact321) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact337) (dec_true fact338) (dec_false fact339) (dec_false fact340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow217 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048689 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact341, realises217⟩
-- 11001110000000000000100: product(tangora-connected-space, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness218 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact342, fact343, fact344, fact345, fact246, fact254, fact253, fact346, fact258, fact260, fact262, fact269, fact274, fact276, fact282, fact284, fact286, fact347, fact348, fact290, fact293, fact299, fact303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises218 : Core.studyRow ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  Core.mk_realises 1048691 (dec_true fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_true fact246) (dec_true fact254) (dec_true fact253) (dec_false fact346) (dec_false fact258) (dec_false fact260) (dec_false fact262) (dec_false fact269) (dec_false fact274) (dec_false fact276) (dec_false fact282) (dec_false fact284) (dec_false fact286) (dec_false fact347) (dec_false fact348) (dec_false fact290) (dec_true fact293) (dec_false fact299) (dec_false fact303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow218 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1048691 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact306, realises218⟩
-- 00001110000010000000100: open-extension(sum(nat-top-scott, product(tangora-connected-space, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness224 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises224 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  Core.mk_realises 1052784 (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_true fact353) (dec_true fact354) (dec_true fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_false fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_true fact369) (dec_false fact370) (dec_false fact371)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow224 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052784 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact372, realises224⟩
-- 10001110000010000000100: open-extension(product(tangora-connected-space, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness225 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises225 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  Core.mk_realises 1052785 (dec_true fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_true fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_false fact384) (dec_true fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_true fact393) (dec_false fact394) (dec_false fact395)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow225 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1052785 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Tangora) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact396, realises225⟩
-- 00001110000000010000100: sum(nat-top-scott, tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness268 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) := ⟨fact397, fact398, fact399, fact400, fact401, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact414, fact416, fact417, fact418, fact419, fact420, fact421, fact422⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises268 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)) = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  Core.mk_realises 1081456 (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_true fact403) (dec_true fact404) (dec_false fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_true fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_true fact420) (dec_false fact421) (dec_false fact422)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow268 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)), inferInstance, fact423, realises268⟩
-- 10001110000000010000100: product(tangora-connected-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness269 : (TopologyByExample.TDSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.Tangora) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.Tangora) × (Prop))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Tangora) × (Prop)))) ∧ (¬(BaireSpace ((TopologyByExample.Tangora) × (Prop)))) := ⟨fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact443, fact447, fact448, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises269 : Core.studyRow ((TopologyByExample.Tangora) × (Prop)) = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  Core.mk_realises 1081457 (dec_true fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact443) (dec_false fact447) (dec_false fact448) (dec_true fact451) (dec_false fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow269 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081457 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Tangora) × (Prop)), inferInstance, fact454, realises269⟩
-- 11111110000000010000100: tangora-connected-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness270 : (TopologyByExample.TDSpace TopologyByExample.Tangora) ∧ (T1Space TopologyByExample.Tangora) ∧ (TopologyByExample.KCSpace TopologyByExample.Tangora) ∧ (T2Space TopologyByExample.Tangora) ∧ (TopologyByExample.DSpace TopologyByExample.Tangora) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Tangora) ∧ (TopologyByExample.SoberSpace TopologyByExample.Tangora) ∧ (¬(AlexandrovDiscrete TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Tangora)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora)) ∧ (¬(CompactSpace TopologyByExample.Tangora)) ∧ (¬(LocallyCompactSpace TopologyByExample.Tangora)) ∧ (¬(PrespectralSpace TopologyByExample.Tangora)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.Tangora) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Tangora)) ∧ (¬(Finite TopologyByExample.Tangora)) ∧ (¬(Countable TopologyByExample.Tangora)) ∧ (FirstCountableTopology TopologyByExample.Tangora) ∧ (¬(SecondCountableTopology TopologyByExample.Tangora)) ∧ (¬(BaireSpace TopologyByExample.Tangora)) := ⟨fact308, fact244, fact278, fact251, fact245, fact402, fact252, fact318, fact320, fact323, fact322, fact268, fact273, fact267, fact281, fact413, fact415, fact280, fact446, fact336, fact292, fact298, fact302⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises270 : Core.studyRow (TopologyByExample.Tangora) = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  Core.mk_realises 1081471 (dec_true fact308) (dec_true fact244) (dec_true fact278) (dec_true fact251) (dec_true fact245) (dec_true fact402) (dec_true fact252) (dec_false fact318) (dec_false fact320) (dec_false fact323) (dec_false fact322) (dec_false fact268) (dec_false fact273) (dec_false fact267) (dec_false fact281) (dec_true fact413) (dec_false fact415) (dec_false fact280) (dec_false fact446) (dec_false fact336) (dec_true fact292) (dec_false fact298) (dec_false fact302)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow270 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1081471 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Tangora), inferInstance, fact305, realises270⟩
-- 10000000000010010000100: sum(closed-ray-omega-one, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness273 : (TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact455, fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises273 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  Core.mk_realises 1085441 (dec_true fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_true fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_true fact475) (dec_false fact476) (dec_false fact477)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow273 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085441 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact478, realises273⟩
-- 00001110000010010000100: open-extension(sum(nat-top-scott, tangora-connected-space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness276 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))))) := ⟨fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises276 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))) = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  Core.mk_realises 1085552 (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_true fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_true fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_true fact499) (dec_false fact500) (dec_false fact501)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow276 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085552 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.Tangora))), inferInstance, fact502, realises276⟩
-- 10001110000010010000100: open-extension(tangora-connected-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness277 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Tangora)))) := ⟨fact503, fact504, fact505, fact506, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises277 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Tangora)) = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  Core.mk_realises 1085553 (dec_true fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact507) (dec_true fact508) (dec_true fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_true fact523) (dec_false fact524) (dec_false fact525)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow277 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1085553 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Tangora)), inferInstance, fact526, realises277⟩
-- 10000000000000000000110: sum(rationals, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness324 : (TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact544, fact546, fact548, fact549, fact550, fact552, fact553⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises324 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  Core.mk_realises 3145729 (dec_true fact527) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_false fact533) (dec_false fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact544) (dec_false fact546) (dec_false fact548) (dec_false fact549) (dec_true fact550) (dec_true fact552) (dec_false fact553)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow324 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145729 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact554, realises324⟩
-- 00001000000000000000110: sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness325 : (¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact555, fact556, fact557, fact558, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact568, fact570, fact572, fact574, fact576, fact578, fact579, fact580, fact582, fact584, fact586, fact587⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises325 : Core.studyRow (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  Core.mk_realises 3145744 (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_true fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact568) (dec_false fact570) (dec_false fact572) (dec_false fact574) (dec_false fact576) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact582) (dec_true fact584) (dec_true fact586) (dec_false fact587)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow325 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145744 : Nat).testBit i.val) :=
  ⟨(((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact589, realises325⟩
-- 00001110000000000000110: sum(rationals, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness328 : (¬(TopologyByExample.TDSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact607, fact609, fact611, fact613, fact614, fact615, fact616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises328 : Core.studyRow ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  Core.mk_realises 3145840 (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_true fact594) (dec_true fact595) (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact611) (dec_false fact613) (dec_true fact614) (dec_true fact615) (dec_false fact616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow328 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145840 : Nat).testBit i.val) :=
  ⟨((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact617, realises328⟩
-- 11001110000000000000110: product(telophase, rationals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness330 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (T1Space ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (ℚ)))) := ⟨fact618, fact619, fact620, fact621, fact559, fact623, fact622, fact624, fact625, fact626, fact627, fact567, fact569, fact571, fact573, fact575, fact577, fact628, fact629, fact581, fact583, fact585, fact630⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises330 : Core.studyRow ((TopologyByExample.Telophase) × (ℚ)) = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  Core.mk_realises 3145843 (dec_true fact618) (dec_true fact619) (dec_false fact620) (dec_false fact621) (dec_true fact559) (dec_true fact623) (dec_true fact622) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact567) (dec_false fact569) (dec_false fact571) (dec_false fact573) (dec_false fact575) (dec_false fact577) (dec_false fact628) (dec_false fact629) (dec_false fact581) (dec_true fact583) (dec_true fact585) (dec_false fact630)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow330 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3145843 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (ℚ)), inferInstance, fact588, realises330⟩
-- 10000000000010000000110: open-extension(sum(rationals, product(telophase, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness333 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises333 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  Core.mk_realises 3149825 (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_false fact642) (dec_true fact643) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_false fact653)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow333 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact654, realises333⟩
-- 00001000000010000000110: open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness334 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises334 : Core.studyRow (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  Core.mk_realises 3149840 (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_false fact660) (dec_false fact661) (dec_false fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_false fact666) (dec_true fact667) (dec_false fact668) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_false fact677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow334 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149840 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact678, realises334⟩
-- 10001000000010000000110: sum(cofinite-naturals, open-extension(product(telophase, rationals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness335 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact680, fact682, fact683, fact684, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact694, fact696, fact698, fact700, fact702, fact704, fact705, fact706, fact708, fact710, fact712, fact713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises335 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  Core.mk_realises 3149841 (dec_true fact680) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_false fact694) (dec_true fact696) (dec_false fact698) (dec_false fact700) (dec_false fact702) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_false fact708) (dec_true fact710) (dec_true fact712) (dec_false fact713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow335 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149841 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))), inferInstance, fact715, realises335⟩
-- 00001110000010000000110: open-extension(sum(rationals, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness336 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises336 : Core.studyRow (TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  Core.mk_realises 3149936 (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_false fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_true fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow336 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149936 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((ℚ) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact739, realises336⟩
-- 10001110000010000000110: open-extension(product(telophase, rationals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness337 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) := ⟨fact679, fact681, fact740, fact741, fact685, fact742, fact743, fact744, fact745, fact746, fact747, fact693, fact695, fact697, fact699, fact701, fact703, fact748, fact749, fact707, fact709, fact711, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises337 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))) = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  Core.mk_realises 3149937 (dec_true fact679) (dec_false fact681) (dec_false fact740) (dec_false fact741) (dec_true fact685) (dec_true fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_false fact747) (dec_false fact693) (dec_true fact695) (dec_false fact697) (dec_false fact699) (dec_false fact701) (dec_false fact703) (dec_false fact748) (dec_false fact749) (dec_false fact707) (dec_true fact709) (dec_true fact711) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow337 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3149937 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))), inferInstance, fact714, realises337⟩
-- 00000000000101000000110: product(real-scott, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness339 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared02.fact355, Shared01.fact766, Shared01.fact753, Shared01.fact768, Shared02.fact333, Shared02.fact361, Shared02.fact351, Shared01.fact731, Shared01.fact756, Shared01.fact732, Shared01.fact735, Shared01.fact744, Shared01.fact738, Shared01.fact754, Shared01.fact740, Shared02.fact322, Shared01.fact755, Shared01.fact770, Shared01.fact748, Shared01.fact745, Shared01.fact751, Shared01.fact757, Shared01.fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises339 : Core.studyRow ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  Core.mk_realises 3155968 (dec_false Shared02.fact355) (dec_false Shared01.fact766) (dec_false Shared01.fact753) (dec_false Shared01.fact768) (dec_false Shared02.fact333) (dec_false Shared02.fact361) (dec_false Shared02.fact351) (dec_false Shared01.fact731) (dec_false Shared01.fact756) (dec_false Shared01.fact732) (dec_false Shared01.fact735) (dec_true Shared01.fact744) (dec_false Shared01.fact738) (dec_true Shared01.fact754) (dec_false Shared01.fact740) (dec_false Shared02.fact322) (dec_false Shared01.fact755) (dec_false Shared01.fact770) (dec_false Shared01.fact748) (dec_false Shared01.fact745) (dec_true Shared01.fact751) (dec_true Shared01.fact757) (dec_false Shared01.fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow339 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155968 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, Shared02.fact358, realises339⟩
-- 00000000101101000000110: sum(real-scott, poset-two-zeros)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness346 : (¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T1Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(T2Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Finite ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(Countable ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) ∧ (¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) := ⟨fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises346 : Core.studyRow ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)) = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  Core.mk_realises 3157248 (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_true fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_false fact763) (dec_true fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow346 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3157248 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)), inferInstance, fact774, realises346⟩
-- 00000000000111000000110: open-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness347 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises347 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  Core.mk_realises 3160064 (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow347 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160064 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact798, realises347⟩
-- 10000000000111000000110: product(telophase, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness348 : (TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact806, Shared01.fact809, Shared01.fact798, Shared01.fact811, Shared01.fact791, Shared01.fact812, Shared01.fact804, Shared01.fact771, Shared01.fact800, Shared01.fact772, Shared01.fact776, Shared01.fact788, Shared01.fact781, Shared01.fact799, Shared01.fact782, Shared01.fact777, fact543, fact545, fact547, Shared01.fact789, Shared01.fact795, fact551, Shared01.fact774⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises348 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  Core.mk_realises 3160065 (dec_true Shared01.fact806) (dec_false Shared01.fact809) (dec_false Shared01.fact798) (dec_false Shared01.fact811) (dec_false Shared01.fact791) (dec_false Shared01.fact812) (dec_false Shared01.fact804) (dec_false Shared01.fact771) (dec_false Shared01.fact800) (dec_false Shared01.fact772) (dec_false Shared01.fact776) (dec_true Shared01.fact788) (dec_true Shared01.fact781) (dec_true Shared01.fact799) (dec_false Shared01.fact782) (dec_false Shared01.fact777) (dec_false fact543) (dec_false fact545) (dec_false fact547) (dec_false Shared01.fact789) (dec_true Shared01.fact795) (dec_true fact551) (dec_false Shared01.fact774)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow348 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160065 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact807, realises348⟩
-- 00001000000111000000110: sum(telophase, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness349 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises349 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  Core.mk_realises 3160080 (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_true fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_true fact819) (dec_true fact820) (dec_false fact821)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow349 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3160080 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact822, realises349⟩
-- 00000000101111000000110: open-extension(sum(real-scott, poset-two-zeros))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness354 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))))) := ⟨fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises354 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))) = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  Core.mk_realises 3161344 (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_false fact841) (dec_false fact842) (dec_true fact843) (dec_true fact844) (dec_false fact845)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow354 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3161344 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.PosetTwoZeros))), inferInstance, fact846, realises354⟩
-- 10001110000000010000110: product(erdos-space, sierpinski-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness377 : (TopologyByExample.TDSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(T1Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(T2Space ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(CompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Finite ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (¬(Countable ((TopologyByExample.ErdosSpace) × (Prop)))) ∧ (FirstCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (SecondCountableTopology ((TopologyByExample.ErdosSpace) × (Prop))) ∧ (¬(BaireSpace ((TopologyByExample.ErdosSpace) × (Prop)))) := ⟨fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises377 : Core.studyRow ((TopologyByExample.ErdosSpace) × (Prop)) = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  Core.mk_realises 3178609 (dec_true fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_true fact851) (dec_true fact852) (dec_true fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_false fact869)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow377 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178609 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ErdosSpace) × (Prop)), inferInstance, fact870, realises377⟩
-- 00000000101101010000110: real-scott
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness394 : (¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace)) ∧ (¬(T1Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace)) ∧ (¬(T2Space TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace)) ∧ (¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace)) ∧ (¬(AlexandrovDiscrete TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace) ∧ (¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CSpace TopologyByExample.RealScottSpace) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(CompactSpace TopologyByExample.RealScottSpace)) ∧ (LocallyCompactSpace TopologyByExample.RealScottSpace) ∧ (¬(PrespectralSpace TopologyByExample.RealScottSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace)) ∧ (¬(Finite TopologyByExample.RealScottSpace)) ∧ (¬(Countable TopologyByExample.RealScottSpace)) ∧ (FirstCountableTopology TopologyByExample.RealScottSpace) ∧ (SecondCountableTopology TopologyByExample.RealScottSpace) ∧ (¬(BaireSpace TopologyByExample.RealScottSpace)) := ⟨Shared02.fact354, Shared01.fact765, Shared00.fact725, Shared00.fact731, Shared02.fact332, Shared02.fact349, Shared02.fact350, Shared00.fact712, Shared00.fact727, Shared00.fact714, Shared01.fact741, Shared01.fact743, Shared01.fact737, Shared01.fact742, Shared01.fact739, Shared00.fact717, Shared00.fact726, Shared00.fact732, Shared00.fact722, Shared00.fact711, Shared01.fact750, Shared01.fact749, Shared01.fact733⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises394 : Core.studyRow (TopologyByExample.RealScottSpace) = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  Core.mk_realises 3190016 (dec_false Shared02.fact354) (dec_false Shared01.fact765) (dec_false Shared00.fact725) (dec_false Shared00.fact731) (dec_false Shared02.fact332) (dec_false Shared02.fact349) (dec_false Shared02.fact350) (dec_false Shared00.fact712) (dec_true Shared00.fact727) (dec_false Shared00.fact714) (dec_true Shared01.fact741) (dec_true Shared01.fact743) (dec_false Shared01.fact737) (dec_true Shared01.fact742) (dec_false Shared01.fact739) (dec_true Shared00.fact717) (dec_false Shared00.fact726) (dec_false Shared00.fact732) (dec_false Shared00.fact722) (dec_false Shared00.fact711) (dec_true Shared01.fact750) (dec_true Shared01.fact749) (dec_false Shared01.fact733)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow394 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3190016 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.RealScottSpace), inferInstance, Shared02.fact348, realises394⟩
-- 00000000101111010000110: open-extension(real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness402 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)))) := ⟨fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises402 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)) = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  Core.mk_realises 3194112 (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_true fact881) (dec_true fact882) (dec_true fact883) (dec_true fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_true fact892) (dec_false fact893)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow402 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3194112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.RealScottSpace)), inferInstance, fact894, realises402⟩
-- 11111110000000010100110: rationals-power
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness419 : (TopologyByExample.TDSpace (ℕ → ℚ)) ∧ (T1Space (ℕ → ℚ)) ∧ (TopologyByExample.KCSpace (ℕ → ℚ)) ∧ (T2Space (ℕ → ℚ)) ∧ (TopologyByExample.DSpace (ℕ → ℚ)) ∧ (TopologyByExample.WellFilteredSpace (ℕ → ℚ)) ∧ (TopologyByExample.SoberSpace (ℕ → ℚ)) ∧ (¬(AlexandrovDiscrete (ℕ → ℚ))) ∧ (¬(TopologyByExample.ScottTopologySpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.BSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CSpace (ℕ → ℚ))) ∧ (¬(TopologyByExample.CoreCompactSpace (ℕ → ℚ))) ∧ (¬(CompactSpace (ℕ → ℚ))) ∧ (¬(LocallyCompactSpace (ℕ → ℚ))) ∧ (¬(PrespectralSpace (ℕ → ℚ))) ∧ (TopologyByExample.CoherentSpace (ℕ → ℚ)) ∧ (¬(TopologicalSpace.NoetherianSpace (ℕ → ℚ))) ∧ (ZeroDimensionalSpace (ℕ → ℚ)) ∧ (¬(Finite (ℕ → ℚ))) ∧ (¬(Countable (ℕ → ℚ))) ∧ (FirstCountableTopology (ℕ → ℚ)) ∧ (SecondCountableTopology (ℕ → ℚ)) ∧ (¬(BaireSpace (ℕ → ℚ))) := ⟨fact896, fact895, fact898, fact897, fact899, fact900, fact901, fact907, fact908, fact912, fact911, fact913, fact914, fact910, fact915, fact916, fact917, fact918, fact919, fact921, fact922, fact923, fact926⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises419 : Core.studyRow (ℕ → ℚ) = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  Core.mk_realises 3309695 (dec_true fact896) (dec_true fact895) (dec_true fact898) (dec_true fact897) (dec_true fact899) (dec_true fact900) (dec_true fact901) (dec_false fact907) (dec_false fact908) (dec_false fact912) (dec_false fact911) (dec_false fact913) (dec_false fact914) (dec_false fact910) (dec_false fact915) (dec_true fact916) (dec_false fact917) (dec_true fact918) (dec_false fact919) (dec_false fact921) (dec_true fact922) (dec_true fact923) (dec_false fact926)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow419 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3309695 : Nat).testBit i.val) :=
  ⟨(ℕ → ℚ), inferInstance, fact927, realises419⟩
-- 00000000000010010001110: sum(nat-top-scott, sum(nat-upper-alexandrov, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness462 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))))) := ⟨fact928, fact929, fact930, fact931, fact933, fact935, fact937, fact938, fact940, fact942, fact944, fact946, fact948, fact950, fact952, fact954, fact956, fact957, fact958, fact960, fact962, fact964, fact966⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises462 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  Core.mk_realises 3706880 (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact933) (dec_false fact935) (dec_false fact937) (dec_false fact938) (dec_false fact940) (dec_false fact942) (dec_false fact944) (dec_false fact946) (dec_true fact948) (dec_false fact950) (dec_false fact952) (dec_true fact954) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact960) (dec_true fact962) (dec_true fact964) (dec_false fact966)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow462 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706880 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact968, realises462⟩
-- 10000000000010010001110: sum(nat-upper-alexandrov, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness463 : (TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact969, fact970, fact971, fact972, fact932, fact934, fact936, fact973, fact939, fact941, fact943, fact945, fact947, fact949, fact951, fact953, fact955, fact974, fact975, fact959, fact961, fact963, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises463 : Core.studyRow ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  Core.mk_realises 3706881 (dec_true fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact932) (dec_false fact934) (dec_false fact936) (dec_false fact973) (dec_false fact939) (dec_false fact941) (dec_false fact943) (dec_false fact945) (dec_true fact947) (dec_false fact949) (dec_false fact951) (dec_true fact953) (dec_false fact955) (dec_false fact974) (dec_false fact975) (dec_true fact959) (dec_true fact961) (dec_true fact963) (dec_false fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow463 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706881 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact967, realises463⟩
-- 00001000000010010001110: sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness464 : (¬(TopologyByExample.TDSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises464 : Core.studyRow ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  Core.mk_realises 3706896 (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_true fact996) (dec_true fact997) (dec_false fact998)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow464 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706896 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact999, realises464⟩
-- 10001000000010010001110: sum(cofinite-naturals, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness465 : (TopologyByExample.TDSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(AlexandrovDiscrete ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises465 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  Core.mk_realises 3706897 (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_true fact1020) (dec_true fact1021) (dec_false fact1022)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow465 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706897 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1023, realises465⟩
-- 00001110000010010001110: sum(nat-top-scott, rationals-open-extension)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness466 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises466 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)) = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  Core.mk_realises 3706992 (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_true fact1029) (dec_true fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_true fact1044) (dec_true fact1045) (dec_false fact1046)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow466 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3706992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.OpenExtension ℚ)), inferInstance, fact1047, realises466⟩
-- 00000000000101000000001: closed-extension(sum(real-scott, product(telophase, spec-reals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness526 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))))) := ⟨fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises526 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  Core.mk_realises 4204544 (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_true fact1070)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow526 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204544 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))), inferInstance, fact1071, realises526⟩
-- 00000000000111000000001: sum(telophase, product(closed-ray-omega-one, spec-reals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness539 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T1Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(T2Space ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (CompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Finite ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(Countable ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))) ∧ (BaireSpace ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) := ⟨fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises539 : Core.studyRow ((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  Core.mk_realises 4208640 (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_true fact1085) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow539 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208640 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))), inferInstance, fact1095, realises539⟩
-- 00001110000111000000001: product(telophase, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness544 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) := ⟨Shared02.fact753, Shared02.fact756, Shared02.fact749, Shared02.fact758, Shared02.fact746, Shared02.fact759, Shared02.fact751, fact7, fact9, fact11, fact13, fact45, fact1096, fact48, fact18, Shared02.fact741, fact21, fact23, fact25, Shared02.fact743, fact28, fact30, Shared02.fact740⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises544 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  Core.mk_realises 4208752 (dec_false Shared02.fact753) (dec_false Shared02.fact756) (dec_false Shared02.fact749) (dec_false Shared02.fact758) (dec_true Shared02.fact746) (dec_true Shared02.fact759) (dec_true Shared02.fact751) (dec_false fact7) (dec_false fact9) (dec_false fact11) (dec_false fact13) (dec_true fact45) (dec_true fact1096) (dec_true fact48) (dec_false fact18) (dec_false Shared02.fact741) (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false Shared02.fact743) (dec_false fact28) (dec_false fact30) (dec_true Shared02.fact740)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow544 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208752 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared02.fact754, realises544⟩
-- 10000000000101100000001: sum(thomas-plank, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness553 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises553 : Core.studyRow ((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  Core.mk_realises 4220929 (dec_true fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110) (dec_true fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow553 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4220929 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1120, realises553⟩
-- 11001110000101100000001: product(thomas-plank, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness559 : (TopologyByExample.TDSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (T1Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1121, fact1122, fact1123, fact1124, fact1125, fact1127, fact1126, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises559 : Core.studyRow ((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  Core.mk_realises 4221043 (dec_true fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1127) (dec_true fact1126) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow559 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4221043 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ThomasPlank) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact1144, realises559⟩
-- 00000000000111100000001: sum(spec-reals, product(closed-ray-omega-one, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness565 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises565 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  Core.mk_realises 4225024 (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_true fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow565 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225024 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1168, realises565⟩
-- 00001110000111100000001: product(poset-two-zeros, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness570 : (¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact638, Shared00.fact640, Shared00.fact635, Shared00.fact641, Shared00.fact633, Shared00.fact642, Shared00.fact637, fact1169, fact1170, fact1171, fact1172, Shared00.fact632, fact1173, Shared00.fact636, Shared00.fact631, Shared00.fact630, fact1174, Shared00.fact643, fact1175, fact1176, Shared00.fact634, fact1177, Shared00.fact629⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises570 : Core.studyRow ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  Core.mk_realises 4225136 (dec_false Shared00.fact638) (dec_false Shared00.fact640) (dec_false Shared00.fact635) (dec_false Shared00.fact641) (dec_true Shared00.fact633) (dec_true Shared00.fact642) (dec_true Shared00.fact637) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true Shared00.fact632) (dec_true fact1173) (dec_true Shared00.fact636) (dec_true Shared00.fact631) (dec_false Shared00.fact630) (dec_false fact1174) (dec_false Shared00.fact643) (dec_false fact1175) (dec_false fact1176) (dec_false Shared00.fact634) (dec_false fact1177) (dec_true Shared00.fact629)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow570 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4225136 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact639, realises570⟩
-- 10001110000101110000001: closed-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness641 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank))) := ⟨fact1178, fact1179, fact1180, fact1181, fact1182, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1196, fact1198, fact1199, fact1201, fact1202, fact1203, fact1204, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises641 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  Core.mk_realises 4253809 (dec_true fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_true fact1193) (dec_true fact1194) (dec_true fact1196) (dec_false fact1198) (dec_false fact1199) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow641 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4253809 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1206, realises641⟩
-- 10001110000111110000001: open-extension(thomas-plank)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness653 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank))) := ⟨fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises653 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)) = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  Core.mk_realises 4257905 (dec_true fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_true fact1212) (dec_true fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_true fact1218) (dec_true fact1219) (dec_true fact1220) (dec_true fact1221) (dec_true fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow653 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4257905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.ThomasPlank)), inferInstance, fact1230, realises653⟩
-- 00000000000111111000001: product(closed-ray-omega-one, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness659 : (¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) ∧ (¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) := ⟨Shared00.fact466, Shared00.fact469, Shared00.fact460, Shared00.fact470, Shared00.fact457, Shared00.fact471, Shared00.fact464, Shared00.fact438, Shared00.fact462, Shared00.fact441, Shared00.fact448, Shared00.fact455, Shared00.fact452, Shared00.fact461, Shared00.fact453, Shared00.fact450, Shared00.fact449, Shared00.fact472, Shared00.fact458, Shared00.fact456, Shared00.fact459, Shared00.fact463, Shared00.fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises659 : Core.studyRow ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  Core.mk_realises 4323328 (dec_false Shared00.fact466) (dec_false Shared00.fact469) (dec_false Shared00.fact460) (dec_false Shared00.fact470) (dec_false Shared00.fact457) (dec_false Shared00.fact471) (dec_false Shared00.fact464) (dec_false Shared00.fact438) (dec_false Shared00.fact462) (dec_false Shared00.fact441) (dec_false Shared00.fact448) (dec_true Shared00.fact455) (dec_true Shared00.fact452) (dec_true Shared00.fact461) (dec_true Shared00.fact453) (dec_true Shared00.fact450) (dec_true Shared00.fact449) (dec_false Shared00.fact472) (dec_false Shared00.fact458) (dec_false Shared00.fact456) (dec_false Shared00.fact459) (dec_false Shared00.fact463) (dec_true Shared00.fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow659 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323328 : Nat).testBit i.val) :=
  ⟨((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)), inferInstance, Shared00.fact468, realises659⟩
-- 00001110000111111000001: spec-reals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness664 : (¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T1Space TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace)) ∧ (¬(T2Space TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.DSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace) ∧ (CompactSpace TopologyByExample.SpecRealSpace) ∧ (LocallyCompactSpace TopologyByExample.SpecRealSpace) ∧ (PrespectralSpace TopologyByExample.SpecRealSpace) ∧ (TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace) ∧ (TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace) ∧ (¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace)) ∧ (¬(Finite TopologyByExample.SpecRealSpace)) ∧ (¬(Countable TopologyByExample.SpecRealSpace)) ∧ (¬(FirstCountableTopology TopologyByExample.SpecRealSpace)) ∧ (¬(SecondCountableTopology TopologyByExample.SpecRealSpace)) ∧ (BaireSpace TopologyByExample.SpecRealSpace) := ⟨Shared02.fact752, Shared02.fact755, Shared02.fact748, Shared02.fact757, Shared02.fact745, Shared02.fact739, Shared02.fact738, Shared01.fact892, Shared01.fact900, Shared01.fact894, Shared01.fact893, Shared01.fact586, Shared01.fact583, Shared02.fact737, Shared02.fact736, Shared01.fact896, Shared02.fact735, Shared01.fact904, Shared02.fact747, Shared02.fact742, Shared01.fact891, Shared01.fact901, Shared01.fact895⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises664 : Core.studyRow (TopologyByExample.SpecRealSpace) = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  Core.mk_realises 4323440 (dec_false Shared02.fact752) (dec_false Shared02.fact755) (dec_false Shared02.fact748) (dec_false Shared02.fact757) (dec_true Shared02.fact745) (dec_true Shared02.fact739) (dec_true Shared02.fact738) (dec_false Shared01.fact892) (dec_false Shared01.fact900) (dec_false Shared01.fact894) (dec_false Shared01.fact893) (dec_true Shared01.fact586) (dec_true Shared01.fact583) (dec_true Shared02.fact737) (dec_true Shared02.fact736) (dec_true Shared01.fact896) (dec_true Shared02.fact735) (dec_false Shared01.fact904) (dec_false Shared02.fact747) (dec_false Shared02.fact742) (dec_false Shared01.fact891) (dec_false Shared01.fact901) (dec_true Shared01.fact895)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow664 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4323440 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.SpecRealSpace), inferInstance, Shared02.fact744, realises664⟩
-- 11111110000101110100001: thomas-plank
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness671 : (TopologyByExample.TDSpace TopologyByExample.ThomasPlank) ∧ (T1Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.KCSpace TopologyByExample.ThomasPlank) ∧ (T2Space TopologyByExample.ThomasPlank) ∧ (TopologyByExample.DSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.SoberSpace TopologyByExample.ThomasPlank) ∧ (¬(AlexandrovDiscrete TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.ThomasPlank)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.ThomasPlank)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.ThomasPlank) ∧ (¬(CompactSpace TopologyByExample.ThomasPlank)) ∧ (LocallyCompactSpace TopologyByExample.ThomasPlank) ∧ (PrespectralSpace TopologyByExample.ThomasPlank) ∧ (TopologyByExample.CoherentSpace TopologyByExample.ThomasPlank) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.ThomasPlank)) ∧ (ZeroDimensionalSpace TopologyByExample.ThomasPlank) ∧ (¬(Finite TopologyByExample.ThomasPlank)) ∧ (¬(Countable TopologyByExample.ThomasPlank)) ∧ (¬(FirstCountableTopology TopologyByExample.ThomasPlank)) ∧ (¬(SecondCountableTopology TopologyByExample.ThomasPlank)) ∧ (BaireSpace TopologyByExample.ThomasPlank) := ⟨Shared00.fact990, Shared00.fact989, fact1183, Shared00.fact988, Shared00.fact1008, fact1184, Shared00.fact1011, Shared00.fact986, Shared00.fact1009, Shared00.fact992, Shared00.fact991, Shared00.fact1004, Shared00.fact997, Shared00.fact1002, Shared00.fact1003, fact1195, fact1197, Shared00.fact1000, fact1200, Shared00.fact1007, Shared00.fact985, Shared00.fact1010, Shared00.fact994⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises671 : Core.studyRow (TopologyByExample.ThomasPlank) = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  Core.mk_realises 4384895 (dec_true Shared00.fact990) (dec_true Shared00.fact989) (dec_true fact1183) (dec_true Shared00.fact988) (dec_true Shared00.fact1008) (dec_true fact1184) (dec_true Shared00.fact1011) (dec_false Shared00.fact986) (dec_false Shared00.fact1009) (dec_false Shared00.fact992) (dec_false Shared00.fact991) (dec_true Shared00.fact1004) (dec_false Shared00.fact997) (dec_true Shared00.fact1002) (dec_true Shared00.fact1003) (dec_true fact1195) (dec_false fact1197) (dec_true Shared00.fact1000) (dec_false fact1200) (dec_false Shared00.fact1007) (dec_false Shared00.fact985) (dec_false Shared00.fact1010) (dec_true Shared00.fact994)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow671 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4384895 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ThomasPlank), inferInstance, Shared00.fact1012, realises671⟩
-- 00001000000000000000111: closed-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness890 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises890 : Core.studyRow (TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  Core.mk_realises 7340048 (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_true fact1251) (dec_true fact1252) (dec_true fact1253)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow890 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340048 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1254, realises890⟩
-- 00001000000010000000111: closed-extension(open-extension(sum(product(telophase, rationals), product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness898 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1255, fact1256, fact1258, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1257, fact1274, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises898 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  Core.mk_realises 7344144 (dec_false fact1255) (dec_false fact1256) (dec_false fact1258) (dec_false fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1257) (dec_false fact1274) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow898 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344144 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (((TopologyByExample.Telophase) × (ℚ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1283, realises898⟩
-- 10001000000010000000111: closed-extension(sum(cofinite-naturals, open-extension(product(telophase, rationals))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness899 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ)))))) := ⟨fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises899 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))) = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  Core.mk_realises 7344145 (dec_true fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow899 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344145 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (ℚ))))), inferInstance, fact1307, realises899⟩
-- 00000000000101000000111: closed-extension(product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness903 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises903 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  Core.mk_realises 7350272 (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow903 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350272 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1331, realises903⟩
-- 00000000000111000000111: closed-extension(open-extension(product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness915 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1332, fact1334, fact1336, fact1340, fact1333, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1335, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises915 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  Core.mk_realises 7354368 (dec_false fact1332) (dec_false fact1334) (dec_false fact1336) (dec_false fact1340) (dec_false fact1333) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_true fact1347) (dec_true fact1348) (dec_true fact1349) (dec_false fact1350) (dec_false fact1335) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_true fact1355) (dec_true fact1356) (dec_true fact1357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow915 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354368 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1358, realises915⟩
-- 10000000000111000000111: closed-extension(product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness916 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises916 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  Core.mk_realises 7354369 (dec_true fact1359) (dec_false fact1360) (dec_false fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_true fact1379) (dec_true fact1380) (dec_true fact1381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow916 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354369 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1382, realises916⟩
-- 00001000000111000000111: closed-extension(sum(telophase, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness917 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises917 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  Core.mk_realises 7354384 (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_false fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_true fact1403) (dec_true fact1404) (dec_true fact1405)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow917 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354384 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1406, realises917⟩
-- 00001110000111000000111: product(telophase, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness919 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) := ⟨Shared00.fact675, Shared00.fact678, Shared00.fact668, Shared00.fact679, Shared00.fact664, Shared00.fact680, Shared00.fact674, Shared00.fact644, Shared00.fact671, Shared00.fact647, Shared00.fact654, Shared00.fact662, Shared00.fact658, Shared00.fact669, Shared00.fact659, Shared00.fact656, fact606, fact608, fact610, fact612, Shared00.fact667, Shared00.fact672, Shared00.fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises919 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  Core.mk_realises 7354480 (dec_false Shared00.fact675) (dec_false Shared00.fact678) (dec_false Shared00.fact668) (dec_false Shared00.fact679) (dec_true Shared00.fact664) (dec_true Shared00.fact680) (dec_true Shared00.fact674) (dec_false Shared00.fact644) (dec_false Shared00.fact671) (dec_false Shared00.fact647) (dec_false Shared00.fact654) (dec_true Shared00.fact662) (dec_true Shared00.fact658) (dec_true Shared00.fact669) (dec_false Shared00.fact659) (dec_false Shared00.fact656) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_false fact612) (dec_true Shared00.fact667) (dec_true Shared00.fact672) (dec_true Shared00.fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow919 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354480 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)), inferInstance, Shared00.fact677, realises919⟩
-- 10001110000111000000111: open-extension(telophase)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness920 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.Telophase)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.Telophase))) := ⟨fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises920 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.Telophase)) = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  Core.mk_realises 7354481 (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_true fact1411) (dec_true fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_true fact1418) (dec_true fact1419) (dec_true fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow920 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354481 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.Telophase)), inferInstance, fact1432, realises920⟩
-- 11001110000111000000111: telophase
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness921 : (TopologyByExample.TDSpace TopologyByExample.Telophase) ∧ (T1Space TopologyByExample.Telophase) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.Telophase)) ∧ (¬(T2Space TopologyByExample.Telophase)) ∧ (TopologyByExample.DSpace TopologyByExample.Telophase) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.Telophase) ∧ (TopologyByExample.SoberSpace TopologyByExample.Telophase) ∧ (¬(AlexandrovDiscrete TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.Telophase)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.Telophase) ∧ (CompactSpace TopologyByExample.Telophase) ∧ (LocallyCompactSpace TopologyByExample.Telophase) ∧ (¬(PrespectralSpace TopologyByExample.Telophase)) ∧ (¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase)) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.Telophase)) ∧ (¬(Finite TopologyByExample.Telophase)) ∧ (¬(Countable TopologyByExample.Telophase)) ∧ (FirstCountableTopology TopologyByExample.Telophase) ∧ (SecondCountableTopology TopologyByExample.Telophase) ∧ (BaireSpace TopologyByExample.Telophase) := ⟨Shared02.fact718, Shared02.fact707, Shared02.fact992, Shared02.fact994, Shared02.fact708, Shared02.fact995, Shared02.fact750, Shared02.fact721, Shared02.fact722, Shared02.fact720, Shared02.fact986, Shared02.fact989, Shared02.fact987, Shared02.fact988, Shared02.fact719, Shared02.fact695, Shared02.fact993, Shared02.fact996, fact1426, Shared02.fact705, Shared02.fact991, Shared02.fact990, Shared02.fact734⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises921 : Core.studyRow (TopologyByExample.Telophase) = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  Core.mk_realises 7354483 (dec_true Shared02.fact718) (dec_true Shared02.fact707) (dec_false Shared02.fact992) (dec_false Shared02.fact994) (dec_true Shared02.fact708) (dec_true Shared02.fact995) (dec_true Shared02.fact750) (dec_false Shared02.fact721) (dec_false Shared02.fact722) (dec_false Shared02.fact720) (dec_false Shared02.fact986) (dec_true Shared02.fact989) (dec_true Shared02.fact987) (dec_true Shared02.fact988) (dec_false Shared02.fact719) (dec_false Shared02.fact695) (dec_false Shared02.fact993) (dec_false Shared02.fact996) (dec_false fact1426) (dec_false Shared02.fact705) (dec_true Shared02.fact991) (dec_true Shared02.fact990) (dec_true Shared02.fact734)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow921 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7354483 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Telophase), inferInstance, Shared02.fact730, realises921⟩
-- 00001000000010010001111: closed-extension(sum(rationals-open-extension, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1067 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1067 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  Core.mk_realises 7901200 (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_true fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1067 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901200 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.OpenExtension ℚ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1456, realises1067⟩
-- 10001000000010010001111: closed-extension(sum(cofinite-naturals, rationals-open-extension))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1068 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ)))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1068 : Core.studyRow (TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))) = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  Core.mk_realises 7901201 (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_false fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1068 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901201 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((CofiniteTopology ℕ) ⊕ (TopologyByExample.OpenExtension ℚ))), inferInstance, fact1480, realises1068⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
