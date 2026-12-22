/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankLabels

/-!
# Erasing an initial segment and inserting a fixed label

Erasure only increases the available rank bound. With one extra rank we
can insert a prescribed label just before the retained tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type} {x : Word G} {k m : ℕ}

/-- Leave the tail starting at m unchanged. -/
def erase (m : ℕ) (x : Word G) : Word G := fun n ↦ if m ≤ n then x n else none

/-- A label prescribed at m followed by the original tail. -/
def insertAt (m : ℕ) (g : G) (x : Word G) : Word G :=
  fun n ↦ if n = m then some g else erase (m + 1) x n

theorem Valid.erase_of_le (h : Valid x k) (hk : k ≤ m) : Valid (erase m x) m := by
  obtain ⟨_, c, l, r, hl, hr, he⟩ := h
  let f : Fin (k + 1) → Fin (m + 1) := fun i ↦ ⟨i.val, by omega⟩
  have hi : Function.Injective f := fun _ _ h ↦ Fin.ext (congrArg (fun j : Fin (m + 1) ↦ j.val) h)
  have hm : Monotone f := fun _ _ h ↦ h
  refine ⟨fun _ hn ↦ ite_eq_right (not_le.mpr hn),
    Function.extend f c (fun _ ↦ c 0), f ∘ l, f ∘ r,
    fun n ↦ hm (hl n), fun n ↦ hm (hr n), fun n hn ↦ ?_⟩
  rw [erase, ite_eq_left hn, he n (hk.trans hn)]
  simp only [Function.comp_apply, hi.eq_iff, hi.extend_apply]

theorem Valid.insert_of_lt (h : Valid x k) (hk : k < m) (g : G) :
    Valid (insertAt m g x) m := by
  obtain ⟨_, c, l, r, hl, hr, he⟩ := h
  let f : Fin (k + 1) → Fin (m + 1) := fun i ↦ ⟨i.val + 1, by omega⟩
  have hi : Function.Injective f := by
    intro a b hab
    exact Fin.ext (Nat.succ.inj (congrArg Fin.val hab))
  have hm : Monotone f := fun _ _ h ↦ Nat.succ_le_succ h
  let bump (u : ℕ → Fin (k + 1)) (n : ℕ) : Fin (m + 1) :=
    if m < n then f (u n) else 0
  refine ⟨fun n hn ↦ by simp [insertAt, erase, hn.ne, show ¬m + 1 ≤ n by omega],
    Function.extend f c (fun _ ↦ g), bump l, bump r, ?_, ?_, ?_⟩
  · intro n
    unfold bump
    split
    · exact hm (hl n)
    · exact le_rfl
  · intro n
    by_cases hmn : m < n
    · simp only [bump, hmn, Nat.lt_succ_of_lt hmn, ↓reduceIte]
      exact hm (hr n)
    unfold bump
    rw [ite_eq_right hmn]
    exact Fin.zero_le _
  · intro n hn
    rcases hn.eq_or_lt with rfl | hn
    · have hz : ¬∃ i, f i = 0 := by
        rintro ⟨i, hi⟩
        exact Nat.succ_ne_zero _ (congrArg Fin.val hi)
      simp [insertAt, bump, Function.extend_apply' _ _ _ hz]
    simp only [insertAt, hn.ne', ↓reduceIte, erase, show m + 1 ≤ n from hn, bump, hn,
      hi.eq_iff, hi.extend_apply, he n (hk.trans hn).le]

theorem continuous_word {X : Type*} [TopologicalSpace X] {f : X → Total G}
    (h : ∀ n g, IsOpen {z | (f z).val n = some g}) : Continuous f := by
  apply (continuous_generateFrom_iff (b := {U | ∃ n a, U = slice n a})).mpr
  rintro _ ⟨n, g, rfl⟩
  exact h n g

end TopologyByExample.RankLabels
