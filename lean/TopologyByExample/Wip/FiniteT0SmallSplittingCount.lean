/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplitting
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The extremal count for a splitting

Cianci and Ottina, *Poset splitting and minimality of finite models*
(arXiv:1512.06088, Lemma 5.4), count the pairs of extrema missed by each
middle point. For at most twelve points, a cover by these rectangles must
be an exact tiling by four rectangles of size two by two.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open Set

variable {X Y : Type} [Finite X] [Finite Y]

omit [Finite Y] in
private theorem cover_bound (S : Set X) (R : X → Set Y) (k : ℕ)
    (h : ∀ x ∈ S, (R x).ncard ≤ k) : (⋃ x ∈ S, R x).ncard ≤ S.ncard * k := by
  induction S, S.toFinite using Set.Finite.induction_on with
  | empty => simp
  | @insert x S hx _ ih =>
    rw [biUnion_insert, ncard_insert_of_notMem hx, add_mul, one_mul, add_comm]
    exact (ncard_union_le _ _).trans (Nat.add_le_add (h x (mem_insert _ _))
      (ih fun y hy ↦ h y (mem_insert_of_mem _ hy)))

private theorem tight_cover (S : Set X) (R : X → Set Y) (k : ℕ)
    (h : ∀ x ∈ S, (R x).ncard ≤ k) (tight : S.ncard * k ≤ (⋃ x ∈ S, R x).ncard)
    (x : X) (hx : x ∈ S) :
    (R x).ncard = k ∧ Disjoint (R x) (⋃ y ∈ S \ {x}, R y) := by
  let T := S \ {x}
  have ht : insert x T = S := insert_sdiff_self_of_mem hx
  have bound := cover_bound T R k (fun y hy ↦ h y hy.1)
  have ub := ncard_union_le (R x) (⋃ y ∈ T, R y)
  have small := h x hx
  rw [← ht, biUnion_insert, ncard_insert_of_notMem (by simp [T]), add_mul, one_mul] at tight
  refine ⟨by omega, ?_⟩
  change Disjoint (R x) (⋃ y ∈ T, R y)
  exact (ncard_union_eq_iff).mp (by omega)

private theorem arithmetic (m n l : ℕ) (hm : 2 ≤ m) (hn : 2 ≤ n) (h : m + n + l ≤ 12)
    (cov : m * n ≤ l * ((m - 2) * (n - 2))) : m = 4 ∧ n = 4 ∧ l = 4 := by
  have test : ∀ i j : Fin 13, 2 ≤ i.val → 2 ≤ j.val →
      i.val * j.val ≤ (12 - i.val - j.val) * ((i.val - 2) * (j.val - 2)) →
      i.val = 4 ∧ j.val = 4 := by decide +kernel
  obtain ⟨rfl, rfl⟩ := test ⟨m, by omega⟩ ⟨n, by omega⟩ hm hn
    (cov.trans (Nat.mul_le_mul_right _ (show l ≤ 12 - m - n by omega)))
  exact ⟨rfl, rfl, by omega⟩

/-- If the missed rectangles cover all pairs of extrema, all three ranks
have size four, every middle point has two extrema on each side, and each
pair is missed by exactly one middle point. -/
theorem tight_rectangles (A B C : Set X) (U D : X → Set X)
    (size : A.ncard + B.ncard + C.ncard ≤ 12) (mid : C.Nonempty)
    (hu : ∀ x ∈ C, U x ⊆ A ∧ 2 ≤ (U x).ncard)
    (hd : ∀ x ∈ C, D x ⊆ B ∧ 2 ≤ (D x).ncard)
    (cov : ∀ a ∈ A, ∀ b ∈ B, ∃ x ∈ C, a ∉ U x ∧ b ∉ D x) :
    A.ncard = 4 ∧ B.ncard = 4 ∧ C.ncard = 4 ∧
      (∀ x ∈ C, U x ⊆ A ∧ (U x).ncard = 2) ∧
      (∀ x ∈ C, D x ⊆ B ∧ (D x).ncard = 2) ∧
      ∀ a ∈ A, ∀ b ∈ B, ∃! x, x ∈ C ∧ a ∉ U x ∧ b ∉ D x := by
  let R (x : X) := (A \ U x) ×ˢ (B \ D x)
  let k := (A.ncard - 2) * (B.ncard - 2)
  have bound (x : X) (hx : x ∈ C) : (R x).ncard ≤ k := by
    rw [ncard_prod, ncard_sdiff (hu x hx).1, ncard_sdiff (hd x hx).1]
    exact Nat.mul_le_mul (Nat.sub_le_sub_left (hu x hx).2 _)
      (Nat.sub_le_sub_left (hd x hx).2 _)
  have le : A.ncard * B.ncard ≤ (⋃ x ∈ C, R x).ncard := by
    rw [← ncard_prod]
    refine ncard_le_ncard ?_
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain ⟨x, hx, ax, bx⟩ := cov a ha b hb
    exact mem_iUnion₂.mpr ⟨x, hx, ⟨ha, ax⟩, ⟨hb, bx⟩⟩
  obtain ⟨z, hz⟩ := mid
  obtain ⟨m, n, l⟩ := arithmetic _ _ _ ((hu z hz).2.trans (ncard_le_ncard (hu z hz).1))
    ((hd z hz).2.trans (ncard_le_ncard (hd z hz).1)) size (le.trans (cover_bound C R k bound))
  have eq : k = 4 := by unfold k; rw [m, n]
  have tight := tight_cover C R k bound (by rw [l, eq]; rw [m, n] at le; exact le)
  have both (x : X) (hx : x ∈ C) : (U x).ncard = 2 ∧ (D x).ncard = 2 := by
    have e := (tight x hx).1
    rw [ncard_prod, ncard_sdiff (hu x hx).1, ncard_sdiff (hd x hx).1, eq, m, n] at e
    have u := (hu x hx).2
    have d := (hd x hx).2
    have us := ncard_le_ncard (hu x hx).1
    have ds := ncard_le_ncard (hd x hx).1
    rw [m] at us
    rw [n] at ds
    interval_cases (U x).ncard <;> interval_cases (D x).ncard <;> norm_num at e
    trivial
  refine ⟨m, n, l, fun x hx ↦ ⟨(hu x hx).1, (both x hx).1⟩,
    fun x hx ↦ ⟨(hd x hx).1, (both x hx).2⟩, ?_⟩
  intro a ha b hb
  obtain ⟨x, hx, ax, bx⟩ := cov a ha b hb
  refine ⟨x, ⟨hx, ax, bx⟩, ?_⟩
  rintro y ⟨hy, ay, by'⟩
  by_contra ne
  exact disjoint_left.mp (tight x hx).2 (show (a, b) ∈ R x from ⟨⟨ha, ax⟩, ⟨hb, bx⟩⟩)
    (mem_iUnion₂.mpr ⟨y, ⟨hy, ne⟩, ⟨ha, ay⟩, ⟨hb, by'⟩⟩)

assert_standard_axioms tight_rectangles

end TopologyByExample.FinitePoset.SmallSplitting
