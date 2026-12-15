/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.TopologistsSineCurveChain
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.General
public import TopologyByExample.Theorems.Consolidated.GeneralPart07
public import TopologyByExample.Theorems.Consolidated.GeneralPart10
import TopologyByExample.Theorems.Consolidated.GeneralPart11
public import TopologyByExample.Theorems.Consolidated.Sweep30Part02
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Theorems.WithTopology

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart03`

Consolidated from 53 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5205.lean
section _Consolidated_001

/-!
# TBE-OP-5205: not regular, normal, connected, not path conn, loc conn, not compact, σ-compact

We prove the row using `(OnePoint LongRay × ℝ) × Prop`. The closed long ray `OnePoint LongRay` is
compact Hausdorff, connected, locally connected, and not path connected; multiplying by `ℝ` gives a
noncompact σ-compact normal connected locally connected non-path-connected space; multiplying by
the Sierpiński space `Prop` destroys regularity while preserving the remaining properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5205

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5205 holds: `(OnePoint LongRay × ℝ) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x071NotRegularAndNormalAndConnectedAndNotPathConnecHC1238F := by
  have : LocallyConnectedSpace (OnePoint LongRay) :=
    locallyConnectedSpace_of_exists_linearOrder ClosedLongRay.linearlyOrderable
  have : NormalSpace (OnePoint LongRay × ℝ) := normalSpace_prod_real_of_compact_t2
  have : NormalSpace ((OnePoint LongRay × ℝ) × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  refine ⟨(OnePoint LongRay × ℝ) × Prop, inferInstance,
    fun h ↦ by
      have : CompactSpace ℝ := (compactSpace_prod_iff.1 (compactSpace_prod_iff.1 h).1).2
      exact noncompact_univ ℝ isCompact_univ,
    inferInstance,
    inferInstance,
    inferInstance,
    fun h ↦ ClosedLongRay.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 (pathPreconnectedSpace_prod_iff.1 h).1).1,
    not_regularSpace_prod_prop,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5205

end
end _Consolidated_001

-- Source: TbeOp5208.lean
section _Consolidated_002

/-!
# TBE-OP-5208: not T₀, normal, not completely normal, connected, separable, not Lindelöf, WLC

We prove the row using `(LeftRay × Prop) × IndiscreteBool`. The left ray topology on `ω₁` is
normal, connected, separable, not Lindelöf, and weakly locally compact, and has `⊥ ⤳ Order.succ ⊥`
with `⊥ ∉ closure {Order.succ ⊥}`; multiplying by the Sierpiński space `Prop` destroys complete
normality while preserving normality and the other properties, and multiplying by `IndiscreteBool`
destroys T₀ while preserving the remaining properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5208

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5208 holds: `(LeftRay × Prop) × IndiscreteBool` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x075NotT0AndNormalAndNotCompletelyNormalAndConnecteH68DC72 := by
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : NormalSpace (LeftRay × Prop) := normalSpace_prod_prop
  have : NormalSpace ((LeftRay × Prop) × IndiscreteBool) :=
    normalSpace_prod_iff_of_indiscreteTopology.2 inferInstance
  have hnotCN : ¬CompletelyNormalSpace (LeftRay × Prop) := by
    obtain ⟨x, hx⟩ := exists_ne (⊥ : LeftRay)
    have hlt : (⊥ : LeftRay) < x := bot_lt_iff_ne_bot.2 hx
    have hmem : x ∈ closure ({(⊥ : LeftRay)} : Set LeftRay) := by
      rw [LeftRay.closure_singleton]
      exact Set.mem_Ici.2 bot_le
    have hdisj : Disjoint (closure ({x} : Set LeftRay)) {(⊥ : LeftRay)} := by
      rw [LeftRay.closure_singleton]
      exact Set.disjoint_singleton_right.2 (not_le.2 hlt)
    exact not_completelyNormalSpace_prod_prop_of_mem_closure_disjoint hmem hdisj
  refine ⟨(LeftRay × Prop) × IndiscreteBool, inferInstance,
    fun h ↦ hnotCN (completelyNormalSpace_prod_iff_of_indiscreteTopology.1 h),
    inferInstance,
    fun h ↦ by
      have : LindelofSpace (LeftRay × Prop) := lindelofSpace_prod_iff_of_indiscreteTopology.1 h
      exact LeftRay.not_lindelofSpace (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    inferInstance,
    not_t0Space_prod_indiscreteBool,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5208

end
end _Consolidated_002

-- Source: TbeOp5209.lean
section _Consolidated_003

/-!
# TBE-OP-5209: regular, completely normal, connected, not LC, not 1st cnt, not compact, WLC

We prove the row using `WedgeAt (OnePoint LongRay) (ClosedTopologistsSineCurve × ℝ) ∞ (origin, 0)`.
Both factors are T1, regular, completely normal (linearly orderable and metrizable respectively),
connected, and weakly locally compact. The first factor is not sequential (hence not first
countable), and the second factor is neither compact nor locally connected. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5209

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5209 holds: the wedge of `OnePoint LongRay` and `ClosedTopologistsSineCurve × ℝ`
witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x076RegularAndCompletelyNormalAndConnectedAndNotLocH9B5D6F := by
  have : T2Space (OnePoint LongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : CompletelyNormalSpace (OnePoint LongRay) := by
    obtain ⟨o, ho⟩ := ClosedLongRay.linearlyOrderable
    let : LinearOrder (OnePoint LongRay) := o
    exact OrderTopology.completelyNormalSpace
  have : PreconnectedSpace (OnePoint LongRay) :=
    (OnePoint.denseRange_coe (X := LongRay)).preconnectedSpace OnePoint.continuous_coe
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : CompletelyNormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have hnotComp : ¬CompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have hK : IsCompact (Set.univ : Set ℝ) := by
      have h := isCompact_univ.image (continuous_snd (X := ClosedTopologistsSineCurve) (Y := ℝ))
      rwa [Set.image_univ, Prod.snd_surjective.range_eq] at h
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ ⟨hK⟩
  have hnotFC : ¬FirstCountableTopology (OnePoint LongRay) := fun _ ↦
    ClosedLongRay.not_sequentialSpace inferInstance
  have hnotLC : ¬LocallyConnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_locallyConnectedSpace (locallyConnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt (OnePoint LongRay) (ClosedTopologistsSineCurve × ℝ) OnePoint.infty y₀,
    inferInstance,
    fun _ ↦ hnotComp (wedgeAt_compactSpace_right (X := OnePoint LongRay)
      (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := OnePoint.infty) (y₀ := y₀)),
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotFC (wedgeAt_firstCountableTopology_left
      (X := OnePoint LongRay) (Y := ClosedTopologistsSineCurve × ℝ)
      (x₀ := OnePoint.infty) (y₀ := y₀) isClosed_singleton),
    fun h ↦ hnotLC
      ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).1 h).2,
    (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5209

end
end _Consolidated_003

-- Source: TbeOp5213.lean
section _Consolidated_004

/-!
# TBE-OP-5213: not regular, normal, connected, not Lindelöf, cnt compact, not seq compact, WLC

We prove the row using `(WedgeAt ContinuumCube LongRay 0 ⊥) × Prop`. The wedge of `ContinuumCube`
and `LongRay` is normal, connected, countably compact, and weakly locally compact; `ContinuumCube`
contains a copy of `βℕ` (so it is not sequentially compact) and `LongRay` is not Lindelöf.
Multiplying by `Prop` destroys regularity while preserving all other properties. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5213

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5213 holds: `(WedgeAt ContinuumCube LongRay (fun _ ↦ 0) ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x082NotRegularAndNormalAndConnectedAndNotLindelofAnHEA97E4 := by
  let p₀ : ContinuumCube := fun _ ↦ 0
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : PathPreconnectedSpace ContinuumCube := inferInstance
  have : PreconnectedSpace ContinuumCube := inferInstance
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_countablyCompactSpace
  have : NormalSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : PreconnectedSpace Prop := inferInstance
  have hnotLind : ¬LindelofSpace LongRay := fun _ ↦ by
    have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hnotSeq : ¬SeqCompactSpace ContinuumCube := by
    have : ContainsBetaNat ContinuumCube := CompactHausdorff.continuumCube_containsBetaNat
    exact CompactHausdorff.containsBetaNat_t2_not_seqCompact
  refine ⟨WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay) × Prop, inferInstance,
    inferInstance,
    countablyCompactSpace_prod_of_compactSpace_right,
    fun _ ↦ by
      have : LindelofSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        lindelofSpace_of_prod_left (Y := Prop)
      exact hnotLind (wedgeAt_lindelofSpace_right
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    normalSpace_prod_prop,
    not_regularSpace_prod_prop,
    fun _ ↦ by
      have : SeqCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        seqCompactSpace_of_prod_left (Y := Prop)
      exact hnotSeq (wedgeAt_seqCompactSpace_left
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5213

end
end _Consolidated_004

-- Source: TbeOp5217.lean
section _Consolidated_005

/-!
# TBE-OP-5217: not comp reg, normal, path conn, not compact, cnt compact, not seq compact, WLC

We prove the row using `(WedgeAt ContinuumCube LongRay 0 ⊥) × Prop`. The wedge of `ContinuumCube`
and `LongRay` is normal, path connected, countably compact, weakly locally compact, noncompact, and
not sequentially compact (since `ContinuumCube` contains a copy of `βℕ`). Multiplying by `Prop`
destroys complete regularity while preserving all other properties. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5217

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5217 holds: `(WedgeAt ContinuumCube LongRay (fun _ ↦ 0) ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x086NotCompletelyRegularAndNormalAndPathConnectedAnH9B5FEB := by
  let p₀ : ContinuumCube := fun _ ↦ 0
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : PathPreconnectedSpace ContinuumCube := inferInstance
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : CountablyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_countablyCompactSpace
  have : NormalSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    WedgeAt.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hnotSeq : ¬SeqCompactSpace ContinuumCube := by
    have : ContainsBetaNat ContinuumCube := CompactHausdorff.continuumCube_containsBetaNat
    exact CompactHausdorff.containsBetaNat_t2_not_seqCompact
  refine ⟨WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay) × Prop, inferInstance,
    fun _ ↦ by
      have hK : IsCompact (Set.univ : Set (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay))) := by
        have h := isCompact_univ.image
          (continuous_fst (X := WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) (Y := Prop))
        rwa [Set.image_univ, Prod.fst_surjective.range_eq] at h
      have : CompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) := ⟨hK⟩
      exact LongRay.not_compactSpace (wedgeAt_compactSpace_right
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    not_completelyRegularSpace_prod_prop,
    countablyCompactSpace_prod_of_compactSpace_right,
    normalSpace_prod_prop,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ by
      have : SeqCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        seqCompactSpace_of_prod_left (Y := Prop)
      exact hnotSeq (wedgeAt_seqCompactSpace_left
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5217

end
end _Consolidated_005

-- Source: TbeOp5225.lean
section _Consolidated_006

/-!
# TBE-OP-5225: path conn, loc conn, not LPC, 1st cnt, not 2nd cnt, sep, σ-comp, not cnt comp, WLC

We prove the row using `Gao.Space × Helly.Space`. Both factors are path connected, locally
connected, first countable, separable, σ-compact, and weakly locally compact; `Gao.Space` is not
countably metacompact (hence not countably compact) and not locally path connected, while
`Helly.Space` is not hereditarily separable (hence not second countable). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5225

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5225 holds: `Gao.Space × Helly.Space` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x096PathConnectedAndLocallyConnectedAndNotLocallyPaH76474A := by
  have : InjectivelyPathConnectedSpace Helly.Space := Helly.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace Helly.Space
      := Helly.locallyInjectivelyPathConnectedSpace
  have : LocallyConnectedSpace Gao.Space :=
    locallyConnectedSpace_iff_connected_subsets.2 fun x s hs ↦ by
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
      exact ⟨U, hUo.mem_nhds hxU,
        (PreirreducibleSpace.isPreirreducible_univ.open_subset hUo
          (Set.subset_univ _)).isPreconnected, hUs⟩
  have : SigmaCompactSpace Gao.Space := sigmaCompactSpace_of_countable
  have hnot2 : ¬SecondCountableTopology Helly.Space := fun _ ↦
    CompactHausdorff.helly_not_hereditarilySeparable ⟨fun _ ↦ inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace Gao.Space := fun _ ↦
    Gao.not_countablyMetacompactSpace inferInstance
  refine ⟨Gao.Space × Helly.Space, inferInstance,
    fun h ↦ hnotCC (countablyCompactSpace_of_prod_left (Y := Helly.Space)),
    inferInstance,
    inferInstance,
    fun h ↦ Gao.not_locallyPathConnectedSpace (locallyPathConnectedSpace_prod_iff.1 h).1,
    inferInstance,
    fun h ↦ hnot2 (secondCountableTopology_of_prod_right (X := Gao.Space)),
    inferInstance,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5225

end
end _Consolidated_006

-- Source: TbeOp5231.lean
section _Consolidated_007

/-!
# TBE-OP-5231: not regular, completely normal, connected, not path conn, not Lindelöf, WLC

We prove the row using `AttachOpenPoint LongLexicographicRay ⊥`. The long lexicographic ray is a
completely normal, connected, weakly locally compact, non-Lindelöf, totally path disconnected
space. Attaching an open point specialising to `⊥` destroys regularity while preserving all the
other properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5231

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5231 holds: `AttachOpenPoint LongLexicographicRay ⊥` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x103NotRegularAndCompletelyNormalAndConnectedAndNotH21B16B := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : WeaklyLocallyCompactSpace LongLexicographicRay :=
    LongLexicographicRayProfile.weaklyLocallyCompactSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  refine ⟨AttachOpenPoint LongLexicographicRay b₀, inferInstance,
    AttachOpenPoint.completelyNormalSpace,
    AttachOpenPoint.preconnectedSpace,
    AttachOpenPoint.not_lindelofSpace hnotLind,
    AttachOpenPoint.not_pathPreconnectedSpace hnotPath,
    AttachOpenPoint.not_regularSpace,
    AttachOpenPoint.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5231

end
end _Consolidated_007

-- Source: TbeOp5235.lean
section _Consolidated_008

/-!
# TBE-OP-5235: normal, not comp normal, LPC, 1st cnt, not separable, Lindelöf, not σ-compact

We prove the row using `OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop)`. Both summands
are normal, first countable, Lindelöf, and locally path connected. The first summand is not
separable (containing an uncountable discrete open subspace), and the second summand is neither
completely normal nor σ-compact (`ℕ → ℝ` is Baire, Hausdorff, and nowhere locally compact). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5235

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5235 holds: `OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop)` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x107NormalAndNotCompletelyNormalAndLocallyPathConneHCDEA7A := by
  have : NormalSpace ((ℕ → ℝ) × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : FirstCountableTopology (OpenExtension (WithDiscreteTopology ℝ)) :=
    OpenExtension.firstCountableTopology_iff.2 inferInstance
  have : LocallyPathConnectedSpace (OpenExtension (WithDiscreteTopology ℝ)) :=
    OpenExtension.locallyPathConnectedSpace_iff.2 inferInstance
  have hnotSep : ¬TopologicalSpace.SeparableSpace (OpenExtension (WithDiscreteTopology ℝ)) :=
    fun h ↦ by
      have hsep : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) :=
        OpenExtension.separableSpace_iff.1 h
      obtain ⟨D, hDcnt, hDdense⟩ := hsep.exists_countable_dense
      have huniv : D = Set.univ := Set.eq_univ_of_forall fun x ↦ by
        obtain ⟨y, hyx, hyD⟩ := hDdense.inter_open_nonempty {x} (isOpen_discrete _)
          (Set.singleton_nonempty x)
        exact Set.mem_singleton_iff.1 hyx ▸ hyD
      have : Countable (WithDiscreteTopology ℝ) := Set.countable_univ_iff.1 (by rwa [← huniv])
      have : Countable ℝ := (WithTopology.equiv ℝ ⊥).symm.injective.countable
      exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  refine ⟨OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop), inferInstance,
    fun h ↦ not_completelyNormalSpace_prod_prop_of_t1_connected (X := ℕ → ℝ)
      (completelyNormalSpace_sum_iff.1 h).2,
    firstCountableTopology_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotSep (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    fun h ↦ hnotSigma (sigmaCompactSpace_prod_iff.1 (sigmaCompactSpace_sum_iff.1 h).2).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5235

end
end _Consolidated_008

-- Source: TbeOp5236.lean
section _Consolidated_009

/-!
# TBE-OP-5236: not regular, normal, connected, not path conn, not sep, not Lindelöf, cnt compact

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is normal,
connected, not path connected, ω-bounded noncompact (hence countably compact, not separable, and
not Lindelöf); multiplying by `Prop` destroys regularity while preserving these properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5236

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5236 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x108NotRegularAndNormalAndConnectedAndNotPathConnecH9069A3 := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hnotSep : ¬TopologicalSpace.SeparableSpace LongLexicographicRay := fun _ ↦
    LongLexicographicRayProfile.not_compactSpace
      (compactSpace_of_separableSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded)
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    inferInstance,
    countablyCompactSpace_prod_of_compactSpace_right,
    fun h ↦ hnotLind (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    not_regularSpace_prod_prop,
    fun h ↦ hnotSep (separableSpace_of_prod_left (Y := Prop))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5236

end
end _Consolidated_009

-- Source: TbeOp5237.lean
section _Consolidated_010

/-!
# TBE-OP-5237: normal, connected, not path conn, 1st cnt, separable, not Lindelöf, not cnt compact

We prove the row using `WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) ⊥ (origin, 0)`. Both
factors are connected, first countable, and separable, and gluing `LeftRay` at `⊥` to the
metrizable space `ClosedTopologistsSineCurve × ℝ` preserves complete normality (hence normality),
first countability, and separability. The left factor is not Lindelöf, while the right factor is
neither path connected nor countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5237

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5237 holds: `WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) ⊥ (origin, 0)` witnesses
the row. -/
theorem proved :
    OtherPropertiesRowMUA7x109NormalAndConnectedAndNotPathConnectedAndFirstCoH746E32 := by
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : CompletelyNormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have : CompletelyNormalSpace
      (WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) (⊥ : LeftRay) y₀) :=
    leftRayWedge_completelyNormalSpace
  have hnotCC : ¬CountablyCompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have : CountablyCompactSpace ℝ :=
      countablyCompactSpace_of_prod_right (X := ClosedTopologistsSineCurve)
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotPath : ¬PathPreconnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt LeftRay (ClosedTopologistsSineCurve × ℝ) (⊥ : LeftRay) y₀, inferInstance,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right
      (X := LeftRay) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := ⊥) (y₀ := y₀)),
    leftRayWedge_firstCountableTopology,
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left
      (X := LeftRay) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := ⊥) (y₀ := y₀)),
    inferInstance,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1 h).2,
    leftRayWedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5237

end
end _Consolidated_010

-- Source: TbeOp5238.lean
section _Consolidated_011

/-!
# TBE-OP-5238: normal, connected, not path conn, not LC, not 1st cnt, not cnt compact, WLC

We prove the row using `WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ)`. Both factors
are T1, normal, connected, and weakly locally compact. The Alexandroff square is neither first
countable nor locally connected, while `ClosedTopologistsSineCurve × ℝ` is neither path connected
nor countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5238

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5238 holds: `WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ)` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x110NormalAndConnectedAndNotPathConnectedAndNotLocaH44DBC2 := by
  have : TopologicalSpace.PseudoMetrizableSpace ClosedTopologistsSineCurve := by
    have := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
    infer_instance
  have : NormalSpace (ClosedTopologistsSineCurve × ℝ) := inferInstance
  let x₀ : AlexandroffSquare := AlexandroffSquare.mk 0 0
  let y₀ : ClosedTopologistsSineCurve × ℝ := (ClosedTopologistsSineCurve.origin, 0)
  have hnotCC : ¬CountablyCompactSpace (ClosedTopologistsSineCurve × ℝ) := fun _ ↦ by
    have : CountablyCompactSpace ℝ :=
      countablyCompactSpace_of_prod_right (X := ClosedTopologistsSineCurve)
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotPath : ¬PathPreconnectedSpace (ClosedTopologistsSineCurve × ℝ) := fun h ↦
    ClosedTopologistsSineCurve.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).1
  refine ⟨WedgeAt AlexandroffSquare (ClosedTopologistsSineCurve × ℝ) x₀ y₀, inferInstance,
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ hnotCC (wedgeAt_countablyCompactSpace_right
      (X := AlexandroffSquare) (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := x₀) (y₀ := y₀)),
    fun _ ↦ AlexandroffSquare.not_firstCountableTopology
      (wedgeAt_firstCountableTopology_left (X := AlexandroffSquare)
        (Y := ClosedTopologistsSineCurve × ℝ) (x₀ := x₀) (y₀ := y₀) isClosed_singleton),
    fun h ↦ AlexandroffSquare.not_locallyConnectedSpace
      ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).1 h).1,
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1 h).2,
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5238

end
end _Consolidated_011

-- Source: TbeOp5239.lean
section _Consolidated_012

/-!
# TBE-OP-5239: normal, not comp normal, connected, not path conn, loc conn, not Lindelöf, seq comp

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is connected,
locally connected, T₁, normal, not path connected, not Lindelöf, and sequentially compact;
multiplying by the Sierpiński space `Prop` destroys complete normality while preserving these
properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5239

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5239 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x111NormalAndNotCompletelyNormalAndConnectedAndNotPHD5F8B6 := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : LocallyConnectedSpace LongLexicographicRay :=
    locallyConnectedSpace_of_exists_linearOrder LongLexicographicRayProfile.linearlyOrderable
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun h ↦ hnotLind (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5239

end
end _Consolidated_012

-- Source: TbeOp5242.lean
section _Consolidated_013

/-!
# TBE-OP-5242: normal, not comp normal, conn, not path conn, LC, not Lind, not cnt comp, WLC

We prove the row using `(WedgeAt ℝ LongLexicographicRay 0 ⊥) × Prop`. The wedge of `ℝ` and
`LongLexicographicRay` is T1, normal, connected, locally connected, and weakly locally compact;
`ℝ` is not countably compact, and `LongLexicographicRay` is neither path connected nor Lindelöf.
Multiplying by `Prop` destroys complete normality while preserving all other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5242

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5242 holds: `(WedgeAt ℝ LongLexicographicRay 0 ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x114NormalAndNotCompletelyNormalAndConnectedAndNotPH727ABF := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : LocallyConnectedSpace LongLexicographicRay := locallyConnectedSpace_of_orderTopology
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : WeaklyLocallyCompactSpace LongLexicographicRay :=
    LongLexicographicRayProfile.weaklyLocallyCompactSpace
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  have : T1Space (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : NormalSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : Nontrivial (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    ⟨⟨WedgeAt.inl 0, WedgeAt.inl 1, fun h ↦ by
      have : (0 : ℝ) = 1 := WedgeAt.inl_injective h
      norm_num at this⟩⟩
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : PreconnectedSpace Prop := inferInstance
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  refine ⟨WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀ × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun _ ↦ by
      have : CountablyCompactSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
        countablyCompactSpace_of_prod_left (Y := Prop)
      exact hnotCC (wedgeAt_countablyCompactSpace_left
        (X := ℝ) (Y := LongLexicographicRay) (x₀ := 0) (y₀ := b₀)),
    fun _ ↦ by
      have : LindelofSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
        lindelofSpace_of_prod_left (Y := Prop)
      exact hnotLind (wedgeAt_lindelofSpace_right
        (X := ℝ) (Y := LongLexicographicRay) (x₀ := 0) (y₀ := b₀)),
    locallyConnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    normalSpace_prod_prop,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1
      (pathPreconnectedSpace_prod_iff.1 h).1).2,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5242

end
end _Consolidated_013

-- Source: TbeOp5244.lean
section _Consolidated_014

/-!
# TBE-OP-5244: not reg, normal, not comp normal, not conn, LC, not LPC, not 1st cnt, Lind, not σ-c

We prove the row using `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)`. Both summands are normal,
locally connected, and Lindelöf. The first summand is not σ-compact, while the second is not
regular, not completely normal, not first countable, and not locally path connected; the disjoint
sum of two nonempty spaces is not connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5244

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5244 holds: `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x116NotRegularAndNormalAndNotCompletelyNormalAndNotHD80E38 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : PreconnectedSpace (OnePoint OpenLongRay) := inferInstance
  have : LocallyConnectedSpace (OnePoint OpenLongRay) := LongCircle.locallyConnectedSpace
  obtain ⟨x₀⟩ := (inferInstance : Nonempty OpenLongRay)
  have : Nontrivial (OnePoint OpenLongRay) := ⟨⟨OnePoint.infty, x₀, OnePoint.infty_ne_coe x₀⟩⟩
  have : NormalSpace (OnePoint OpenLongRay × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  have hnotFC : ¬FirstCountableTopology (OnePoint OpenLongRay) := fun _ ↦
    LongCircle.not_sequentialSpace inferInstance
  refine ⟨(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop), inferInstance,
    fun h ↦ not_completelyNormalSpace_prod_prop_of_t1_connected (X := OnePoint OpenLongRay)
      (completelyNormalSpace_sum_iff.1 h).2,
    not_preconnectedSpace_sum,
    fun h ↦ hnotFC (firstCountableTopology_prod_iff.1 (firstCountableTopology_sum_iff.1 h).2).1,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace
      (locallyPathConnectedSpace_prod_iff.1 (locallyPathConnectedSpace_sum_iff.1 h).2).1,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_regularSpace_prod_prop (X := OnePoint OpenLongRay)
      (regularSpace_sum_iff.1 h).2,
    fun h ↦ hnotSigma (sigmaCompactSpace_sum_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5244

end
end _Consolidated_014

-- Source: TbeOp5245.lean
section _Consolidated_015

/-!
# TBE-OP-5245: T0, not T1, normal, not conn, LC, not LPC, not sep, σ-compact, not WLC

We prove the row using `OnePoint OpenLongRay ⊕ (Butterfly × Prop)`. Both summands are T0, normal,
locally connected, and σ-compact. The first summand is neither separable nor locally path
connected, while the second is neither T1 nor weakly locally compact; the disjoint sum of two
nonempty spaces is not connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5245

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5245 holds: `OnePoint OpenLongRay ⊕ (Butterfly × Prop)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x117T0AndNotT1AndNormalAndNotConnectedAndLocallyConHDCDDAD := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (OnePoint OpenLongRay) := LongCircle.locallyConnectedSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : NormalSpace (Butterfly × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotSep : ¬TopologicalSpace.SeparableSpace (OnePoint OpenLongRay) := fun h ↦ by
    obtain ⟨D, hDcnt, hDdense⟩ := h.exists_countable_dense
    obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable
      (hDcnt.preimage (OnePoint.coe_injective (X := OpenLongRay)))
    obtain ⟨z, hz, hzD⟩ := hDdense.inter_open_nonempty (((↑) : OpenLongRay → _) '' Set.Ioi b)
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioi)
      ((Set.nonempty_Ioi (a := b)).image _)
    rcases hz with ⟨x, hx, rfl⟩
    exact (lt_irrefl b) (hx.trans_le (hb hzD))
  refine ⟨OnePoint OpenLongRay ⊕ (Butterfly × Prop), inferInstance,
    not_preconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace (locallyPathConnectedSpace_sum_iff.1 h).1,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotSep (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_t1Space_prod_prop (X := Butterfly) (t1Space_sum_iff.1 h).2,
    fun h ↦ Butterfly.not_weaklyLocallyCompactSpace
      (weaklyLocallyCompactSpace_prod_iff.1 (weaklyLocallyCompactSpace_sum_iff.1 h).2).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5245

end
end _Consolidated_015

-- Source: TbeOp5246.lean
section _Consolidated_016

/-!
# TBE-OP-5246: normal, not comp normal, connected, not path conn, sep, not cnt compact, WLC

We prove the row using `TopologistsSineCurveChain.Space × Prop`. The chain of topologist's sine
curves is metrizable (hence T₁ and normal), connected, nontrivial, not path connected, separable,
Lindelöf and noncompact (hence not countably compact), and locally compact; multiplying by `Prop`
destroys complete normality while preserving these properties. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5246

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1
open TopologyByExample.Spaces

/-- TBE-OP-5246 holds: `TopologistsSineCurveChain.Space × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x118NormalAndNotCompletelyNormalAndConnectedAndNotPH2CEE77 := by
  have : FixedPointProperty TopologistsSineCurveChain.Space := TopologistsSineCurveChain.fixedPoint
  have : PreconnectedSpace TopologistsSineCurveChain.Space :=
    PolishSpaces.fixedPointProperty_preconnected
  have : Nonempty TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : Nontrivial TopologistsSineCurveChain.Space := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    exact TopologistsSineCurveChain.not_compact inferInstance
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : NormalSpace (TopologistsSineCurveChain.Space × Prop) := normalSpace_prod_prop
  have hnotCC : ¬CountablyCompactSpace TopologistsSineCurveChain.Space := fun _ ↦ by
    have : ParacompactSpace TopologistsSineCurveChain.Space :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact TopologistsSineCurveChain.not_compact
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨TopologistsSineCurveChain.Space × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun h ↦ hnotCC (countablyCompactSpace_of_prod_left (Y := Prop)),
    inferInstance,
    fun h ↦ TopologistsSineCurveChain.not_pathPreconnectedSpace
      (pathPreconnectedSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5246

end
end _Consolidated_016

-- Source: TbeOp5247.lean
section _Consolidated_017

/-!
# TBE-OP-5247: T0, not T1, normal, not conn, LC, not LPC, not 1st cnt, Lindelöf, not σ-compact

We prove the row using `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)`. Both summands are T0, normal,
locally connected, and Lindelöf. The first summand is not σ-compact, while the second is not T1,
not first countable, and not locally path connected; the disjoint sum of two nonempty spaces is not
connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5247

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5247 holds: `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x119T0AndNotT1AndNormalAndNotConnectedAndLocallyConH9FBD09 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (OnePoint OpenLongRay) := LongCircle.locallyConnectedSpace
  have : NormalSpace (OnePoint OpenLongRay × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  have hnotFC : ¬FirstCountableTopology (OnePoint OpenLongRay) := fun _ ↦
    LongCircle.not_sequentialSpace inferInstance
  refine ⟨(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop), inferInstance,
    not_preconnectedSpace_sum,
    fun h ↦ hnotFC (firstCountableTopology_prod_iff.1 (firstCountableTopology_sum_iff.1 h).2).1,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace
      (locallyPathConnectedSpace_prod_iff.1 (locallyPathConnectedSpace_sum_iff.1 h).2).1,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotSigma (sigmaCompactSpace_sum_iff.1 h).1,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_t1Space_prod_prop (X := OnePoint OpenLongRay) (t1Space_sum_iff.1 h).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5247

end
end _Consolidated_017

-- Source: TbeOp5249.lean
section _Consolidated_018

/-!
# TBE-OP-5249: not comp reg, completely normal, connected, not path conn, not compact, cnt compact

We prove the row using `AttachOpenPoint LongLexicographicRay ⊥`. The long lexicographic ray is
completely normal, connected, countably compact, noncompact, and totally path disconnected.
Attaching an open point specialising to `⊥` destroys complete regularity while preserving all the
other properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5249

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5249 holds: `AttachOpenPoint LongLexicographicRay ⊥` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x121NotCompletelyRegularAndCompletelyNormalAndConneHD5F89B := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  refine ⟨AttachOpenPoint LongLexicographicRay b₀, inferInstance,
    AttachOpenPoint.not_compactSpace LongLexicographicRayProfile.not_compactSpace,
    AttachOpenPoint.completelyNormalSpace,
    AttachOpenPoint.not_completelyRegularSpace,
    AttachOpenPoint.preconnectedSpace,
    AttachOpenPoint.countablyCompactSpace,
    AttachOpenPoint.not_pathPreconnectedSpace hnotPath⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5249

end
end _Consolidated_018

-- Source: TbeOp5250.lean
section _Consolidated_019

/-!
# TBE-OP-5250: completely normal, path connected, separable, not Lindelöf, not seq compact

We prove the row using `WedgeAt LeftRay ℝ ⊥ 0`. Both factors are path connected and separable, and
gluing `LeftRay` at its closed bottom point `⊥` to `ℝ` at `0` preserves complete normality and
separability. Since `LeftRay` is a closed non-Lindelöf subspace and `ℝ` is a closed
non-sequentially-compact subspace, the wedge is neither Lindelöf nor sequentially compact. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5250

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5250 holds: `WedgeAt LeftRay ℝ ⊥ 0` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x122CompletelyNormalAndPathConnectedAndSeparableAndH9BE540 := by
  have : PathPreconnectedSpace (WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ)) :=
    WedgeAt.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotSeq : ¬SeqCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  refine ⟨WedgeAt LeftRay ℝ (⊥ : LeftRay) (0 : ℝ), inferInstance,
    leftRayWedge_completelyNormalSpace,
    fun _ ↦ LeftRay.not_lindelofSpace (wedgeAt_lindelofSpace_left (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0)),
    inferInstance,
    leftRayWedge_separableSpace,
    fun _ ↦ hnotSeq (wedgeAt_seqCompactSpace_right (X := LeftRay) (Y := ℝ)
      (x₀ := ⊥) (y₀ := 0))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5250

end
end _Consolidated_019

-- Source: TbeOp5253.lean
section _Consolidated_020

/-!
# TBE-OP-5253: not regular, normal, connected, not path conn, not sep, not compact, seq compact

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is normal,
connected, not path connected, ω-bounded noncompact (hence not separable), and sequentially
compact; multiplying by the Sierpiński space `Prop` destroys regularity while preserving these
properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5253

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5253 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotSep : ¬TopologicalSpace.SeparableSpace LongLexicographicRay := fun _ ↦
    LongLexicographicRayProfile.not_compactSpace
      (compactSpace_of_separableSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded)
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    fun h ↦ LongLexicographicRayProfile.not_compactSpace (compactSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    not_regularSpace_prod_prop,
    fun h ↦ hnotSep (separableSpace_of_prod_left (Y := Prop)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5253

end
end _Consolidated_020

-- Source: TbeOp5159.lean
section _Consolidated_021

/-!
# TBE-OP-5159: T1, locally connected, separable, not compact, countably compact

We prove the row using `Sweep30E1.PCompactConvex`, the `p`-compact convex subspace of
`ContinuumCube` generated from a countable dense subset by transfinite recursion of length `ω₁`.
It is `T₁`, locally connected (convex in the product), separable, countably compact (closed under
`p`-limits), and of cardinality at most `𝔠 < 2 ^ 𝔠` yet dense in `ContinuumCube`, hence not
compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5159

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5159 holds: `Sweep30E1.PCompactConvex` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x011T1AndLocallyConnectedAndSeparableAndNotCompactAHF96708 :=
  ⟨PCompactConvex, inferInstance,
    PCompactConvex.not_compactSpace,
    PCompactConvex.countablyCompactSpace,
    PCompactConvex.locallyConnectedSpace,
    PCompactConvex.separableSpace,
    PCompactConvex.t1Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5159

end
end _Consolidated_021

-- Source: TbeOp5174.lean
section _Consolidated_022

/-!
# TBE-OP-5174: Urysohn, not regular, locally connected, σ-compact

We prove the row using `Sweep30E1.KPlane`, the two-dimensional K-topology on `ℝ × ℝ`. Refining the
Euclidean plane makes it Urysohn (`T₂.₅`), declaring `K = {(1 / (n + 1), 0)}` closed breaks
regularity at `(0, 0)`, and punctured balls around `(0, 0)` remain connected while the complement
of `K ∪ {(0, 0)}` is a countable union of compact Euclidean closed balls. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5174

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5174 holds: `Sweep30E1.KPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x031UrysohnAndNotRegularAndLocallyConnectedAndSigmaCompact :=
  ⟨KPlane, inferInstance,
    KPlane.locallyConnectedSpace,
    KPlane.not_regularSpace,
    KPlane.sigmaCompactSpace,
    KPlane.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5174

end
end _Consolidated_022

-- Source: TbeOp5176.lean
section _Consolidated_023

/-!
# TBE-OP-5176: Regular, not normal, connected, first countable, weakly locally compact

`TBE-OP-5176` asks for a regular, non-normal, connected, first countable, weakly locally compact
space.

We prove the row using `Sweep30E1.PruferHalf`, the Prüfer half-plane manifold obtained by blowing
up each boundary point `(a, 0)` of the upper half-plane into a line of slopes (a classical
example; not claimed as new). It is covered by open embeddings of `ℝ × [0, ∞)` (hence first
countable and weakly locally compact), Hausdorff (hence regular), connected, and separable, while
containing `{bdy a 0 | a : ℝ}` as a closed discrete subset of cardinality `𝔠`, so it is not normal
by Jones's lemma.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5176

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5176 holds: `Sweep30E1.PruferHalf` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x033RegularAndNotNormalAndConnectedAndFirstCountablHE06EAB :=
  ⟨PruferHalf, inferInstance, PruferHalf.preconnectedSpace, PruferHalf.firstCountableTopology,
    PruferHalf.not_normalSpace, PruferHalf.regularSpace, PruferHalf.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5176

end
end _Consolidated_023

-- Source: TbeOp5203.lean
section _Consolidated_024

/-!
# TBE-OP-5203: completely regular, locally connected, separable, not Lindelöf, countably compact

We prove the row using `Sweep30E1.PCompactConvex`, the `p`-compact convex subspace of
`ContinuumCube` generated from a countable dense subset by transfinite recursion of length `ω₁`.
It is completely regular, locally connected (convex in the product), separable, countably compact
(closed under `p`-limits), and noncompact (dense proper subset of `ContinuumCube`), hence not
Lindelöf. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5203

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5203 holds: `Sweep30E1.PCompactConvex` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x068CompletelyRegularAndLocallyConnectedAndSeparablHAC05C3 :=
  ⟨PCompactConvex, inferInstance,
    PCompactConvex.completelyRegularSpace,
    PCompactConvex.countablyCompactSpace,
    PCompactConvex.not_lindelofSpace,
    PCompactConvex.locallyConnectedSpace,
    PCompactConvex.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5203

end
end _Consolidated_024

-- Source: TbeOp5204.lean
section _Consolidated_025

/-!
# TBE-OP-5204: Regular, not normal, locally connected, first countable, weakly locally compact

`TBE-OP-5204` asks for a regular, non-normal, locally connected, first countable, weakly locally
compact space.

We prove the row using `Sweep30E1.PruferHalf`, the Prüfer half-plane manifold obtained by blowing
up each boundary point `(a, 0)` of the upper half-plane into a line of slopes (a classical
example; not claimed as new). It is covered by open embeddings of `ℝ × [0, ∞)` (hence first
countable, locally connected, and weakly locally compact), Hausdorff (hence regular), and
separable, while containing `{bdy a 0 | a : ℝ}` as a closed discrete subset of cardinality `𝔠`, so
it is not normal by Jones's lemma.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5204

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5204 holds: `Sweep30E1.PruferHalf` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x070RegularAndNotNormalAndLocallyConnectedAndFirstCHC09C5E :=
  ⟨PruferHalf, inferInstance, PruferHalf.firstCountableTopology, PruferHalf.locallyConnectedSpace,
    PruferHalf.not_normalSpace, PruferHalf.regularSpace, PruferHalf.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5204

end
end _Consolidated_025

-- Source: TbeOp5222.lean
section _Consolidated_026

/-!
# TBE-OP-5222: Urysohn, not regular, locally connected, second countable

We prove the row using `Sweep30E1.KPlane`, the two-dimensional K-topology on `ℝ × ℝ`. It is
Urysohn (`T₂.₅`), locally connected, second countable (with countable basis consisting of Euclidean
basic open sets and their differences with `K`), and not regular at `(0, 0)`. A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5222

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5222 holds: `Sweep30E1.KPlane` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA4x093UrysohnAndNotRegularAndLocallyConnectedAndSeconH45C320 :=
  ⟨KPlane, inferInstance,
    KPlane.locallyConnectedSpace,
    KPlane.not_regularSpace,
    KPlane.secondCountableTopology,
    KPlane.t25Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5222

end
end _Consolidated_026

-- Source: TbeOp5228.lean
section _Consolidated_027

/-!
# TBE-OP-5228: regular, not normal, path connected, sequentially compact, weakly locally compact

We prove the row using `LongRay × OnePoint OpenLongRay`. Both factors are regular, path connected,
sequentially compact, and weakly locally compact, while the product contains
`OmegaOne × OnePoint OmegaOne` as a closed subspace and is therefore not normal. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5228

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5228 holds: `LongRay × OnePoint OpenLongRay` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA5x100RegularAndNotNormalAndPathConnectedAndSequentiaH9C8D38 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : SeqCompactSpace (OnePoint OpenLongRay) := seqCompactSpace_onePoint_openLongRay
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  refine ⟨LongRay × OnePoint OpenLongRay, inferInstance,
    not_normalSpace_longRay_prod_onePoint_openLongRay,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance,
    inferInstance,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5228

end
end _Consolidated_027

-- Source: TbeOp5232.lean
section _Consolidated_028

/-!
# TBE-OP-5232: regular, not normal, path connected, not LPC, not countably compact, WLC

We prove the row using `(LongRay × OnePoint OpenLongRay) × ℝ`. All three factors are regular, path
connected, and weakly locally compact. The product contains `LongRay × OnePoint OpenLongRay` as a
closed non-normal subspace, `OnePoint OpenLongRay` is not locally path connected, and `ℝ` is not
countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5232

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5232 holds: `(LongRay × OnePoint OpenLongRay) × ℝ` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x104RegularAndNotNormalAndPathConnectedAndNotLocallHCE0D66 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  have : PathPreconnectedSpace (LongRay × OnePoint OpenLongRay) :=
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (LongRay × OnePoint OpenLongRay) :=
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hce : Topology.IsClosedEmbedding
      (fun p : LongRay × OnePoint OpenLongRay ↦ (p, (0 : ℝ))) := by
    refine ⟨⟨⟨?_⟩, fun _ _ h ↦ (Prod.mk.inj h).1⟩, ?_⟩
    · symm
      rw [instTopologicalSpaceProd, induced_inf, induced_compose, induced_compose]
      change TopologicalSpace.induced id _ ⊓ TopologicalSpace.induced (fun _ ↦ (0 : ℝ)) _ = _
      rw [induced_id, induced_const, inf_top_eq]
    · have : Set.range (fun p : LongRay × OnePoint OpenLongRay ↦ (p, (0 : ℝ))) =
          Set.univ ×ˢ {(0 : ℝ)} := by ext ⟨p, r⟩; simp [eq_comm]
      rw [this]
      exact isClosed_univ.prod isClosed_singleton
  refine ⟨(LongRay × OnePoint OpenLongRay) × ℝ, inferInstance,
    fun _ ↦ hnotCC (countablyCompactSpace_of_prod_right (X := LongRay × OnePoint OpenLongRay)),
    fun h ↦ LongCircle.not_locallyPathConnectedSpace
      (locallyPathConnectedSpace_prod_iff.1 (locallyPathConnectedSpace_prod_iff.1 h).1).2,
    fun _ ↦ not_normalSpace_longRay_prod_onePoint_openLongRay hce.normalSpace,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5232

end
end _Consolidated_028

-- Source: TbeOp5257.lean
section _Consolidated_029

/-!
# TBE-OP-5257: Completely normal, connected, not Lindelöf, not path connected, separable

Proves
`FrontierMined.OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7`
using `PointedTail PseudoArcConstruction.Space x₀ LeftRay`, where `PseudoArcConstruction.Space` is a
compact metrizable connected non-path-connected space and `LeftRay` is non-Lindelöf and totally
ordered under specialization.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5257

/-- `PointedTail PseudoArcConstruction.Space x₀ LeftRay` realizes TBE-OP-5257. -/
theorem proved :
    OtherPropertiesRowMUA5x129CompletelyNormalAndConnectedAndNotPathConnectedHB7CFA7 := by
  let x₀ : PseudoArcConstruction.Space := ⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩
  have hnotPath : ¬PathPreconnectedSpace PseudoArcConstruction.Space := by
    intro h
    have : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
      PseudoArcConstruction.totallyPathDisconnectedSpace
    obtain ⟨a, b, hab⟩ := exists_pair_ne PseudoArcConstruction.Space
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b))
  refine ⟨PointedTail PseudoArcConstruction.Space x₀ LeftRay, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.completelyNormalSpace isClosed_singleton leftRay_specializes_total
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_pathPreconnectedSpace hnotPath
  · exact PointedTail.separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5257

end
end _Consolidated_029

-- Source: TbeOp5259.lean
section _Consolidated_030

/-!
# TBE-OP-5259: Connected, locally connected, normal, not path connected, seq. compact, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033`
using `PointedTail LexicographicSquare x₀ (ℕ → LeftRay)`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5259

/-- `PointedTail LexicographicSquare x₀ (ℕ → LeftRay)` realizes TBE-OP-5259. -/
theorem proved :
    OtherPropertiesRowMUA6x132NormalAndConnectedAndNotPathConnectedAndLocallyHB82033 := by
  let x₀ : LexicographicSquare := toLex (0, 0)
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : LocallyPathConnectedSpace (ℕ → LeftRay) := piNat_leftRay_locallyPathConnectedSpace
  have : LocallyConnectedSpace (ℕ → LeftRay) := inferInstance
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : PreconnectedSpace (ℕ → LeftRay) := inferInstance
  refine ⟨PointedTail LexicographicSquare x₀ (ℕ → LeftRay), inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.locallyConnectedSpace
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.not_pathPreconnectedSpace LexicographicSquare.not_pathPreconnectedSpace
  · exact PointedTail.seqCompactSpace
  · exact PointedTail.not_weaklyLocallyCompactSpace_right
      piNat_leftRay_not_weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5259

end
end _Consolidated_030

-- Source: TbeOp5261.lean
section _Consolidated_031

/-!
# TBE-OP-5261: Disconnected, locally connected, seq. compact, T₁, not Urysohn, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58`
using the disjoint union `CofiniteTopology ℕ ⊕ SigmaUnitInterval`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5261

/-- `CofiniteTopology ℕ ⊕ SigmaUnitInterval` realizes TBE-OP-5261. -/
theorem proved :
    OtherPropertiesRowMUA6x135T1AndNotUrysohnAndNotConnectedAndLocallyConnectHA86D58 := by
  have : LocallyConnectedSpace (CofiniteTopology ℕ) := CofiniteNat.locallyConnectedSpace
  have : LocallyConnectedSpace SigmaUnitInterval := SigmaUnitInterval.locallyConnectedSpace
  have : SeqCompactSpace (CofiniteTopology ℕ) := cofiniteNat_seqCompactSpace
  have : SeqCompactSpace SigmaUnitInterval := SigmaUnitInterval.seqCompactSpace
  refine ⟨CofiniteTopology ℕ ⊕ SigmaUnitInterval, inferInstance, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact not_preconnectedSpace_sum
  · exact inferInstance
  · exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · intro h
    have : T25Space (CofiniteTopology ℕ) := (t25Space_sum_iff.1 h).1
    exact CofiniteNat.not_t2Space inferInstance
  · intro _
    have hinr : Topology.IsClosedEmbedding
        (Sum.inr : SigmaUnitInterval → CofiniteTopology ℕ ⊕ SigmaUnitInterval) :=
      Topology.IsClosedEmbedding.inr
    exact SigmaUnitInterval.not_weaklyLocallyCompactSpace hinr.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5261

end
end _Consolidated_031

-- Source: TbeOp5265.lean
section _Consolidated_032

/-!
# TBE-OP-5265: Locally connected, not normal, regular, separable, weakly locally compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372`
using `ContinuumCubePunctured` (the continuum cube `[0, 1]^{[0, 1]}` with the zero function
removed).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5265

/-- `ContinuumCubePunctured` realizes TBE-OP-5265. -/
theorem proved :
    OtherPropertiesRowMUA5x143RegularAndNotNormalAndLocallyConnectedAndSeparaHF53372 := by
  have : LocallyPathConnectedSpace ContinuumCubePunctured :=
    ContinuumCubePunctured.locallyPathConnectedSpace
  refine ⟨ContinuumCubePunctured, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact ContinuumCubePunctured.not_normalSpace
  · exact inferInstance
  · exact ContinuumCubePunctured.separableSpace
  · exact ContinuumCubePunctured.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5265

end
end _Consolidated_032

-- Source: TbeOp5266.lean
section _Consolidated_033

/-!
# TBE-OP-5266: First countable, Lindelöf, locally path connected, regular, not separable

Proves
`FrontierMined.OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE`
using `ConnectedEberleinComb.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5266

/-- `ConnectedEberleinComb.Space` realizes TBE-OP-5266. -/
theorem proved :
    OtherPropertiesRowMUA5x144RegularAndLocallyPathConnectedAndFirstCountableH14BBCE := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  refine ⟨ConnectedEberleinComb.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact ConnectedEberleinComb.firstCountableTopology
  · exact inferInstance
  · exact connectedEberleinComb_locallyPathConnectedSpace
  · exact inferInstance
  · exact ConnectedEberleinComb.not_separableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5266

end
end _Consolidated_033

-- Source: TbeOp5267.lean
section _Consolidated_034

/-!
# TBE-OP-5267: Not completely normal, first countable, Lindelöf, regular, totally disconnected

Proves
`FrontierMined.OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9`
using the product `DoubleArrow × DoubleArrow`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5267

/-- `DoubleArrow × DoubleArrow` realizes TBE-OP-5267. -/
theorem proved :
    OtherPropertiesRowMUA5x145RegularAndNotCompletelyNormalAndTotallyDisconneHE79DA9 := by
  refine ⟨DoubleArrow × DoubleArrow, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact doubleArrow_prod_not_completelyNormalSpace
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5267

end
end _Consolidated_034

-- Source: TbeOp5292.lean
section _Consolidated_035

/-!
# TBE-OP-5292: Completely regular, not first countable, locally connected, separable, seq. compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236`
using `HellyModDoubleArrow.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5292

/-- `HellyModDoubleArrow.Space` realizes TBE-OP-5292. -/
theorem proved :
    OtherPropertiesRowMUA5x170CompletelyRegularAndLocallyConnectedAndNotFirstH473236 := by
  have : FrechetUrysohnSpace HellyModDoubleArrow.Space :=
    HellyModDoubleArrow.frechetUrysohnSpace
  have : RadialSpace HellyModDoubleArrow.Space := CompactHausdorff.frechetUrysohn_radial
  refine ⟨HellyModDoubleArrow.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact HellyModDoubleArrow.not_firstCountableTopology
  · exact hellyModDoubleArrow_locallyConnectedSpace
  · exact HellyModDoubleArrow.separableSpace
  · exact CompactHausdorff.radial_compact_t2_seqCompact

end TopologyByExample.OpenProblems.Solutions.TbeOp5292

end
end _Consolidated_035

-- Source: TbeOp5293.lean
section _Consolidated_036

/-!
# TBE-OP-5293: Completely regular, not Lindelöf, locally path connected, separable, WLC

Proves
`FrontierMined.OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A`
using `ContinuumCubePunctured` (the continuum cube `[0, 1]^{[0, 1]}` with the zero function
removed).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5293

/-- `ContinuumCubePunctured` realizes TBE-OP-5293. -/
theorem proved :
    OtherPropertiesRowMUA5x171CompletelyRegularAndLocallyPathConnectedAndSepaH3BC22A := by
  refine ⟨ContinuumCubePunctured, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · intro _
    have : ParacompactSpace ContinuumCubePunctured :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact ContinuumCubePunctured.not_normalSpace
      normalSpace_of_paracompactSpace_of_regularSpace
  · exact ContinuumCubePunctured.locallyPathConnectedSpace
  · exact ContinuumCubePunctured.separableSpace
  · exact ContinuumCubePunctured.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5293

end
end _Consolidated_036

-- Source: TbeOp5311.lean
section _Consolidated_037

/-!
# TBE-OP-5311: Connected, not count. compact, not Lindelöf, not LC, normal, separable, WLC

Proves
`FrontierMined.OtherPropertiesRowMUA7x197NormalAndConnectedAndNotLocallyConnectedAndSepaHA13DFC`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5311

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5311. -/
theorem proved :
    OtherPropertiesRowMUA7x197NormalAndConnectedAndNotLocallyConnectedAndSepaHA13DFC := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : WeaklyLocallyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.not_countablyCompactSpace hnotCC
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.separableSpace
  · exact PointedTail.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5311

end
end _Consolidated_037

-- Source: TbeOp5314.lean
section _Consolidated_038

/-!
# TBE-OP-5314: Disconnected, count. compact, 1st ctbl, not LC, normal, separable, T₀, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA8x200T0AndNormalAndNotConnectedAndNotLocallyConnecteHDC6D97`
using the disjoint union `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5314

/-- `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space` realizes TBE-OP-5314. -/
theorem proved :
    OtherPropertiesRowMUA8x200T0AndNormalAndNotConnectedAndNotLocallyConnecteHDC6D97 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : TopologicalSpace.SeparableSpace (ℕ → LeftRay) := piNat_leftRay_separableSpace
  have : SeqCompactSpace ((ℕ → LeftRay) ⊕ PseudoArcConstruction.Space) :=
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact not_preconnectedSpace_sum
  · exact inferInstance
  · exact inferInstance
  · intro h
    exact PseudoArcConstruction.not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).2
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance
  · intro _
    have hinl : Topology.IsClosedEmbedding
        (Sum.inl : (ℕ → LeftRay) → (ℕ → LeftRay) ⊕ PseudoArcConstruction.Space) :=
      Topology.IsClosedEmbedding.inl
    exact piNat_leftRay_not_weaklyLocallyCompactSpace hinl.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5314

end
end _Consolidated_038

-- Source: TbeOp5315.lean
section _Consolidated_039

/-!
# TBE-OP-5315: Disconnected, count. compact, 1st ctbl, LPC, normal, separable, T₀, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5`
using the disjoint union `(ℕ → LeftRay) ⊕ Unit`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5315

/-- `(ℕ → LeftRay) ⊕ Unit` realizes TBE-OP-5315. -/
theorem proved :
    OtherPropertiesRowMUA8x201T0AndNormalAndNotConnectedAndLocallyPathConnectH27D6F5 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : LocallyPathConnectedSpace (ℕ → LeftRay) := piNat_leftRay_locallyPathConnectedSpace
  have : TopologicalSpace.SeparableSpace (ℕ → LeftRay) := piNat_leftRay_separableSpace
  have : SeqCompactSpace ((ℕ → LeftRay) ⊕ Unit) :=
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨(ℕ → LeftRay) ⊕ Unit, inferInstance, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact not_preconnectedSpace_sum
  · exact inferInstance
  · exact inferInstance
  · exact locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · exact inferInstance
  · exact inferInstance
  · intro _
    have hinl : Topology.IsClosedEmbedding
        (Sum.inl : (ℕ → LeftRay) → (ℕ → LeftRay) ⊕ Unit) :=
      Topology.IsClosedEmbedding.inl
    exact piNat_leftRay_not_weaklyLocallyCompactSpace hinl.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5315

end
end _Consolidated_039

-- Source: TbeOp5320.lean
section _Consolidated_040

/-!
# TBE-OP-5320: Conn., count. cmp, not Lind., LC, not LPC, normal, sep., not seq. cmp, not T₀

Proves
`FrontierMined.OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058`
using `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5320

/-- `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay` realizes TBE-OP-5320. -/
theorem proved :
    OtherPropertiesRowMUA9x206NotT0AndNormalAndConnectedAndLocallyConnectedAnHC91058 := by
  have : Countable (CofiniteTopology ℕ) := CofiniteNat.countable
  have : LocallyConnectedSpace (CofiniteTopology ℕ) := CofiniteNat.locallyConnectedSpace
  have hNotLPC_cof : ¬LocallyPathConnectedSpace (CofiniteTopology ℕ) :=
    cofiniteNat_not_locallyPathConnectedSpace
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have := ContinuumCube.not_seqCompactSpace
  have : PreconnectedSpace (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) :=
    by sweep30WedgeTac
  have : CountablyCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : LocallyConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotLPC : ¬LocallyPathConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : NormalSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotSeq : ¬SeqCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  obtain ⟨x₀, hx₀⟩ := HasClosedPoint.exists_isClosed
    (X := ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let Y := PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
    x₀ LeftRay
  have : PreconnectedSpace Y := PointedTail.preconnectedSpace
  have : CountablyCompactSpace Y := PointedTail.countablyCompactSpace
  have hnotLindY : ¬LindelofSpace Y := PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  have : LocallyConnectedSpace Y := PointedTail.locallyConnectedSpace
  have hnotLPCY : ¬LocallyPathConnectedSpace Y := PointedTail.not_locallyPathConnectedSpace hnotLPC
  have : NormalSpace Y := PointedTail.normalSpace hx₀
  have : TopologicalSpace.SeparableSpace Y := PointedTail.separableSpace
  have hnotSeqY : ¬SeqCompactSpace Y := PointedTail.not_seqCompactSpace hnotSeq
  refine ⟨PointBlowUp Y (PointedTail.inl x₀), inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointBlowUp.preconnectedSpace_iff.2 inferInstance
  · exact PointBlowUp.countablyCompactSpace_iff.2 inferInstance
  · exact fun h ↦ hnotLindY (PointBlowUp.lindelofSpace_iff.1 h)
  · exact PointBlowUp.locallyConnectedSpace_iff.2 inferInstance
  · exact fun h ↦ hnotLPCY (PointBlowUp.locallyPathConnectedSpace_iff.1 h)
  · exact PointBlowUp.normalSpace_iff.2 inferInstance
  · exact PointBlowUp.separableSpace_iff.2 inferInstance
  · exact fun h ↦ hnotSeqY (PointBlowUp.seqCompactSpace_iff.1 h)
  · exact PointBlowUp.not_t0Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5320

end
end _Consolidated_040

-- Source: TbeOp5324.lean
section _Consolidated_041

/-!
# TBE-OP-5324: Connected, not CC, 1st ctbl, not Lindelöf, not LC, normal, sep., T₀, not T₁

Proves
`FrontierMined.OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5324

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5324. -/
theorem proved :
    OtherPropertiesRowMUA9x210T0AndNotT1AndNormalAndConnectedAndNotLocallyConH30EE17 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : FirstCountableTopology (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.preconnectedSpace
  · exact PointedTail.not_countablyCompactSpace hnotCC
  · exact PointedTail.firstCountableTopology
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.separableSpace
  · exact PointedTail.t0Space
  · exact PointedTail.not_t1Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5324

end
end _Consolidated_041

-- Source: TbeOp5332.lean
section _Consolidated_042

/-!
# TBE-OP-5332: Not LC, normal, path connected, separable, not seq. compact, not σ-compact, WLC

Proves
`FrontierMined.OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5332

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5332. -/
theorem proved :
    OtherPropertiesRowMUA7x218NormalAndPathConnectedAndNotLocallyConnectedAndHE4CD55 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PathPreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : WeaklyLocallyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.pathPreconnectedSpace
  · exact PointedTail.separableSpace
  · intro _
    exact PointedTail.not_countablyCompactSpace (x₀ := x₀) (B := LeftRay) hnotCC inferInstance
  · intro _
    exact PointedTail.not_lindelofSpace_right
      (A := ClosedPointWedge ℝ CombSpace) (x₀ := x₀) LeftRay.not_lindelofSpace inferInstance
  · exact PointedTail.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5332

end
end _Consolidated_042

-- Source: TbeOp5334.lean
section _Consolidated_043

/-!
# TBE-OP-5334: Completely regular, first countable, locally path connected, not sep., σ-compact

Proves
`FrontierMined.OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E`
using `ConnectedEberleinComb.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5334

/-- `ConnectedEberleinComb.Space` realizes TBE-OP-5334. -/
theorem proved :
    OtherPropertiesRowMUA5x220CompletelyRegularAndLocallyPathConnectedAndFirsH3B800E := by
  have : CompactSpace ConnectedEberleinComb.Space := ConnectedEberleinComb.compactSpace
  have : T2Space ConnectedEberleinComb.Space := ConnectedEberleinComb.t2Space
  refine ⟨ConnectedEberleinComb.Space, inferInstance, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · exact ConnectedEberleinComb.firstCountableTopology
  · exact connectedEberleinComb_locallyPathConnectedSpace
  · exact ConnectedEberleinComb.not_separableSpace
  · exact inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5334

end
end _Consolidated_043

-- Source: TbeOp5341.lean
section _Consolidated_044

/-!
# TBE-OP-5341: 1st ctbl, not Lindelöf, not LC, normal, path conn., sep., not seq. cmp, T₀, not T₂

Proves
`FrontierMined.OtherPropertiesRowMUA9x227T0AndNotT2AndNormalAndPathConnectedAndNotLocallHA3CA25`
using `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5341

/-- `PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay` realizes TBE-OP-5341. -/
theorem proved :
    OtherPropertiesRowMUA9x227T0AndNotT2AndNormalAndPathConnectedAndNotLocallHA3CA25 := by
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : HasClosedPoint CombSpace := hasClosedPoint_of_t1Space
  have : TopologicalSpace.MetrizableSpace CombSpace := CombSpace.metrizableSpace
  have hNotCC_R : ¬CountablyCompactSpace ℝ := fun _ ↦
    RealLine.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have := CombSpace.injectivelyPathConnectedSpace
  have := CombSpace.not_locallyConnectedSpace
  have : NormalSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : PathPreconnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : FirstCountableTopology (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : T1Space (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotCC : ¬CountablyCompactSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have hnotLC : ¬LocallyConnectedSpace (ClosedPointWedge ℝ CombSpace) := by sweep30WedgeTac
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let x₀ : ClosedPointWedge ℝ CombSpace := Classical.arbitrary _
  refine ⟨PointedTail (ClosedPointWedge ℝ CombSpace) x₀ LeftRay, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact PointedTail.firstCountableTopology
  · exact PointedTail.not_lindelofSpace_right LeftRay.not_lindelofSpace
  · exact PointedTail.not_locallyConnectedSpace hnotLC
  · exact PointedTail.normalSpace isClosed_singleton
  · exact PointedTail.pathPreconnectedSpace
  · exact PointedTail.separableSpace
  · intro _
    exact PointedTail.not_countablyCompactSpace (x₀ := x₀) (B := LeftRay) hnotCC inferInstance
  · exact PointedTail.t0Space
  · exact PointedTail.not_t2Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5341

end
end _Consolidated_044

-- Source: TbeOp5347.lean
section _Consolidated_045

/-!
# TBE-OP-5347: 1st ctbl, not LC, normal, not path conn., separable, seq. compact, T₀, not WLC

Proves
`FrontierMined.OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195`
using the disjoint union `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5347

/-- `(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space` realizes TBE-OP-5347. -/
theorem proved :
    OtherPropertiesRowMUA8x234T0AndNormalAndNotPathConnectedAndNotLocallyConnH2DA195 := by
  have : UltraconnectedSpace (ℕ → LeftRay) := piNat_leftRay_ultraconnectedSpace
  have : SeqCompactSpace (ℕ → LeftRay) := piNat_leftRay_seqCompactSpace
  have : TopologicalSpace.SeparableSpace (ℕ → LeftRay) := piNat_leftRay_separableSpace
  refine ⟨(ℕ → LeftRay) ⊕ PseudoArcConstruction.Space, inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact inferInstance
  · intro h
    exact PseudoArcConstruction.not_locallyConnectedSpace (locallyConnectedSpace_sum_iff.1 h).2
  · exact inferInstance
  · exact not_pathPreconnectedSpace_sum
  · exact inferInstance
  · exact seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  · exact inferInstance
  · intro _
    have hinl : Topology.IsClosedEmbedding
        (Sum.inl : (ℕ → LeftRay) → (ℕ → LeftRay) ⊕ PseudoArcConstruction.Space) :=
      Topology.IsClosedEmbedding.inl
    exact piNat_leftRay_not_weaklyLocallyCompactSpace hinl.weaklyLocallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5347

end
end _Consolidated_045

-- Source: TbeOp5348.lean
section _Consolidated_046

/-!
# TBE-OP-5348: Not cmp, count. cmp, LC, not LPC, normal, path conn., sep., not seq. cmp, not T₀

Proves
`FrontierMined.OtherPropertiesRowMUA9x236NotT0AndNormalAndPathConnectedAndLocallyConnectH325D8E`
using `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5348

/-- `PointBlowUp` of `PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ))
ContinuumCube) x₀ LeftRay` realizes TBE-OP-5348. -/
theorem proved :
    OtherPropertiesRowMUA9x236NotT0AndNormalAndPathConnectedAndLocallyConnectH325D8E := by
  have : Countable (CofiniteTopology ℕ) := CofiniteNat.countable
  have : LocallyConnectedSpace (CofiniteTopology ℕ) := CofiniteNat.locallyConnectedSpace
  have hNotLPC_cof : ¬LocallyPathConnectedSpace (CofiniteTopology ℕ) :=
    cofiniteNat_not_locallyPathConnectedSpace
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : HasClosedPoint ContinuumCube := hasClosedPoint_of_t1Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace ContinuumCube
      := ContinuumCube.locallyInjectivelyPathConnectedSpace
  have : TopologicalSpace.SeparableSpace ContinuumCube := ContinuumCube.separableSpace
  have := ContinuumCube.not_seqCompactSpace
  have : PathPreconnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : CountablyCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : LocallyConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotLPC : ¬LocallyPathConnectedSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : NormalSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have : TopologicalSpace.SeparableSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  have hnotSeq : ¬SeqCompactSpace
      (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube) := by sweep30WedgeTac
  obtain ⟨x₀, hx₀⟩ := HasClosedPoint.exists_isClosed
    (X := ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
  have : UltraconnectedSpace LeftRay := leftRay_ultraconnectedSpace
  let Y := PointedTail (ClosedPointWedge (OpenExtension (CofiniteTopology ℕ)) ContinuumCube)
    x₀ LeftRay
  have hnotCmpY : ¬CompactSpace Y := PointedTail.not_compactSpace_right LeftRay.not_compactSpace
  have : CountablyCompactSpace Y := PointedTail.countablyCompactSpace
  have : LocallyConnectedSpace Y := PointedTail.locallyConnectedSpace
  have hnotLPCY : ¬LocallyPathConnectedSpace Y := PointedTail.not_locallyPathConnectedSpace hnotLPC
  have : NormalSpace Y := PointedTail.normalSpace hx₀
  have : PathPreconnectedSpace Y := PointedTail.pathPreconnectedSpace
  have : TopologicalSpace.SeparableSpace Y := PointedTail.separableSpace
  have hnotSeqY : ¬SeqCompactSpace Y := PointedTail.not_seqCompactSpace hnotSeq
  refine ⟨PointBlowUp Y (PointedTail.inl x₀), inferInstance,
    ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact fun h ↦ hnotCmpY (pointBlowUp_compactSpace_iff.1 h)
  · exact PointBlowUp.countablyCompactSpace_iff.2 inferInstance
  · exact PointBlowUp.locallyConnectedSpace_iff.2 inferInstance
  · exact fun h ↦ hnotLPCY (PointBlowUp.locallyPathConnectedSpace_iff.1 h)
  · exact PointBlowUp.normalSpace_iff.2 inferInstance
  · exact PointBlowUp.pathPreconnectedSpace_iff.2 inferInstance
  · exact PointBlowUp.separableSpace_iff.2 inferInstance
  · exact fun h ↦ hnotSeqY (PointBlowUp.seqCompactSpace_iff.1 h)
  · exact PointBlowUp.not_t0Space

end TopologyByExample.OpenProblems.Solutions.TbeOp5348

end
end _Consolidated_046

-- Source: TbeOp4873.lean
section _Consolidated_047

/-!
# A countably compact Hausdorff space that is not Urysohn

We prove
`TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier22T2AndNotUrysohnAndCountCompact`
with the space of `TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact`: two poles
attached to `ω₁ × (ℕ ∪ {∞})` along the tails of the even and of the odd columns. It is
sequentially compact, hence countably compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4873

open T2NotUrysohnSeqCompact

/-- **TBE-OP-4873** is true: some Hausdorff, non-Urysohn space is countably compact. -/
theorem proved :
    OpenProblems.FrontierMined.OtherPropsFrontier22T2AndNotUrysohnAndCountCompact :=
  ⟨Pt, inferInstance, inferInstance, not_t25Space, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4873

end
end _Consolidated_047

-- Source: TbeOp4874.lean
section _Consolidated_048

/-!
# A sequentially compact Hausdorff space that is not Urysohn

We prove
`TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier24T2AndNotUrysohnAndSeqCompact`
with the space of `TopologyByExample.OpenProblems.Solutions.T2NotUrysohnSeqCompact`: two poles
attached to `ω₁ × (ℕ ∪ {∞})` along the tails of the even and of the odd columns.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4874

open T2NotUrysohnSeqCompact

/-- **TBE-OP-4874** is true: some Hausdorff, non-Urysohn space is sequentially compact. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.OtherPropsFrontier24T2AndNotUrysohnAndSeqCompact :=
  ⟨Pt, inferInstance, inferInstance, not_t25Space, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4874

end
end _Consolidated_048

-- Source: TbeOp5171.lean
section _Consolidated_049

/-!
# A perfectly normal, locally connected space that fails local path connectedness

The metrizable witness for TBE-OP-5264 is perfectly normal. It is also σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5171

open FrontierMined

/-- The witness from TBE-OP-5264 satisfies the four requirements of TBE-OP-5171. -/
public theorem proved :
    OtherPropertiesRowMUA4x027PerfectlyNormalAndLocallyConnectedAndNotLocallyH3B335A := by
  obtain ⟨X, t, hc, hp, hm, hs⟩ := TbeOp5264.proved
  exact ⟨X, t, hc, hp, inferInstance, hs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5171

end _Consolidated_049

-- Source: FilippovPlane/Problems.lean
section _Consolidated_050

/-!
# Two local connectedness questions resolved by the Filippov plane

Every path stays in a single direction circle. Its projection into the ordinary
plane is connected, and continuity of its approach directions makes that projection
countable. The connected Filippov plane consequently fails local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology TopologicalSpace
namespace TopologyByExample.FilippovPlane

/-- A path in the resolution has endpoints in the same fibre. -/
theorem projection_eq_of_joined {p q : Space} (h : Joined p q) : projection p = projection q := by
  obtain ⟨γ⟩ := h
  have hf := continuous_projection.comp γ.continuous
  have hc := countable_range_of_approach_directions (projection ∘ γ)
    (fun a ↦ direction a ∘ γ) (fun a ↦ (continuous_direction a).comp γ.continuous)
    (fun a t ↦ coe_direction_eq_div_norm (γ t) a)
  have hs := hc.isTotallyDisconnected _ (Subset.rfl) (isPreconnected_range hf)
  simpa using hs (mem_range_self (0 : unitInterval)) (mem_range_self (1 : unitInterval))

/-- Points over distinct planar centres are in distinct path components. -/
theorem not_pathPreconnected : ¬PathPreconnectedSpace Space := by
  intro h
  have he := projection_eq_of_joined (h.joined (lift 0 1) (lift 1 1))
  exact zero_ne_one (α := ℂ) he

/-- The Filippov plane is connected and fails local path connectedness. -/
theorem not_locallyPathConnected : ¬LocallyPathConnectedSpace Space :=
  fun _ ↦ not_pathPreconnected pathPreconnectedSpace_of_locallyPathConnectedSpace

end TopologyByExample.FilippovPlane

namespace TopologyByExample.OpenProblems.Solutions.FilippovPlane

open FrontierMined TopologyByExample.FilippovPlane

/-- A regular separable locally compact locally connected space failing local path connectedness. -/
theorem op5158 :
    OtherPropertiesRowMUA5x010RegularAndLocallyConnectedAndNotLocallyPathConnH8D6418 :=
  ⟨Space, inferInstance, inferInstance, not_locallyPathConnected, inferInstance,
    inferInstance, inferInstance⟩

/-- The resolved plane satisfies the connected, normal version of the frontier question. -/
theorem op5199 :
    OtherPropertiesRowMUA6x064NormalAndConnectedAndNotPathConnectedAndLocallyHB148BD :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, not_pathPreconnected,
    inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.FilippovPlane

end
end _Consolidated_050

-- Source: TbeOp0562/Sentence.lean
section _Consolidated_051

/-!
# A first-order sentence on Cantor cube images for TBE-OP-0562

The topology and its carrier are variables. A family of opens in the topology
gives a map from a closed subset onto a Cantor cube when its traces there are
clopen and realize every membership pattern. The two bounds on the number of
coordinates are uncountability and cardinality at least the continuum.

An infinite set almost contained in every neighbourhood of one point
represents a nontrivial convergent sequence. All subsets, injections and
families quantified over belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing ZFFormula PerfectNormal

/-- Two distinct points have disjoint open neighbourhoods. -/
def hausdorffF (x t : ℕ) : ZFFormula :=
  ball x (ball (x + 1) ((ZFFormula.not (.eq 1 0)).imp
    (bex (t + 2) (bex (t + 3) (.and (.mem 3 1) (.and (.mem 2 0)
      (ball (x + 4) (.not (.and (.mem 0 2) (.mem 0 1))))))))))

/-- Injection into some natural number. -/
def finiteSetF (a w : ℕ) : ZFFormula :=
  bex w (hasInjectionF (a + 1) 0)

/-- An infinite set with only finitely many members outside each neighbourhood. -/
def convergesF (x t w : ℕ) : ZFFormula :=
  bex x (.ex (.and (subset 0 (x + 2)) (.and (.not (finiteSetF 0 (w + 2)))
    (ball (t + 2) ((ZFFormula.mem 2 0).imp
      (.ex (.and (subset 0 2) (.and (finiteSetF 0 (w + 4))
        (ball 2 ((ZFFormula.mem 0 2).or (.mem 0 1)))))))))))

/-- For each `U` in the family `d`, an open agrees with its complement off `o`. -/
def complementsF (x t d o : ℕ) : ZFFormula :=
  ball d (bex (t + 1) (ball (x + 2) ((ZFFormula.not (.mem 0 (o + 3))).imp
    ((ZFFormula.mem 0 1).iff (.not (.mem 0 2))))))

/-- Every membership pattern on `d` is realized outside `o`. -/
def patternsF (x d o : ℕ) : ZFFormula :=
  all ((subset 0 (d + 1)).imp (bex (x + 1) (.and (.not (.mem 0 (o + 2)))
    (ball (d + 2) ((ZFFormula.mem 1 0).iff (.mem 0 2))))))

/-- An internal family of coordinates for a map onto a Cantor cube. -/
def familyF (x t d : ℕ) : ZFFormula :=
  .and (subset d t) (bex t (.and (complementsF (x + 1) (t + 1) (d + 1) 0)
    (patternsF (x + 1) (d + 1) 0)))

/-- A cube image of weight at least `𝔠` if `large`, otherwise of uncountable weight. -/
def cubeF (x t w p : ℕ) (large : Bool) : ZFFormula :=
  .ex (.and (familyF (x + 1) (t + 1) 0)
    (if large then hasInjectionF (p + 1) 0 else .not (hasInjectionF 0 (w + 1))))

/-- A compact Hausdorff space without nontrivial convergent sequences has the
larger cube image on some closed subset if it has the smaller one on any. -/
def sentence : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0)
    (all (all ((topologyF 1 0).imp ((compactF 1 0 3 false).imp ((hausdorffF 1 0).imp
      ((ZFFormula.not (convergesF 1 0 3)).imp ((cubeF 1 0 3 2 false).imp
        (cubeF 1 0 3 2 true)))))))))))

/-- The topological statement has no free variables. -/
theorem sentence_closed : sentence.IsSentence := rfl

/-- Hausdorff separation within the given carrier. -/
def HausdorffIn (X T : ZFSet.{0}) : Prop :=
  ∀ a ∈ X, ∀ b ∈ X, a ≠ b → ∃ U ∈ T, ∃ V ∈ T, a ∈ U ∧ b ∈ V ∧
    ∀ y ∈ X, ¬ (y ∈ U ∧ y ∈ V)

/-- Internal semantic version of the sequence condition. -/
def ConvergesIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∃ p ∈ X, ∃ A ∈ M, A ⊆ X ∧ (¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n) ∧
    ∀ U ∈ T, p ∈ U → ∃ F ∈ M, F ⊆ A ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn M F n) ∧
      ∀ y ∈ A, y ∈ U ∨ y ∈ F

/-- Clopen coordinates and all their patterns on the complement of `O`. -/
def FamilyIn (M : Set ZFSet.{0}) (X T D : ZFSet.{0}) : Prop :=
  D ⊆ T ∧ ∃ O ∈ T,
    (∀ U ∈ D, ∃ V ∈ T, ∀ q ∈ X, q ∉ O → (q ∈ V ↔ q ∉ U)) ∧
    ∀ A ∈ M, A ⊆ D → ∃ q ∈ X, q ∉ O ∧ ∀ U ∈ D, q ∈ U ↔ U ∈ A

/-- The domain of the map can be any closed subset of the carrier. -/
def CubeIn (M : Set ZFSet.{0}) (X T P : ZFSet.{0}) (large : Bool) : Prop :=
  ∃ D ∈ M, FamilyIn M X T D ∧
    if large then HasInjectionIn M P D else ¬ IsCountableIn M D

variable {M : Set ZFSet.{0}} [TransitiveModel M] {ρ : ℕ → ZFSet.{0}} {x t d w p : ℕ}

private theorem realize_hausdorff (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (hausdorffF x t) ρ ↔ HausdorffIn (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
    only [hausdorffF, HausdorffIn, realize_not, realize_eq, realize_and, realize_mem,
      realize_ball_of_transitive tr, realize_bex_of_transitive tr, realize_imp,
      envCons_zero, envCons_succ, ne_eq]

private theorem realize_finite {a : ℕ} (ha : ρ a ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (finiteSetF a w) ρ ↔ ∃ n ∈ ZFSet.omega, HasInjectionIn M (ρ a) n := by
  have tr := TransitiveModel.trans (M := M)
  have hw' : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [finiteSetF, realize_bex_of_transitive tr hw', ← hw]
  exact exists_congr fun n ↦ and_congr_right fun hn ↦
    realize_hasInjectionF tr (by exact ha) (tr hw' hn)

private theorem realize_converges (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (convergesF x t w) ρ ↔ ConvergesIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  rw [convergesF, ConvergesIn, realize_bex_of_transitive tr hx]
  refine exists_congr fun q ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun A ↦ and_congr_right fun ha ↦ ?_
  rw [realize_and, realize_subset tr ha, realize_and, realize_not,
    realize_finite ha (by exact hw), realize_ball_of_transitive tr (by exact ht)]
  refine and_congr Iff.rfl (and_congr Iff.rfl (forall_congr' fun U ↦ imp_congr_right fun _ ↦ ?_))
  rw [realize_imp, realize_mem, realize_ex]
  refine imp_congr Iff.rfl (exists_congr fun F ↦ and_congr_right fun hf ↦ ?_)
  rw [realize_and, realize_subset tr hf, realize_and, realize_finite hf (by exact hw),
    realize_ball_of_transitive tr (by exact ha)]
  simp only [realize_or, realize_mem, envCons_zero, envCons_succ]

private theorem realize_family (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hd : ρ d ∈ M) :
    Realize M (familyF x t d) ρ ↔ FamilyIn M (ρ x) (ρ t) (ρ d) := by
  have tr := TransitiveModel.trans (M := M)
  rw [familyF, FamilyIn, realize_and, realize_subset tr hd, realize_bex_of_transitive tr ht]
  refine and_congr Iff.rfl (exists_congr fun O ↦ and_congr_right fun _ ↦ ?_)
  rw [realize_and, patternsF, realize_all]
  refine and_congr ?_ (forall_congr' fun A ↦ imp_congr_right fun ha ↦ ?_)
  · simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [complementsF, realize_ball_of_transitive tr, realize_bex_of_transitive tr,
        realize_imp, realize_not, realize_mem, realize_iff, envCons_zero, envCons_succ]
  · rw [realize_imp, realize_subset tr ha, realize_bex_of_transitive tr (by exact hx)]
    simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_and, realize_not, realize_mem, realize_iff, realize_ball_of_transitive tr,
        envCons_zero, envCons_succ]

private theorem realize_cube (large : Bool) (hx : ρ x ∈ M) (ht : ρ t ∈ M)
    (hw : ρ w = ZFSet.omega) (hp : ρ p ∈ M) :
    Realize M (cubeF x t w p large) ρ ↔ CubeIn M (ρ x) (ρ t) (ρ p) large := by
  have tr := TransitiveModel.trans (M := M)
  have hw' : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [cubeF, CubeIn, realize_ex]
  refine exists_congr fun D ↦ and_congr_right fun hd ↦ ?_
  rw [realize_and, realize_family (by exact hx) (by exact ht) hd]
  refine and_congr Iff.rfl ?_
  cases large
  · simp only [ite_false, Bool.false_eq_true, realize_not]
    rw [realize_hasInjectionF tr hd (by exact hw')]
    simp only [IsCountableIn, envCons_succ, envCons_zero, hw]
  · simp only [ite_true]
    exact realize_hasInjectionF tr (by exact hp) hd

/-- Semantics of the cube-image statement in a transitive model of ZFC. -/
theorem satisfies_sentence :
    Satisfies M sentence ↔
    ∀ X ∈ M, ∀ T ∈ M, IsTopologyIn M X T → CompactIn M X T false → HausdorffIn X T →
      ¬ ConvergesIn M X T → CubeIn M X T (TransitiveModel.powersetIn M ZFSet.omega) false →
      CubeIn M X T (TransitiveModel.powersetIn M ZFSet.omega) true := by
  have tr := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  let ρ := envCons (TransitiveModel.powersetIn M ZFSet.omega)
    (envCons ZFSet.omega (fun _ ↦ (∅ : ZFSet.{0})))
  let body : ZFFormula :=
    (topologyF 1 0).imp ((compactF 1 0 3 false).imp ((hausdorffF 1 0).imp
      ((ZFFormula.not (convergesF 1 0 3)).imp ((cubeF 1 0 3 2 false).imp (cubeF 1 0 3 2 true)))))
  have aux : Satisfies M sentence ↔ Realize M (all (all body)) ρ := by
    unfold Satisfies sentence
    constructor
    · rintro ⟨W, hW, he, P, hP, hP', h⟩
      rw [realize_isOmega_iff tr hW] at he
      change W = ZFSet.omega at he
      subst W
      rw [realize_isPowersetF (by exact hw) hP] at hP'
      change P = TransitiveModel.powersetIn M ZFSet.omega at hP'
      subst P
      exact h
    · intro h
      exact ⟨_, hw, (realize_isOmega_iff tr hw).mpr rfl, _, hp,
        (realize_isPowersetF (by exact hw) hp).mpr rfl, h⟩
  rw [aux, realize_all]
  refine forall_congr' fun X ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_all]
  refine forall_congr' fun T ↦ imp_congr_right fun ht ↦ ?_
  simp only [body, realize_imp, realize_not]
  rw [realize_topologyF (by exact hx) ht, realize_compactF false (by exact hx) rfl,
    realize_hausdorff (by exact hx) ht, realize_converges (by exact hx) ht rfl,
    realize_cube false (by exact hx) ht rfl (by exact hp),
    realize_cube true (by exact hx) ht rfl (by exact hp)]
  rfl

/-- Under internal CH the same family of clopens suffices for both bounds.
All cardinal comparisons and both maps are interpreted in the model. -/
theorem satisfies_sentence_of_ch (h : CHIn M) : Satisfies M sentence := by
  rw [satisfies_sentence]
  rintro X _ T _ _ _ _ _ ⟨D, hd, hD, hsize⟩
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  have hle : HasInjectionIn M (aleph1In M) D :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hd hw hsize
  exact ⟨D, hd, hD, hasInjectionIn_trans (TransitiveModel.powersetIn_mem hw) aleph1In_mem hd h hle⟩

/-- A countable transitive model satisfies the topological sentence. -/
theorem model : ∃ N : CTM.{0}, Satisfies N.carrier sentence := by
  obtain ⟨N, hN⟩ := chIndependentOfZFC.model
  exact ⟨N, satisfies_sentence_of_ch (satisfies_chSentence_iff.mp hN)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end
end _Consolidated_051

-- Source: VaughanCharges/Problems.lean
section _Consolidated_052

/-!
# Countable and sequential compactness in a nonnormal locally connected space

The convex space of charges with bounded support on Vaughan's space is locally
path connected. Every sequence lies in a compact face, and the point masses form
a closed nonnormal subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.VaughanCharges

open FrontierMined TopologyByExample.VaughanCharges

/-- The charge space witnesses the countably compact frontier question. -/
theorem op5206 :
    OtherPropertiesRowMUA5x072CompletelyRegularAndNotNormalAndLocallyConnecteH835956 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- The same space witnesses the sequentially compact frontier question. -/
theorem op5218 :
    OtherPropertiesRowMUA5x087RegularAndNotNormalAndLocallyConnectedAndFirstCH300F82 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_normal, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.VaughanCharges

end
end _Consolidated_052

-- Source: TbeOp5269/Solution.lean
section _Consolidated_053

/-!
# TBE-OP-5269: a connected normal separable locally compact non-Lindelöf space

The witness is a ray compactification with an ordinally ordered remainder and
its last point removed. The dense ray supplies connectedness and separability.
The remainder has uncountably many coordinate cuts, giving an open cover
without a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5269

open RayCompactification

/-- A punctured ray compactification witnesses TBE-OP-5269. -/
theorem proved :
    OtherPropertiesRowMUA6x147RegularAndNormalAndConnectedAndSeparableAndNotLH006B3C :=
  ⟨Space, inferInstance, preconnectedSpace, not_lindelofSpace, normalSpace,
    inferInstance, separableSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5269

end
end _Consolidated_053
