/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Antichain
public import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Tactic

/-!
# Dilworth's theorem for finite sets

A finite subset of a partial order in which every antichain has at most `n` elements is a union
of `n` chains (R. P. Dilworth, 1950). The proof is the short induction found by F. Galvin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.Dilworth

variable {α : Type*} [PartialOrder α]

/-- **Dilworth's theorem.** A finite set without antichains of more than `n` elements has a
colouring with `n` colours all of whose classes are chains. -/
public theorem exists_colouring (n : ℕ) : ∀ s : Finset α,
    (∀ t ⊆ s, IsAntichain (· ≤ ·) (t : Set α) → t.card ≤ n) →
    ∃ c : α → ℕ, (∀ x ∈ s, c x < n) ∧ ∀ x ∈ s, ∀ y ∈ s, c x = c y → x ≤ y ∨ y ≤ x := by
  classical
  induction n with
  | zero =>
    intro s hs
    have h : s = ∅ := by
      by_contra hne
      obtain ⟨x, hx⟩ := Finset.ne_empty_iff_nonempty.1 hne
      have := hs {x} (Finset.singleton_subset_iff.2 hx) (by simp)
      simp at this
    subst h
    exact ⟨fun _ ↦ 0, by simp, by simp⟩
  | succ n ihn =>
    -- a chain whose complement has no antichain of `n + 1` elements suffices
    have key (s k : Finset α) (hk : ∀ x ∈ k, ∀ y ∈ k, x ≤ y ∨ y ≤ x)
        (h : ∀ t ⊆ s \ k, IsAntichain (· ≤ ·) (t : Set α) → t.card ≤ n) :
        ∃ c : α → ℕ, (∀ x ∈ s, c x < n + 1) ∧
          ∀ x ∈ s, ∀ y ∈ s, c x = c y → x ≤ y ∨ y ≤ x := by
      obtain ⟨c, hc, hc'⟩ := ihn (s \ k) h
      refine ⟨fun x ↦ if x ∈ k then n else c x, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
      · by_cases hxk : x ∈ k
        · simp [hxk]
        · have := hc x (Finset.mem_sdiff.2 ⟨hx, hxk⟩)
          simp only [hxk, ite_false]; omega
      · by_cases hxk : x ∈ k <;> by_cases hyk : y ∈ k
        · exact hk x hxk y hyk
        · have := hc y (Finset.mem_sdiff.2 ⟨hy, hyk⟩)
          simp only [hxk, hyk, ite_true, ite_false] at hxy; omega
        · have := hc x (Finset.mem_sdiff.2 ⟨hx, hxk⟩)
          simp only [hxk, hyk, ite_true, ite_false] at hxy; omega
        · simp only [hxk, hyk, ite_false] at hxy
          exact hc' x (Finset.mem_sdiff.2 ⟨hx, hxk⟩) y (Finset.mem_sdiff.2 ⟨hy, hyk⟩) hxy
    intro s
    induction s using Finset.strongInduction with
    | H s ihs =>
    intro hs
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ 0, by simp, by simp⟩
    obtain ⟨a, ha⟩ := s.exists_maximal hne
    have hsub : s.erase a ⊂ s := Finset.erase_ssubset ha.1
    obtain ⟨c, hc, hc'⟩ := ihs _ hsub fun t ht ↦ hs t (ht.trans hsub.1)
    by_cases hbig : ∀ t ⊆ s.erase a, IsAntichain (· ≤ ·) (t : Set α) → t.card ≤ n
    · refine key s {a} (by simp) ?_
      rwa [Finset.sdiff_singleton_eq_erase]
    push Not at hbig
    obtain ⟨t₀, ht₀, hat₀, hct₀⟩ := hbig
    -- every antichain of `n + 1` elements meets every colour
    have hmeet (t : Finset α) (ht : t ⊆ s.erase a) (hat : IsAntichain (· ≤ ·) (t : Set α))
        (hct : n < t.card) (i : ℕ) (hi : i < n + 1) : ∃ x ∈ t, c x = i := by
      have hinj : Set.InjOn c t := fun x hx y hy hxy ↦ by
        rcases hc' x (ht hx) y (ht hy) hxy with h | h
        · exact hat.eq hx hy h
        · exact (hat.eq hy hx h).symm
      have himg : t.image c = Finset.range (n + 1) := by
        refine Finset.eq_of_subset_of_card_le (fun j hj ↦ ?_) ?_
        · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hj
          exact Finset.mem_range.2 (hc x (ht hx))
        · rw [Finset.card_image_of_injOn hinj, Finset.card_range]; omega
      have := himg ▸ Finset.mem_range.2 hi
      obtain ⟨x, hx, h⟩ := Finset.mem_image.1 (himg.symm ▸ Finset.mem_range.2 hi)
      exact ⟨x, hx, h⟩
    -- the greatest points of the colours that lie in large antichains
    let big (i : ℕ) : Finset α := (s.erase a).filter fun x ↦ c x = i ∧
      ∃ t ⊆ s.erase a, IsAntichain (· ≤ ·) (t : Set α) ∧ n < t.card ∧ x ∈ t
    have hbigne (i : ℕ) (hi : i < n + 1) : (big i).Nonempty := by
      obtain ⟨x, hx, h⟩ := hmeet t₀ ht₀ hat₀ hct₀ i hi
      exact ⟨x, Finset.mem_filter.2 ⟨ht₀ hx, h, t₀, ht₀, hat₀, hct₀, hx⟩⟩
    have hex (i : ℕ) : ∃ x, i < n + 1 → x ∈ big i ∧ ∀ y ∈ big i, y ≤ x := by
      by_cases hi : i < n + 1
      · obtain ⟨x, hx⟩ := (big i).exists_maximal (hbigne i hi)
        refine ⟨x, fun _ ↦ ⟨hx.1, fun y hy ↦ ?_⟩⟩
        have h1 := Finset.mem_filter.1 hx.1
        have h2 := Finset.mem_filter.1 hy
        rcases hc' y h2.1 x h1.1 (h2.2.1.trans h1.2.1.symm) with h | h
        · exact h
        · exact hx.2 hy h
      · exact ⟨a, fun h ↦ absurd h hi⟩
    choose x hx using hex
    have hanti (i j : ℕ) (hi : i < n + 1) (hj : j < n + 1) (hij : i ≠ j) : ¬ x j ≤ x i := by
      intro h
      obtain ⟨h1, h2, t, ht, hat, hct, hxt⟩ := Finset.mem_filter.1 (hx i hi).1
      obtain ⟨y, hy, hyj⟩ := hmeet t ht hat hct j hj
      have h3 := (hx j hj).2 y (Finset.mem_filter.2 ⟨ht hy, hyj, t, ht, hat, hct, hy⟩)
      have h4 := hat.eq hy hxt (h3.trans h)
      exact hij (by rw [← h2, ← h4, hyj])
    -- one of these points lies below the maximal point
    obtain ⟨i, hi, hia⟩ : ∃ i < n + 1, x i ≤ a := by
      by_contra hcon
      push Not at hcon
      have hxs (i : ℕ) (hi : i < n + 1) : x i ∈ s.erase a := (Finset.mem_filter.1 (hx i hi).1).1
      have hxa (i : ℕ) (hi : i < n + 1) : ¬ a ≤ x i := fun h ↦
        hcon i hi (ha.2 (Finset.mem_of_mem_erase (hxs i hi)) h)
      have hinj : Set.InjOn x (Finset.range (n + 1)) := fun i hi j hj hij ↦ by
        by_contra hne
        exact hanti i j (Finset.mem_range.1 hi) (Finset.mem_range.1 hj) hne hij.ge
      have hnot : a ∉ (Finset.range (n + 1)).image x := fun h ↦ by
        obtain ⟨i, hi, h⟩ := Finset.mem_image.1 h
        exact hcon i (Finset.mem_range.1 hi) h.le
      have h1 := hs (insert a ((Finset.range (n + 1)).image x)) (by
        intro y hy
        rcases Finset.mem_insert.1 hy with rfl | hy
        · exact ha.1
        · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hy
          exact Finset.mem_of_mem_erase (hxs i (Finset.mem_range.1 hi))) (by
        intro y hy z hz hyz hle
        rcases Finset.mem_insert.1 hy with rfl | hy' <;>
          rcases Finset.mem_insert.1 hz with rfl | hz'
        · exact hyz rfl
        · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hz'
          exact hxa i (Finset.mem_range.1 hi) hle
        · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hy'
          exact hcon i (Finset.mem_range.1 hi) hle
        · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hy'
          obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hz'
          exact hanti j i (Finset.mem_range.1 hj) (Finset.mem_range.1 hi)
            (fun h ↦ hyz (by rw [h])) hle)
      rw [Finset.card_insert_of_notMem hnot, Finset.card_image_of_injOn hinj,
        Finset.card_range] at h1
      omega
    have hxi := Finset.mem_filter.1 (hx i hi).1
    refine key s (insert a ((s.erase a).filter fun y ↦ c y = i ∧ y ≤ x i)) ?_ ?_
    · intro y hy z hz
      rcases Finset.mem_insert.1 hy with rfl | hy' <;> rcases Finset.mem_insert.1 hz with rfl | hz'
      · exact Or.inl le_rfl
      · exact Or.inr ((Finset.mem_filter.1 hz').2.2.trans hia)
      · exact Or.inl ((Finset.mem_filter.1 hy').2.2.trans hia)
      · obtain ⟨h1, h2, -⟩ := Finset.mem_filter.1 hy'
        obtain ⟨h3, h4, -⟩ := Finset.mem_filter.1 hz'
        exact hc' y h1 z h3 (h2.trans h4.symm)
    · intro t ht hat
      by_contra hct
      push Not at hct
      have ht' : t ⊆ s.erase a := fun y hy ↦ by
        have h1 := Finset.mem_sdiff.1 (ht hy)
        exact Finset.mem_erase.2 ⟨fun h ↦ h1.2 (h ▸ Finset.mem_insert_self _ _), h1.1⟩
      obtain ⟨y, hy, hyi⟩ := hmeet t ht' hat hct i hi
      refine (Finset.mem_sdiff.1 (ht hy)).2 (Finset.mem_insert_of_mem
        (Finset.mem_filter.2 ⟨ht' hy, hyi, ?_⟩))
      exact (hx i hi).2 y (Finset.mem_filter.2 ⟨ht' hy, hyi, t, ht', hat, hct, hy⟩)

end TopologyByExample.OpenProblems.Resolved.Dilworth
