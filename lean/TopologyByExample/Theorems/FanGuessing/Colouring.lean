/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Colourings which divide large finite sets, and slow functions

Let finitely many finite sets be given for each number `k`. If those for `k` are large in comparison
with the number of the sets given for the numbers up to `k`, then the points can be coloured with
two colours such that both colours occur often in each of the sets. The points are coloured in a
greedy way.

If each of countably many statements holds for all large numbers `k`, then there is a function `μ`
which tends to infinity, such that the first `μ k` of the statements hold for all large `k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Finset Filter

namespace TopologyByExample.Capturing

/-- Finitely many statements, whose number grows, may be required at once. -/
theorem exists_slow {P : ℕ → ℕ → Prop} (h : ∀ m, ∀ᶠ k in atTop, P m k) :
    ∃ μ : ℕ → ℕ, Monotone μ ∧ Tendsto μ atTop atTop ∧ ∀ᶠ k in atTop, P (μ k) k := by
  classical
  choose e he using fun m ↦ eventually_atTop.mp (h m)
  let f (m : ℕ) : ℕ := (∑ i ∈ range (m + 1), e i) + m
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun m ↦ by
    simp only [f, sum_range_succ _ (m + 1)]
    omega
  have hef (m : ℕ) : e m ≤ f m :=
    (single_le_sum (f := e) (fun _ _ ↦ Nat.zero_le _) (self_mem_range_succ m)).trans
      (Nat.le_add_right _ _)
  let μ (k : ℕ) : ℕ := Nat.findGreatest (fun m ↦ f m ≤ k) k
  have hμ {m k : ℕ} (hk : f m ≤ k) : m ≤ μ k :=
    Nat.le_findGreatest ((hf.id_le m).trans hk) hk
  refine ⟨μ, fun k k' hk ↦ ?_, tendsto_atTop.mpr fun m ↦ eventually_atTop.mpr ⟨f m, fun k ↦ hμ⟩,
    eventually_atTop.mpr ⟨f 0, fun k hk ↦ he _ k ((hef _).trans ?_)⟩⟩
  · rcases Nat.eq_zero_or_pos (μ k) with h | h
    · exact h ▸ Nat.zero_le _
    · exact hμ ((Nat.findGreatest_of_ne_zero rfl h.ne').trans hk)
  · exact Nat.findGreatest_spec (P := fun m ↦ f m ≤ k) (Nat.zero_le k) hk

variable {α : Type*} [DecidableEq α]

/-- The points of two disjoint sets get different colours, so that finitely many large sets have
many points of both colours. -/
private theorem exists_step (F : Finset (Finset α)) (u : ℕ) (P N : Finset α) (hd : Disjoint P N)
    (h : ∀ Q ∈ F, #P + #N + 2 * (#F * u) ≤ #Q) :
    ∃ P' N', P ⊆ P' ∧ N ⊆ N' ∧ Disjoint P' N' ∧ #P' + #N' ≤ #P + #N + 2 * (#F * u) ∧
      ∀ Q ∈ F, u ≤ #(Q ∩ P') ∧ u ≤ #(Q ∩ N') := by
  induction F using Finset.induction_on with
  | empty => exact ⟨P, N, subset_rfl, subset_rfl, hd, by simp, by simp⟩
  | @insert Q F hQ ih =>
    have hc : #(insert Q F) * u = #F * u + u := by rw [card_insert_of_notMem hQ]; ring
    rw [hc] at h ⊢
    obtain ⟨P', N', hP, hN, hd', hs, hF⟩ := ih fun Q' hQ' ↦ by
      have := h Q' (mem_insert_of_mem hQ')
      omega
    have h₁ : 2 * u ≤ #(Q \ (P' ∪ N')) := by
      have h₁ := h Q (mem_insert_self _ _)
      have h₂ := le_card_sdiff (P' ∪ N') Q
      have h₃ := card_union_le P' N'
      omega
    obtain ⟨A, hA, hAc⟩ := exists_subset_card_eq (show u ≤ #(Q \ (P' ∪ N')) by omega)
    obtain ⟨B, hB, hBc⟩ := exists_subset_card_eq (s := (Q \ (P' ∪ N')) \ A) (n := u) (by
      rw [card_sdiff_of_subset hA]; omega)
    have hA' {x : α} (hx : x ∈ A) : x ∈ Q ∧ x ∉ P' ∧ x ∉ N' := by
      simpa [not_or] using hA hx
    have hB' {x : α} (hx : x ∈ B) : (x ∈ Q ∧ x ∉ P' ∧ x ∉ N') ∧ x ∉ A := by
      simpa [not_or] using hB hx
    refine ⟨P' ∪ A, N' ∪ B, hP.trans subset_union_left, hN.trans subset_union_left, ?_, ?_, ?_⟩
    · refine disjoint_left.mpr fun x hx hx' ↦ ?_
      rcases mem_union.mp hx with hx | hx <;> rcases mem_union.mp hx' with hx' | hx'
      · exact disjoint_left.mp hd' hx hx'
      · exact (hB' hx').1.2.1 hx
      · exact (hA' hx).2.2 hx'
      · exact (hB' hx').2 hx
    · have h₂ := card_union_le P' A
      have h₃ := card_union_le N' B
      omega
    · intro Q' hQ'
      rcases mem_insert.mp hQ' with rfl | hQ'
      · exact ⟨hAc ▸ card_le_card fun x hx ↦ mem_inter.mpr ⟨(hA' hx).1, mem_union_right _ hx⟩,
          hBc ▸ card_le_card fun x hx ↦ mem_inter.mpr ⟨(hB' hx).1.1, mem_union_right _ hx⟩⟩
      · exact ⟨(hF Q' hQ').1.trans (card_le_card (inter_subset_inter_left subset_union_left)),
          (hF Q' hQ').2.trans (card_le_card (inter_subset_inter_left subset_union_left))⟩

omit [DecidableEq α] in
/-- **Colourings which divide large sets.** -/
theorem exists_colouring (F : ℕ → Finset (Finset α)) (u : ℕ → ℕ)
    (h : ∀ k, ∀ Q ∈ F k, 2 * ∑ j ∈ range (k + 1), #(F j) * u j ≤ #Q) :
    ∃ c : α → Bool, ∀ k, ∀ Q ∈ F k, ∀ i, u k ≤ #{x ∈ Q | c x = i} := by
  classical
  let Ok (k : ℕ) (s : Finset α × Finset α) : Prop :=
    Disjoint s.1 s.2 ∧ #s.1 + #s.2 ≤ 2 * ∑ j ∈ range k, #(F j) * u j
  have hstep (k : ℕ) (s : Finset α × Finset α) : ∃ s' : Finset α × Finset α, Ok k s →
      Ok (k + 1) s' ∧ s.1 ⊆ s'.1 ∧ s.2 ⊆ s'.2 ∧
        ∀ Q ∈ F k, u k ≤ #(Q ∩ s'.1) ∧ u k ≤ #(Q ∩ s'.2) := by
    by_cases hs : Ok k s
    · obtain ⟨P, N, hP, hN, hd, hc, hF⟩ := exists_step (F k) (u k) s.1 s.2 hs.1 fun Q hQ ↦ by
        have h₁ := h k Q hQ
        have h₂ := hs.2
        rw [sum_range_succ] at h₁
        omega
      refine ⟨(P, N), fun _ ↦ ⟨⟨hd, ?_⟩, hP, hN, hF⟩⟩
      have h₂ := hs.2
      rw [sum_range_succ]
      dsimp only
      omega
    · exact ⟨s, fun h ↦ (hs h).elim⟩
  choose f hf using hstep
  let s (k : ℕ) : Finset α × Finset α := Nat.rec (∅, ∅) f k
  have hs (k : ℕ) : Ok k (s k) := by
    induction k with
    | zero => exact ⟨disjoint_empty_left _, by simp [s]⟩
    | succ k ih => exact (hf k _ ih).1
  have hm₁ : Monotone fun k ↦ (s k).1 := monotone_nat_of_le_succ fun k ↦ (hf k _ (hs k)).2.1
  have hm₂ : Monotone fun k ↦ (s k).2 := monotone_nat_of_le_succ fun k ↦ (hf k _ (hs k)).2.2.1
  refine ⟨fun x ↦ decide (∃ k, x ∈ (s k).1), fun k Q hQ i ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := (hf k _ (hs k)).2.2.2 Q hQ
  cases i
  · refine h₂.trans (card_le_card fun x hx ↦ ?_)
    obtain ⟨hxQ, hx⟩ := mem_inter.mp hx
    refine mem_filter.mpr ⟨hxQ, decide_eq_false ?_⟩
    rintro ⟨j, hj⟩
    exact disjoint_left.mp (hs (max j (k + 1))).1 (hm₁ (le_max_left _ _) hj)
      (hm₂ (le_max_right _ _) hx)
  · refine h₁.trans (card_le_card fun x hx ↦ ?_)
    obtain ⟨hxQ, hx⟩ := mem_inter.mp hx
    exact mem_filter.mpr ⟨hxQ, decide_eq_true ⟨k + 1, hx⟩⟩

end TopologyByExample.Capturing
