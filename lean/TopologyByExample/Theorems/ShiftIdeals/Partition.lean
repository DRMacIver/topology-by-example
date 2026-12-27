/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Maximal

/-!
# Partition by maximal orbit closures

Two incomparable orbit closures can be separated by a clopen set.
The family of maximal orbit closures therefore partitions the whole
remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.ShiftIdeals

variable {G : Type*} [AddGroup G] [Countable G] {p q : Free G}

/-- Any two orbit closures meeting in the remainder are comparable. -/
theorem comparable (h : (orbit p ∩ orbit q).Nonempty) :
    orbit p ⊆ orbit q ∨ orbit q ⊆ orbit p := by
  obtain ⟨u, hp, hq⟩ := h
  by_contra! hn
  have h₁ : p ∉ orbit q := mt orbit_subset hn.1
  have h₂ : q ∉ orbit p := mt orbit_subset hn.2
  rw [mem_iff] at h₁ h₂
  push Not at h₁ h₂
  obtain ⟨A, ha, hA⟩ := h₁
  obtain ⟨B, hb, hB⟩ := h₂
  obtain ⟨e, he⟩ := exists_surjective_nat G
  let C (t : G) := ∃ i, t - e i ∈ A ∧ ∀ j ∈ Finset.range i, t - e j ∉ B
  have hC : ∀ᶠ t in u.val, C t := by
    apply transfer hp
    intro z
    obtain ⟨i, rfl⟩ := he z
    have hf : ∀ᶠ t in p.val, ∀ j ∈ Finset.range i, t + e i - e j ∉ B := by
      apply (eventually_all_finset _).mpr
      intro j _
      simpa only [add_sub_assoc] using
        (show ∀ᶠ t in p.val, t + (e i - e j) ∉ B from
          Ultrafilter.eventually_not.mpr (hB _))
    filter_upwards [ha, hf] with t ht hs
    exact ⟨i, by simpa using ht, hs⟩
  refine Ultrafilter.eventually_not.mp (transfer hq (P := fun t ↦ ¬C t) ?_) hC
  intro z
  obtain ⟨j, rfl⟩ := he z
  have hf : ∀ᶠ t in q.val, ∀ i ∈ Finset.range (j + 1), t + e j - e i ∉ A := by
    apply (eventually_all_finset _).mpr
    intro i _
    simpa only [add_sub_assoc] using
      (show ∀ᶠ t in q.val, t + (e j - e i) ∉ A from Ultrafilter.eventually_not.mpr (hA _))
  filter_upwards [hb, hf] with t ht hs
  rintro ⟨i, hi, hh⟩
  rcases lt_or_ge j i with hji | hji
  · exact hh j (Finset.mem_range.mpr hji) (by simpa using ht)
  exact hs i (Finset.mem_range.mpr (Nat.lt_succ_of_le hji)) hi

/-- Every point belongs to a unique maximal orbit closure. Only the
closed set is unique, since the generator need not be. -/
theorem unique_maximal (p : Free G) :
    ∃! C : Set (Free G), p ∈ C ∧ (∃ q, C = orbit q) ∧ ∀ r, ¬C ⊂ orbit r := by
  obtain ⟨q, hq, hm⟩ := exists_maximal p
  refine ⟨orbit q, ⟨hq, ⟨q, rfl⟩, hm⟩, ?_⟩
  rintro _ ⟨hr, ⟨r, rfl⟩, hn⟩
  rcases comparable (p := r) (q := q) ⟨p, hr, hq⟩ with he | he
  · exact he.antisymm (of_not_not fun h ↦ hn q ⟨he, h⟩)
  exact (he.antisymm (of_not_not fun h ↦ hm r ⟨he, h⟩)).symm

end TopologyByExample.ShiftIdeals
