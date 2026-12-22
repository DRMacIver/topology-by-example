/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Closure
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Decode
public import TopologyByExample.OpenProblems.Resolved.CompactProfileComponent
public import TopologyByExample.Operators.WedgeAt
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.HereditarySeparability
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Small connected completely normal compacta in the Cohen model

Under the Cohen splitting hypothesis the interval-valued branch space is a connected
compactum of size at most the continuum which is hereditarily separable and completely
normal and has no nontrivial convergent sequence. Gluing an arc at one point adds a
convergent sequence and keeps the other properties.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function Topology Cardinal

namespace TopologyByExample.IntervalSplitting

open OpenProblems.CompactProfiles

/-- The splitting principle for subsets of the reals gives a reflecting colouring. -/
theorem reflection_of_reals (h : BinarySplitting.RealHypothesis) :
    ∃ D : Colouring, D.chart.Reflection :=
  let ⟨hc, S, hs⟩ := h
  reflection_of_rows S hs hc

/-- The connected example: the interval-valued branch space. -/
public theorem op5934 (h : Forcing.SmallSplitting.CohenHypothesis) :
    CompactProfile0011011000100000011000000001 := by
  have hreal := Forcing.SmallSplitting.realHypothesis h
  obtain ⟨D, hr⟩ := reflection_of_reals hreal
  let V := D.chart
  let _ := V.topology
  exact ⟨Branch, V.topology, V.compact, V.embedding.t2Space,
    (card_branch.trans hreal.1).le, V.not_seqCompact V.embedding hr,
    V.noConvergentSequence V.embedding hr, V.completelyNormal V.embedding hr,
    V.hereditarilySeparable V.embedding hr, V.preconnectedSpace V.embedding⟩

/-- The disconnected companion, by the library's component equivalence. -/
public theorem op5933 (h : Forcing.SmallSplitting.CohenHypothesis) :
    CompactProfile0011011000100000011000000000 :=
  OpenProblems.Solutions.CompactProfileComponent.op5934_iff_op5933.mp (op5934 h)

section Wedge

variable {Y : Type} [TopologicalSpace Y] (y₀ : Y)

local notation "W" => WedgeAt Y unitInterval y₀ 0

private theorem closed_zero : IsClosed ({0} : Set unitInterval) := isClosed_singleton

private theorem wedge_compact [CompactSpace Y] : CompactSpace W := by
  refine ⟨?_⟩
  rw [← WedgeAt.range_inl_union_range_inr]
  exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)

omit [TopologicalSpace Y] in
private theorem wedge_card (hy : #Y ≤ 𝔠) : #W ≤ 𝔠 := by
  have hs : Surjective (Sum.elim (WedgeAt.inl (Y := unitInterval) (x₀ := y₀) (y₀ := 0))
      WedgeAt.inr) := by
    intro w
    have hw : w ∈ range (WedgeAt.inl (Y := unitInterval) (x₀ := y₀) (y₀ := 0)) ∪
        range WedgeAt.inr := by
      rw [WedgeAt.range_inl_union_range_inr]; exact mem_univ w
    rcases hw with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨Sum.inl a, rfl⟩
    · exact ⟨Sum.inr b, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_sum, lift_id, lift_id, mk_unitInterval]
  calc #Y + 𝔠 ≤ 𝔠 + 𝔠 := add_le_add_left hy _
    _ = 𝔠 := continuum_add_self

private theorem wedge_not_seqCompact (hn : ¬ SeqCompactSpace Y) : ¬ SeqCompactSpace W := by
  intro hw
  apply hn
  have he := WedgeAt.isClosedEmbedding_inl (X := Y) (x₀ := y₀) closed_zero
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨w, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq (WedgeAt.inl (Y := unitInterval)
    (x₀ := y₀) (y₀ := 0) ∘ u)
  have hw : w ∈ range (WedgeAt.inl (Y := unitInterval) (x₀ := y₀) (y₀ := 0)) :=
    he.isClosed_range.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self _)
  obtain ⟨y, rfl⟩ := hw
  exact ⟨y, mem_univ y, φ, hφ, he.isInducing.tendsto_nhds_iff.mpr ht⟩

private def seqI (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by positivity, by
    rw [div_le_one (by positivity)]; exact le_add_of_nonneg_left n.cast_nonneg⟩

private theorem wedge_sequence : HasNontrivialConvergentSequence W := by
  refine ⟨⟨fun n ↦ WedgeAt.inr (seqI n), WedgeAt.inr 0, ?_, ?_⟩⟩
  · intro m n hmn
    have h := congrArg Subtype.val (WedgeAt.inr_injective hmn)
    simpa only [seqI, one_div, inv_inj, add_left_inj, Nat.cast_inj] using h
  · refine (WedgeAt.continuous_inr.tendsto _).comp ?_
    rw [tendsto_subtype_rng]
    exact tendsto_one_div_add_atTop_nhds_zero_nat

private theorem wedge_hereditarilySeparable [T1Space Y] [HereditarilySeparableSpace Y] :
    HereditarilySeparableSpace W := by
  have hl := WedgeAt.isClosedEmbedding_inl (X := Y) (x₀ := y₀) closed_zero
  have hr := WedgeAt.isClosedEmbedding_inr (X := Y) (y₀ := (0 : unitInterval))
    (isClosed_singleton (x := y₀))
  refine hereditarilySeparableSpace_of_iUnion (ι := Bool)
    (K := fun b ↦ if b then range (WedgeAt.inl (Y := unitInterval) (x₀ := y₀) (y₀ := 0))
      else range WedgeAt.inr) ?_ fun b ↦ ?_
  · rw [← WedgeAt.range_inl_union_range_inr, union_comm]
    ext z
    simp only [mem_iUnion, Bool.exists_bool, Bool.false_eq_true, ↓reduceIte, mem_union]
  · cases b
    · have : HereditarilySeparableSpace unitInterval :=
        CompactHausdorff.secondCountable_hereditarilySeparable
      exact Factors.hereditarilySeparable hr.isEmbedding.toHomeomorph.symm.isEmbedding
    · exact Factors.hereditarilySeparable hl.isEmbedding.toHomeomorph.symm.isEmbedding

end Wedge

/-- The connected example with a convergent sequence: glue an arc to the branch space. -/
public theorem op5940 (h : Forcing.SmallSplitting.CohenHypothesis) :
    CompactProfile0011011000100100011000000001 := by
  have hreal := Forcing.SmallSplitting.realHypothesis h
  obtain ⟨D, hr⟩ := reflection_of_reals hreal
  let V := D.chart
  let _ := V.topology
  have : CompactSpace Branch := V.compact
  have : T2Space Branch := V.embedding.t2Space
  have : CompletelyNormalSpace Branch := V.completelyNormal V.embedding hr
  have : HereditarilySeparableSpace Branch := V.hereditarilySeparable V.embedding hr
  have : PreconnectedSpace Branch := V.preconnectedSpace V.embedding
  let y₀ : Branch := ⟨fun _ ↦ 0⟩
  exact ⟨WedgeAt Branch unitInterval y₀ 0, inferInstance, wedge_compact y₀,
    (WedgeAt.t2Space_iff isClosed_singleton closed_zero).mpr ⟨inferInstance, inferInstance⟩,
    wedge_card y₀ (card_branch.trans hreal.1).le,
    wedge_not_seqCompact y₀ (V.not_seqCompact V.embedding hr), wedge_sequence y₀,
    (WedgeAt.completelyNormalSpace_iff isClosed_singleton closed_zero).mpr
      ⟨inferInstance, inferInstance⟩,
    wedge_hereditarilySeparable y₀,
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.IntervalSplitting
