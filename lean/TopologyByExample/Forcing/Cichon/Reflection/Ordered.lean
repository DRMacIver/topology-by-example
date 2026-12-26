/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Cutoff
public import TopologyByExample.Forcing.Cichon.Maximum.Exact
import Mathlib.Tactic.FinCases

/-!
# The effect of truncating the ordered diagram

When every entry is replaced by its minimum with κ, a strict gap
survives exactly when its left endpoint was below κ. Equalities persist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet Cichon Thinning

variable {M : Set ZFSet.{u}} [TransitiveModel M] {v : Fin 10 → ZFSet.{u}} {e : Pattern 4}
variable {κ K : ZFSet.{u}}

theorem successor_subset (hm : K ∈ M) (hk : IsCardinalIn M κ) (hl : K ∈ κ) :
    cardSuccIn M K ⊆ κ := by
  rcases (isOrdinal_cardSuccIn hm).mem_trichotomous hk.1 with h | he | h
  · exact hk.1.isTransitive _ h
  · exact he.symm ▸ fun _ hx => hx
  · exact (hk.2 _ hl (hasInjectionIn_of_mem_cardSuccIn hm h)).elim

theorem cutoff_of_subset (hk : κ.IsOrdinal) (ho : K.IsOrdinal) (hs : K ⊆ κ) :
    cutoff κ K = K :=
  ZFSet.ext fun _ => (mem_cutoff hk ho).trans ⟨And.right, fun h => ⟨hs h, h⟩⟩

theorem entry_cardinal (h : ExactIn M v) (i : Fin 10) :
    v i ∈ M ∧ IsCardinalIn M (v i) := by
  fin_cases i
  · change v 0 ∈ M ∧ IsCardinalIn M (v 0)
    rw [h.one]
    exact ⟨aleph1In_mem, isCardinalIn_aleph1In⟩
  · exact ⟨h.addNull.1, h.addNull.2.1⟩
  · exact ⟨h.covNull.1, h.covNull.2.1⟩
  · exact ⟨h.bounding.1, h.bounding.2.1⟩
  · exact ⟨h.nonMeagre.1, h.nonMeagre.2.1⟩
  · exact ⟨h.covMeagre.1, h.covMeagre.2.1⟩
  · exact ⟨h.dominating.1, h.dominating.2.1⟩
  · exact ⟨h.nonNull.1, h.nonNull.2.1⟩
  · exact ⟨h.cofNull.1, h.cofNull.2.1⟩
  · exact ⟨h.continuum.1, h.continuum.2.1⟩

theorem entry_mono (h : ExactIn M v) (hg : Gaps v e) {i j : Fin 10} (hle : i ≤ j) :
    v i ⊆ v j := by
  induction j using Fin.induction with
  | zero =>
    have hi : i = 0 := by omega
    rw [hi]
  | succ j ih =>
    rcases hle.eq_or_lt with he | hl
    · rw [he]
    have hs := ih (show i.val ≤ j.val from Nat.le_of_lt_succ hl)
    have ht := hg j
    split at ht
    · exact fun _ hx => (entry_cardinal h _).2.1.isTransitive.mem_trans (hs hx) ht
    · exact ht ▸ hs

theorem entry_uncountable (h : ExactIn M v) (hg : Gaps v e) (i : Fin 10) : omega ∈ v i :=
  entry_mono h hg (Fin.zero_le i) (h.one.symm ▸ omega_mem_aleph1In)

/-- Keep a strict comparison precisely when its left endpoint is below κ. -/
def surviving (κ : ZFSet.{u}) (v : Fin 10 → ZFSet.{u}) (e : Pattern 4) : Pattern 4 := by
  classical
  exact fun i => if v i.castSucc ∈ κ then e i else false

theorem cutoff_gaps (h : ExactIn M v) (hg : Gaps v e) (hk : κ.IsOrdinal) :
    Gaps (cutoff κ ∘ v) (surviving κ v e) := by
  intro i
  specialize hg i
  simp only [Function.comp_apply, surviving]
  split
  · rename_i hl
    split at hg
    · rename_i he
      rw [ite_eq_left he, cutoff_of_mem hl]
      exact (mem_cutoff hk (entry_cardinal h _).2.1).mpr ⟨hl, hg⟩
    · rename_i he
      rw [ite_eq_right he, hg]
  · rename_i hl
    have hr : v i.succ ∉ κ := by
      intro hr
      split at hg
      · exact hl (hk.isTransitive.mem_trans hg hr)
      · exact hl (hg.symm ▸ hr)
    rw [ite_eq_right (by decide), cutoff_of_notMem hl, cutoff_of_notMem hr]

end TopologyByExample.Forcing.Reflection
