/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionCompact
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Right-hand convergence and the α₁ property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {x : Line I} {S : Set (Line I)}

/-- A converging set together with its limit is compact. -/
theorem compact_insert (h : Alpha.Converges x S) : IsCompact (insert x S) := by
  have ht : Tendsto (Subtype.val : S → Line I) cofinite (𝓝 x) := by
    intro V hv
    apply mem_cofinite.mpr
    exact ((h V hv).preimage Subtype.val_injective.injOn).subset fun y hy ↦ ⟨y.property, hy⟩
  simpa only [Subtype.range_val] using ht.isCompact_insert_range_of_cofinite

/-- All but finitely many terms belong to any right half-interval at the limit. -/
theorem right_finite (h : Alpha.Converges x S) {b : ℝ} (hb : x.val < b) :
    (S \ (val ⁻¹' Ico x.val b)).Finite := by
  obtain ⟨a, ha, he⟩ := compact_gaps (compact_insert h) x (mem_insert _ _)
  refine (h (val ⁻¹' Ioo a b) ((isOpen_Ioo.preimage continuous_val).mem_nhds
    (show x.val ∈ Ioo a b from ⟨ha, hb⟩))).subset fun y hy ↦ ⟨hy.1, fun ht ↦ hy.2 ?_⟩
  exact ⟨he y (mem_insert_of_mem _ hy.1) ht.1, ht.2⟩

theorem alpha_one (I : Rule) : Alpha.Space .one (Line I) := by
  constructor
  intro x s hs _
  obtain ⟨b, hanti, hb, ht⟩ := exists_seq_strictAnti_tendsto x.val
  let A := ⋃ n, s n ∩ (val ⁻¹' Ico x.val (b n))
  have ha : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ inter_subset_left
  have hfin (n : ℕ) : (s n \ A).Finite := by
    apply (right_finite (hs n).2.2 (hb n)).subset
    exact fun z hz ↦ ⟨hz.1, fun hm ↦ hz.2 (mem_iUnion.mpr ⟨n, hz.1, hm⟩)⟩
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha,
    ((hs 0).2.1.sdiff (hfin 0)).mono ?_, ?_, hfin⟩
  · exact fun z hz ↦ by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩
  intro U hu
  obtain ⟨c, hc, hU⟩ := right hu
  obtain ⟨N, hn⟩ := (ht.eventually (gt_mem_nhds hc)).exists
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦
    (hs n).2.2 U hu).subset ?_
  rintro z ⟨hz, hzu⟩
  obtain ⟨n, hzn, hzb⟩ := mem_iUnion.mp hz
  refine mem_iUnion₂.mpr ⟨n, show n < N from lt_of_not_ge fun h ↦ hzu (hU ?_), hzn, hzu⟩
  exact ⟨hzb.1, hzb.2.trans_le ((hanti.antitone h).trans hn.le)⟩

theorem not_seq (I : Rule) : ¬SequentiallyDiscreteSpace (Line I) := by
  intro h
  obtain ⟨u, hu, ht⟩ := from_right (⟨0⟩ : Line I)
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto u _ ht).exists
  exact (hu n).ne (congrArg val hn.symm)

end TopologyByExample.LeftDeletion.Line
