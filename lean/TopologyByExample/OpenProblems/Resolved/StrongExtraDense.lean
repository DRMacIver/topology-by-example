/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Choose

/-!
# Many almost disjoint dense subsets of one countable set

Sample a dense sequence in a separable Cantor cube, revisiting every
term at arbitrarily late stages. Reserve countably many coordinates.
At stage `n`, keep all but the tail of those coordinates untouched.
On that tail, put one true bit recording the stage and a finite binary
string of length `n`. Thus each infinite binary string chooses a dense
set. Two such sets can share only samples from before the first
differing bit is recorded.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

/-- An infinite Cantor cube of weight at most continuum admits a
countable set containing continuum many pairwise almost disjoint
dense subsets. -/
public theorem samples (A : Type) [Infinite A] (ha : #A ≤ 𝔠) :
    ∃ (N : Set (A → Bool)) (D : (ℕ → Bool) → Set (A → Bool)), N.Countable ∧
      (∀ i, Dense (D i)) ∧ (∀ i, D i ⊆ N) ∧ ∀ i j, i ≠ j → (D i ∩ D j).Finite := by
  classical
  obtain ⟨e⟩ : Nonempty (A ↪ (ℕ → Bool)) := by
    apply (le_def _ _).mp
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using ha
  have : SeparableSpace (A → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (A → Bool)
  let r := Infinite.natEmbedding A
  let tag (p : ℕ × ℕ) := Nat.pair p.1 p.2
  let g (p : ℕ × ℕ) (a : A) : Bool :=
    if ∃ t, p.1 ≤ t ∧ r t = a then decide (a = r (tag p)) else d p.1.unpair.1 a
  have read (p : ℕ × ℕ) (t : ℕ) (ht : p.1 ≤ t) :
      g p (r t) = true ↔ t = tag p := by
    have hx : ∃ k, p.1 ≤ k ∧ r k = r t := ⟨t, ht, rfl⟩
    simp only [g, ite_eq_left hx, decide_eq_true_eq, r.injective.eq_iff]
  have same (p q : ℕ × ℕ) (he : g p = g q) : tag q ≤ tag p := by
    by_contra! h
    have hy := (read q _ (Nat.left_le_pair _ _)).mpr rfl
    rw [← he] at hy
    exact h.ne' ((read p _ ((Nat.left_le_pair _ _).trans h.le)).mp hy)
  have inj : Function.Injective g := by
    intro p q he
    exact Prod.ext_iff.mpr (Nat.pair_eq_pair.mp (le_antisymm (same q p he.symm) (same p q he)))
  choose code hcode using fun n : ℕ ↦ Countable.exists_injective_nat (Fin n → Bool)
  let point (i : ℕ → Bool) (n : ℕ) := g (n, code n fun k ↦ i k.val)
  refine ⟨range g, fun i ↦ range (point i), countable_range _, fun i ↦ ?_, ?_, ?_⟩
  · apply dense_iff_inter_open.mpr
    intro U ho hn
    obtain ⟨_, hx, k, rfl⟩ := dense_iff_inter_open.mp hd U ho hn
    obtain ⟨F, W, hw, hsub⟩ := isOpen_pi_iff.mp ho _ hx
    obtain ⟨M, hM⟩ := (F.finite_toSet.preimage r.injective.injOn).bddAbove
    let n := Nat.pair k (M + 1)
    refine ⟨point i n, hsub ?_, mem_range_self _⟩
    intro a ha'
    have hnot : ¬ ∃ t, n ≤ t ∧ r t = a := by
      rintro ⟨t, ht, rfl⟩
      exact (Nat.lt_succ_self M).not_ge ((Nat.right_le_pair k (M + 1)).trans (ht.trans (hM ha')))
    simpa only [point, g, ite_eq_right hnot, n, Nat.unpair_pair] using (hw a ha').2
  · rintro i _ ⟨n, rfl⟩
    exact mem_range_self _
  · intro i j hij
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hij
    refine ((finite_Iic k).image (point i)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, m, hm⟩
    obtain ⟨rfl, he⟩ := Prod.mk.inj (inj hm)
    refine ⟨_, mem_Iic.mpr (le_of_not_gt fun h ↦ ?_), rfl⟩
    exact hk (congrFun (hcode _ he) ⟨k, h⟩).symm

end TopologyByExample.OpenProblems.Resolved.StrongExtra
