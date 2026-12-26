/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Guess
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Expansion of a stationary family by diamond

Guess base indices on a continuous image of controlled weight, then use
complete normality to separate the two classes of the resulting partition.
This extends the argument of TreeIncidence.LargeSeparation by Deklan Webster to
arbitrary compact Hausdorff completely normal spaces.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Cardinals Cardinals.Standard

variable {X J : Type} [TopologicalSpace X] [LinearOrder J]
  [CompletelyNormalSpace X] {S : Set J} {y : J → X}

private theorem separate_image (hd : LabelDiamond S) (hs : IsStationary S)
    (hw : weight X ≤ #J) (hi : IsolatedMarks S y) :
    ∃ A ⊆ S, IsStationary A ∧ ∃ O : J → Set X,
      (∀ a, IsOpen (O a)) ∧ (∀ a ∈ A, y a ∈ O a) ∧ A.PairwiseDisjoint O := by
  classical
  obtain ⟨a₀, -⟩ := hs.nonempty
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  obtain ⟨e⟩ : Nonempty (B ↪ J) := hB.trans hw
  obtain ⟨b, hbb, -⟩ := hb.exists_subset_of_mem_open (mem_univ (y a₀)) isOpen_univ
  have : Nonempty B := ⟨⟨b, hbb⟩⟩
  let W (j) := (invFun e j).val
  have ho (j) : IsOpen (W j) := hb.isOpen (invFun e j).property
  obtain ⟨d, hd⟩ := hd
  let P (a : J) := ⋃ b ∈ S, ⋃ (_ : b < a), ⋃ (_ : (d a b).1 = false), W (d a b).2
  let R := {a | y a ∈ closure (P a)}
  obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ :=
    (hi.separated (inter_subset_left (t := R)) (sdiff_subset (t := R))
      (disjoint_left.mpr fun _ h h' ↦ h'.2 h.2))
  let L (a : J) := if a ∈ R then U else V
  have hL (a) (ha : a ∈ S) : IsOpen (L a) ∧ y a ∈ L a := by
    unfold L
    split
    · exact ⟨hu, hU ⟨a, ⟨ha, ‹_›⟩, rfl⟩⟩
    · exact ⟨hv, hV ⟨a, ⟨ha, ‹_›⟩, rfl⟩⟩
  have pick (a) : ∃ j, a ∈ S → y a ∈ W j ∧ W j ⊆ L a := by
    by_cases ha : a ∈ S
    · obtain ⟨t, ht, hm, hsub⟩ := hb.exists_subset_of_mem_open (hL a ha).2 (hL a ha).1
      refine ⟨e ⟨t, ht⟩, fun _ ↦ ?_⟩
      simp only [W, leftInverse_invFun e.injective (⟨t, ht⟩ : B)]
      exact ⟨hm, hsub⟩
    exact ⟨a₀, fun h ↦ (ha h).elim⟩
  choose f hf using pick
  let z (b : J) := (decide (b ∈ R), f b)
  let A := {a | a ∈ S ∧ ∀ b < a, d a b = z b}
  have hprev (a) (ha : a ∈ A) : P a ⊆ V := by
    refine iUnion₂_subset fun b hb ↦ iUnion_subset fun hba ↦ iUnion_subset fun hfalse ↦ ?_
    rw [ha.2 b hba] at hfalse ⊢
    have hbr : b ∉ R := of_decide_eq_false hfalse
    exact (hf b hb).2.trans (ite_eq_right hbr).subset
  have hn (a) (ha : a ∈ A) : a ∉ R :=
    fun har ↦ disjoint_left.mp (hdis.closure_right hu)
      (hU ⟨a, ⟨ha.1, har⟩, rfl⟩) (closure_mono (hprev a ha) har)
  let O (a) := W (f a) \ closure (P a)
  have hpair (a) (ha : a ∈ A) (b) (hb : b ∈ A) (h : b < a) :
      Disjoint (O a) (O b) := by
    refine disjoint_left.mpr fun x h₁ h₂ ↦ h₁.2 (subset_closure (mem_iUnion₂.mpr
      ⟨b, hb.1, mem_iUnion.mpr ⟨h, ?_⟩⟩))
    rw [ha.2 b h]
    exact mem_iUnion.mpr ⟨decide_eq_false (hn b hb), h₂.1⟩
  exact ⟨A, fun _ h ↦ h.1, hd z, O, fun _ ↦ (ho _).sdiff isClosed_closure,
    fun a ha ↦ ⟨(hf a ha.1).1, hn a ha⟩, fun a ha b hb h ↦
      (lt_or_gt_of_ne h).elim (fun h ↦ (hpair b hb a ha h).symm) (hpair a ha b hb)⟩

/-- An ordinal-valued diamond sequence gives a stationary subfamily with
pairwise disjoint open expansions, at any weight. -/
theorem separate_marks [T2Space X] [CompactSpace X] (hj : ℵ₀ ≤ #J)
    (hd : LabelDiamond S) (hs : IsStationary S) (hi : IsolatedMarks S y) :
    ∃ A ⊆ S, IsStationary A ∧ ∃ O : J → Set X,
      (∀ a, IsOpen (O a)) ∧ (∀ a ∈ A, y a ∈ O a) ∧ A.PairwiseDisjoint O := by
  choose O ho hy hu using fun a : S ↦ hi a.val a.property
  choose φ h0 h1 _ using fun i : S ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (isClosed_singleton (x := y i.val))
    (disjoint_singleton_right.mpr (not_not.mpr (hy i)))
  let q (x : X) (i : S) := φ i x
  have hq : Continuous q := continuous_pi fun i ↦ (φ i).continuous
  let e := rangeFactorization q
  have he : Continuous e := hq.rangeFactorization
  have : CompletelyNormalSpace (range q) :=
    completelyNormalSpace_of_isClosedMap_surjective he he.isClosedMap rangeFactorization_surjective
  have hw : weight (range q) ≤ #J :=
    (weight_subtype_le _).trans (weight_power_le (mk_subtype_le _)
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le hj))
  have hi' : IsolatedMarks S (e ∘ y) := by
    intro a ha
    let i : S := ⟨a, ha⟩
    let V : Set (range q) := {x | x.val i ≠ 0}
    have hv : IsOpen V := isOpen_ne_fun ((continuous_apply i).comp continuous_subtypeVal)
      continuous_const
    refine ⟨V, hv, ?_, fun b hb h ↦ hu i b hb ?_⟩
    · exact (h1 i (mem_singleton _)).trans_ne one_ne_zero
    · exact of_not_not fun hn ↦ h (h0 i hn)
  obtain ⟨A, ha, hA, V, hv, hm, hp⟩ := separate_image hd hs hw hi'
  exact ⟨A, ha, hA, fun a ↦ e ⁻¹' V a, fun a ↦ (hv a).preimage he, hm,
    fun _ hb _ hc hn ↦ (hp hb hc hn).preimage e⟩

end TopologyByExample.TightReflection
