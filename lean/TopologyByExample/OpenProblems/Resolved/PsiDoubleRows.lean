/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0838Part02
import Mathlib.Tactic.Choose
import Mathlib.Analysis.Real.Cardinality

/-!
# Repeating a countable list of rows on a prescribed countable set of columns

Use the countable matrix theorem from Deklan Webster’s solution of TBE-OP-0838
with the roles of rows and columns exchanged. Each row has a final zero segment
and a diagonal marker. The free entries before the marker allow a later list of
rows to imitate an earlier one on all the earlier tests, even after attaching a
real label to every list and requiring the two real labels to coincide.

This file was written by Codex (OpenAI’s GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Order
open Cardinal hiding univ
open scoped unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0838

namespace TopologyByExample.OpenProblems.Resolved.PsiDouble

private theorem seq_small {D E : Type} [Countable D] (h : #E ≤ 𝔠) : #(D → E) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left continuum_pos.ne'
    mk_le_aleph0).trans continuum_power_aleph0.le)

/-- Rows with diagonal markers admitting simultaneous matches on countably many tests. -/
public theorem rows : ∃ r : Index → Cube,
    (∀ i, r i i = 1) ∧ (∀ i k, i < k → r i k = 0) ∧
    ∀ (u v : Index → ℕ → Index) (c : Index → ℝ),
      ∃ i j, i < j ∧ c i = c j ∧ (∀ n, u i n < j) ∧
        ∀ n m, r (u j n) (v i m) = r (u i n) (v i m) := by
  classical
  obtain ⟨g, hg⟩ := exists_patterns
  let r : Index → Cube := fun i k ↦ if k < i then g k i else if k = i then 1 else 0
  refine ⟨r, fun i ↦ by simp [r], fun i k h ↦ by simp [r, h.not_gt, h.ne'], ?_⟩
  intro u v c
  let U (i : Index) := insert i (range (u i) ∪ range (v i))
  obtain ⟨T, R, P, hp, a, hT, hR, hlow, ha, hm⟩ := hg U
    (fun _ ↦ ((countable_range _).union (countable_range _)).insert _) (fun _ ↦ mem_insert _ _)
  have := hR.to_subtype
  let b (i : Index) : R ⊕ P → Index := Sum.elim Subtype.val (a i)
  have enc (i) (hi : i ∈ T) (n : ℕ) : ∃ t, b i t = u i n := by
    have h : u i n ∈ U i := mem_insert_of_mem _ (Or.inl (mem_range_self _))
    rw [(ha i hi).1] at h
    rcases h with h | ⟨s, hs⟩
    · exact ⟨Sum.inl ⟨_, h⟩, rfl⟩
    · exact ⟨Sum.inr s, hs⟩
  have hn : Nonempty (R ⊕ P) := by
    obtain ⟨i, hi⟩ := nonempty_coe_sort.mp (mk_ne_zero_iff.mp (hT.trans_ne regular_L.ne_zero))
    exact ⟨(enc i hi 0).choose⟩
  choose! q hq using enc
  let root (i : Index) (s : P) (k : R) := r (a i s) k.val
  let petal (i : Index) (s t : P) := r (a i t) (a i s)
  obtain ⟨w, hw⟩ := thin hT c (mk_real.trans_lt continuum_lt_L)
  obtain ⟨d, hd⟩ := thin hw q ((seq_small (mk_le_aleph0.trans aleph0_le_continuum)).trans_lt
    continuum_lt_L)
  obtain ⟨p, hq'⟩ := thin hd root ((seq_small (seq_small mk_unitInterval.le)).trans_lt
    continuum_lt_L)
  obtain ⟨M₀, hM⟩ := thin hq' petal ((seq_small (seq_small mk_unitInterval.le)).trans_lt
    continuum_lt_L)
  obtain ⟨i, hi, j, hj, hij, hcross⟩ := hm _ (inter_subset_left.trans
    (inter_subset_left.trans (inter_subset_left.trans inter_subset_left))) hM M₀
  have hit : i ∈ T := hi.1.1.1.1
  have hjt : j ∈ T := hj.1.1.1.1
  have hqij : q i = q j := (show q i = d from hi.1.1.2).trans (Eq.symm hj.1.1.2)
  have hr : root i = root j := (show root i = p from hi.1.2).trans (Eq.symm hj.1.2)
  have hjp : ∃ t, a j t = j := by
    have hjU : j ∈ U j := mem_insert _ _
    rw [(ha j hjt).1] at hjU
    exact hjU.resolve_left fun h ↦ (lt_irrefl j) (hlow j hjt j h)
  refine ⟨i, j, hij, (show c i = w from hi.1.1.1.2).trans (Eq.symm hj.1.1.1.2), ?_, ?_⟩
  · intro n
    rw [← hq i hit n]
    cases q i n with
    | inl k => exact hlow j hjt k k.property
    | inr s =>
      obtain ⟨t, ht⟩ := hjp
      exact (hcross s t).1.trans_eq ht
  intro n m
  rw [← hq i hit n, ← hq j hjt n, ← hqij]
  cases q i n with
  | inl _ => rfl
  | inr s =>
    change r (a j s) (v i m) = r (a i s) (v i m)
    have h : v i m ∈ U i := mem_insert_of_mem _ (Or.inr (mem_range_self _))
    rw [(ha i hit).1] at h
    rcases h with h | ⟨t, ht⟩
    · exact congrFun (congrFun hr.symm s) ⟨_, h⟩
    · rw [← ht]
      have hm' : petal i = M₀ := hi.2
      exact (ite_eq_left (hcross t s).1).trans
        ((hcross t s).2.trans (congrFun (congrFun hm' t) s).symm)

end TopologyByExample.OpenProblems.Resolved.PsiDouble
