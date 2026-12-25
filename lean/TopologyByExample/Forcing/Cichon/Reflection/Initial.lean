/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Ordered

/-!
# Choosing a regular cutoff for any initial part

Retain the gaps before a chosen index and close every subsequent gap.
If the last retained strict inequality starts at μ, taking its cardinal
successor as cutoff works regardless of any intervening equalities.
Use ℵ₁ when there is no retained strict gap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

/-- Retain the first n gap decisions and impose equalities from then on. -/
def initial (e : Pattern 4) (n : ℕ) : Pattern 4 :=
  fun i => if i.val < n then e i else false

theorem initial_zero (e : Pattern 4) : initial e 0 = ⊥ := by
  funext i
  exact ite_eq_right (Nat.not_lt_zero _)

theorem initial_all (e : Pattern 4) {n : ℕ} (hn : 9 ≤ n) : initial e n = e :=
  funext fun i => ite_eq_left (i.isLt.trans_le hn)

theorem initial_initial (e : Pattern 4) (n m : ℕ) :
    initial (initial e n) m = initial e (min n m) := by
  funext i
  simp only [initial, lt_min_iff]
  split_ifs <;> first | rfl | omega

variable {M : Set ZFSet.{u}} [TransitiveModel M] {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}

private theorem cutoff_at_gap (h : ExactIn M v) (hg : Gaps v e)
    (i : Fin 9) (hi : e i = true) :
    surviving (cardSuccIn M (v i.castSucc)) v e = initial e (i.val + 1) := by
  have hlt := hg i
  rw [ite_eq_left hi] at hlt
  have hm := entry_cardinal h i.castSucc
  have ht := successor_subset hm.1 (entry_cardinal h i.succ).2 hlt
  funext j
  unfold surviving initial
  by_cases hj : j.val < i.val + 1
  · have hs := entry_mono h hg (i := j.castSucc) (j := i.castSucc)
      (show j.val ≤ i.val from Nat.le_of_lt_succ hj)
    have he := (entry_cardinal h j.castSucc).2.1.mem_of_subset_of_mem
      (isOrdinal_cardSuccIn hm.1) hs (mem_cardSuccIn_of_isOrdinal hm.1 hm.2.1)
    rw [ite_eq_left he, ite_eq_left hj]
  · have hs := entry_mono h hg (i := i.succ) (j := j.castSucc)
      (show i.val + 1 ≤ j.val from Nat.le_of_not_lt hj)
    have he : v j.castSucc ∉ cardSuccIn M (v i.castSucc) :=
      fun he => mem_irrefl _ (hs (ht he))
    rw [ite_eq_right he, ite_eq_right hj]

theorem exists_cutoff (h : ExactIn M v) (hg : Gaps v e) (n : ℕ) :
    ∃ κ ∈ M, IsRegularCardinalIn M κ ∧ omega ∈ κ ∧ surviving κ v e = initial e n := by
  induction n with
  | zero =>
    refine ⟨aleph1In M, aleph1In_mem, isRegularCardinalIn_aleph1In, omega_mem_aleph1In, ?_⟩
    rw [initial_zero]
    funext i
    exact ite_eq_right (fun he => mem_irrefl _ (entry_mono h hg (Fin.zero_le i.castSucc)
      (h.one.symm ▸ he)))
  | succ n ih =>
    by_cases hl : n < 9
    · let i : Fin 9 := ⟨n, hl⟩
      by_cases hi : e i = true
      · have hm := entry_cardinal h i.castSucc
        have hu := entry_uncountable h hg i.castSucc
        obtain ⟨hr, hw⟩ := isRegularCardinalIn_cardSuccIn hm.1 hm.2
          (hm.2.1.isTransitive _ hu)
        exact ⟨_, cardSuccIn_mem hm.1, hr, hw, cutoff_at_gap h hg i hi⟩
      have he : initial e (n + 1) = initial e n := by
        funext j
        by_cases hj : j.val = n
        · have hij : j = i := Fin.ext hj
          rw [hij]
          simp [initial, Bool.eq_false_iff.mpr hi]
        · simp only [initial, show j.val < n + 1 ↔ j.val < n by omega]
      rwa [he]
    · have hn : 9 ≤ n := Nat.le_of_not_lt hl
      rw [initial_all e (hn.trans (Nat.le_succ _))]
      rwa [initial_all e hn] at ih

end TopologyByExample.Forcing.Reflection
