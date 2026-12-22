/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankLabels
import Mathlib.Data.Nat.Find

/-!
# Valid words during a sweep of a finite chart

The target repeats each prescribed value up to the next test. Before
installing a new label, blank out the entry if it differs from the target.
At the transition the earlier prescribed rank and the original upper rank
can coincide only if the labels already agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RankLabels

variable {G : Type}

/-- At any cut, take the prefix from the target and the suffix from the original
word. The position at the cut may be blanked out whenever the two values differ. -/
private theorem cut {m : ℕ} (x b : Word G) (c : Fin (m + 1) → G)
    (l h r : ℕ → Fin (m + 1))
    (hx : ∀ i < m, x i = none) (hb : ∀ i < m, b i = none)
    (hl : ∀ i, l i ≤ h i) (hh : ∀ i, h i ≤ l (i + 1))
    (he : ∀ i ≥ m, x i = if l i = h i then some (c (l i)) else none)
    (hr : Monotone r) (hle : ∀ i, r i ≤ l i)
    (ht : ∀ i ≥ m, b i = some (c (r i)))
    (k : ℕ) (p : Prop) [Decidable p] (hp : p → x k ≠ b k) :
    Valid (fun i ↦ if i < k then b i else if i = k ∧ p then none else x i) m := by
  let u (i : ℕ) := if i < k then r i else if i = k ∧ p then r i else l i
  let v (i : ℕ) := if i < k then r i else h i
  have hu (i : ℕ) : r i ≤ u i := by
    unfold u
    split_ifs <;> first | exact le_rfl | exact hle i
  refine ⟨fun i hi ↦ by simp [hx i hi, hb i hi], c, u, v, ?_, ?_, ?_⟩
  · intro i
    unfold u v
    split_ifs <;> first | exact le_rfl | exact hl i | exact (hle i).trans (hl i)
  · intro i
    by_cases hi : i < k
    · rw [show v i = r i from ite_eq_left hi]
      exact (hr (Nat.le_succ i)).trans (hu _)
    · simp only [v, u, ite_eq_right hi, ite_eq_right (show ¬ i + 1 < k by omega),
        ite_eq_right (show ¬ (i + 1 = k ∧ p) by omega)]
      exact hh i
  intro i hi
  unfold u v
  by_cases hik : i < k
  · simp [hik, ht i hi]
  simp only [ite_eq_right hik]
  by_cases hip : i = k ∧ p
  · obtain ⟨rfl, hp'⟩ := hip
    have hne : r i ≠ h i := by
      intro hri
      have hli := le_antisymm (hl i) (hri ▸ hle i : h i ≤ l i)
      apply hp hp'
      rw [he i hi, ht i hi, ite_eq_left hli, hri, hli]
    simp [hp', hne]
  · rw [ite_eq_right hip, ite_eq_right hip]
    exact he i hi

open Classical in
/-- The level of a chart's least test contains a common target. Replacing each
successive prefix by the target and retaining only matching entries at the cut
keeps every word of this level in the same level. -/
theorem step (T : Finset ℕ) (a : ℕ → G) (m : ℕ) (hm : m ∈ T)
    (hmin : ∀ i ∈ T, m ≤ i) :
    ∃ b : Word G, (∀ i ∈ T, b i = some (a i)) ∧
      ∀ x : Total G, x ∈ chart T a → Valid x.val m → Valid b m ∧
        ∀ k : ℕ, Valid (fun i ↦ if i < k then b i else x.val i) m ∧
          Valid (fun i ↦ if i < k then b i else if i = k then
            (if x.val i = b i then b i else none) else x.val i) m := by
  let j := Nat.findGreatest (· ∈ T)
  let b : Word G := fun i ↦ if m ≤ i then some (a (j i)) else none
  refine ⟨b, fun i hi ↦ ?_, ?_⟩
  · simp only [b, j, ite_eq_left (hmin i hi), Nat.findGreatest_eq (P := (· ∈ T)) hi]
  rintro x hc ⟨hx, c, l, h, hl, hh, he⟩
  let r := l ∘ j
  have hmono : Monotone l := monotone_nat_of_le_succ fun i ↦ (hl i).trans (hh i)
  have hr : Monotone r := hmono.comp (fun _ _ hik ↦ Nat.findGreatest_mono_right _ hik)
  have hle (i : ℕ) : r i ≤ l i := hmono (Nat.findGreatest_le i)
  have hb (i : ℕ) (hi : i < m) : b i = none := ite_eq_right (not_le.mpr hi)
  have ht (i : ℕ) (hi : m ≤ i) : b i = some (c (r i)) := by
    have hj : j i ∈ T := Nat.findGreatest_spec (P := (· ∈ T)) hi hm
    have e := hc (j i) hj
    rw [he (j i) (hmin _ hj)] at e
    split at e
    · exact (ite_eq_left hi).trans e.symm
    contradiction
  refine ⟨⟨hb, c, r, r, fun _ ↦ le_rfl, fun i ↦ hr (Nat.le_succ i),
    fun i hi ↦ by simpa using ht i hi⟩, fun k ↦ ?_⟩
  have hcut := cut x.val b c l h r hx hb hl hh he hr hle ht k
  constructor
  · simpa using hcut False False.elim
  · convert hcut (x.val k ≠ b k) id using 1
    funext i
    by_cases hik : i = k
    · subst i
      by_cases heq : x.val k = b k <;> simp [heq]
    · simp [hik]

end TopologyByExample.RankLabels
