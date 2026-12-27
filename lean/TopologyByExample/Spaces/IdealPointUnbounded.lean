/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHeights

/-!
# A common branch through an unbounded family of descents

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

namespace Stage

variable (S : Stage) (c : OmegaOne → ℕ)

/-- We may also prescribe one integer from an independent coding. -/
theorem color : ∃ j, ∀ b, ∃ a ∈ S.indices, c a = j ∧ b < S.h a := by
  by_contra! h
  choose u hu using h
  obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
  obtain ⟨a, ha, hl⟩ := S.high r
  exact hl.not_ge ((hu (c a) a ha rfl).trans (hr (mem_range_self _)))

/-- Restrict to one color without bounding the heights. -/
def thin : Stage where
  indices := {a ∈ S.indices | c a = (S.color c).choose}
  h := S.h
  bound := S.bound
  high b := by
    obtain ⟨a, ha, h, hu⟩ := (S.color c).choose_spec b
    exact ⟨a, ⟨ha, h⟩, hu⟩

end Stage

/-- One branch has arbitrarily long initial segments realised above any
prescribed countable bound, even after prescribing a limiting Baire index. -/
theorem branch {Y : Set OmegaOne} (hy : ¬Y.Countable) (c : OmegaOne → ℕ → ℕ) :
    ∃ g t : ℕ → ℕ, ∀ k (u : OmegaOne), ∃ a ∈ Y, u < a ∧ Desc a g k ∧
      ∀ i < k, c a i = t i := by
  have hu (b : OmegaOne) : ∃ a ∈ Y, b < succ a := by
    obtain ⟨a, ha, hn⟩ := not_subset.mp (fun h ↦ hy ((OmegaOne.countable_Iic b).mono h))
    exact ⟨a, ha, (lt_of_not_ge hn).trans (lt_succ _)⟩
  let S : ℕ → Stage := Nat.rec ⟨Y, succ, fun _ ↦ le_rfl, hu⟩
    (fun i s ↦ s.next.thin fun a ↦ c a i)
  let g (i : ℕ) := (S i).digit
  let t (i : ℕ) := ((S i).next.color fun a ↦ c a i).choose
  have hh (k a) : (S k).h a = height a g k := by cases k <;> rfl
  have h (k : ℕ) (a : OmegaOne) (ha : a ∈ (S k).indices) :
      a ∈ Y ∧ Desc a g k ∧ ∀ i < k, c a i = t i := by
    induction k with
    | zero => exact ⟨ha, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim,
        fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    | succ k ih =>
      have hm : (a ∈ (S k).indices ∧ (S (k + 1)).h a < (S k).h a) ∧ c a k = t k := ha
      obtain ⟨hay, hd, ht⟩ := ih hm.1.1
      refine ⟨hay, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
        · exact hd i hlt
        rw [← hh, ← hh]
        exact hm.1.2
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact ht i hlt
      exact hm.2
  refine ⟨g, t, fun k u ↦ ?_⟩
  obtain ⟨a, ha, hl⟩ := (S k).high (succ u)
  have hx : succ u ≤ a := lt_succ_iff.mp (hl.trans_le ((S k).bound a))
  exact ⟨a, (h k a ha).1, (lt_succ u).trans_le hx, (h k a ha).2⟩

/-- Choose distinct witnesses to the longer and longer initial segments. -/
theorem branch_injective {Y : Set OmegaOne} (hy : ¬Y.Countable) (c : OmegaOne → ℕ → ℕ) :
    ∃ (g t : ℕ → ℕ) (a : ℕ → OmegaOne), Injective a ∧
      ∀ k, a k ∈ Y ∧ Desc (a k) g k ∧ ∀ i < k, c (a k) i = t i := by
  obtain ⟨g, t, hg⟩ := branch hy c
  choose w hw hl hd he using hg
  let a : ℕ → OmegaOne := Nat.rec (w 0 ⊥) (fun k u ↦ w (k + 1) u)
  have hi : StrictMono a := strictMono_nat_of_lt_succ fun k ↦ hl _ (a k)
  refine ⟨g, t, a, hi.injective, fun k ↦ ?_⟩
  cases k with
  | zero => exact ⟨hw 0 ⊥, hd 0 ⊥, he 0 ⊥⟩
  | succ k => exact ⟨hw _ (a k), hd _ (a k), he _ (a k)⟩

end Ranked.Tree

end TopologyByExample.IdealPoint
