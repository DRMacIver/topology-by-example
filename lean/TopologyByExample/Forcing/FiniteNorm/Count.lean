/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Norm
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Counting the values at the nodes of a window

In a step of a fusion, finitely many old nodes `t` get new nodes `t ∪ y t z`, for the members `z` of
a finite family with a base `b`. Suppose that each node decides finitely many numbers, and
that the number of possible values at a place is an iterated exponential of the
number of points at this place. If the family has a large norm, then it can be shrunk, keeping a
large norm, so that few values occur at each place. At the places before `b` the values at a new
node may be assumed to depend only on the old node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet

private theorem card_image_pi_le' {ι : Type*} [Fintype ι] [DecidableEq (ι → ℕ)]
    (N : Finset (Finset ℕ)) {X : ℕ} (g : Finset ℕ → ι → ℕ) (hg : ∀ z i, g z i < X) :
    (N.image g).card ≤ X ^ Fintype.card ι := by
  classical
  have hsub : N.image g ⊆ Fintype.piFinset fun _ : ι ↦ Finset.range X := by
    intro x hx
    obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp hx
    exact Fintype.mem_piFinset.mpr fun i ↦ Finset.mem_range.mpr (hg z i)
  exact (Finset.card_le_card hsub).trans_eq (by simp [Fintype.card_piFinset])

private theorem pow_le_tower {X Y e : ℕ} (hX : X ≤ Y) (he : e ≤ Y * Y * Y) :
    X ^ e ≤ tower 3 Y :=
  (Nat.pow_le_pow_left (hX.trans (Nat.le_succ Y)) e).trans (pow_le_tower_three he)

private theorem mul_le_of_eq {j e n k : ℕ} (h : k = 2 ^ 2 ^ n) (h1 : 4 * j + 4 ≤ n)
    (he : e ≤ j) : 2 * (j + 1) * e ≤ k := by
  have h2 : n < 2 ^ n := Nat.lt_two_pow_self
  have h3 : n * n ≤ 2 ^ n * 2 ^ n := Nat.mul_le_mul h2.le h2.le
  have h4 : 2 ^ n * 2 ^ n = 2 ^ (n + n) := (pow_add 2 n n).symm
  have h5 : n + n ≤ 2 ^ n := by
    obtain ⟨l, rfl⟩ : ∃ l, n = l + 1 := ⟨n - 1, by omega⟩
    have : l < 2 ^ l := Nat.lt_two_pow_self
    rw [pow_succ]
    omega
  have h6 : 2 ^ (n + n) ≤ 2 ^ 2 ^ n := Nat.pow_le_pow_right two_pos h5
  have h7 : 2 * (j + 1) * e ≤ n * n := Nat.mul_le_mul (by omega) (by omega)
  rw [h]
  omega

/-- The logarithm of the number of points exceeds small polynomials of the place. -/
private theorem mul_le_k {j e : ℕ} (he : e ≤ j) : 2 * (j + 1) * e ≤ Num.k j :=
  mul_le_of_eq (Num.k_eq j) (by
    have := Num.add_two_le_C j
    change 4 * j + 4 ≤ 8 * (Num.C j + Num.m j) + 16
    omega) he

/-- **Few values.** If the family `N` has a large norm at the base `b ≥ w`, then it has a subfamily
with a prescribed norm for which the numbers of values at all places from `w` on are small. -/
theorem Nor.few_values {m a e w b w' : ℕ} {N T : Finset (Finset ℕ)}
    (h : Nor (max m (a + 2 * e + 4) + 1) b N) (hw : e ≤ w) (hwb : w ≤ b) (hT : T.card ≤ 2 ^ w)
    (y : Finset ℕ → Finset ℕ → Finset ℕ) (g : Finset ℕ → ℕ → ℕ)
    (hg : ∀ u j, w ≤ j → j < w' → g u j < tower a (Num.k j)) :
    ∃ N' ⊆ N, Nor m b N' ∧ ∀ j, w ≤ j → j < w' →
      ((T.image fun t ↦ g t j) ∪ (T ×ˢ N').image fun x ↦ g (x.1 ∪ y x.1 x.2) j).card ^ e ≤
        Num.P j := by
  classical
  obtain ⟨n, hn⟩ : ∃ n, n = max m (a + 2 * e + 4) := ⟨_, rfl⟩
  rw [← hn] at h
  have hP (j : ℕ) : 0 < Num.P j := Nat.two_pow_pos _
  -- all values, extended by zero
  let v (u : Finset ℕ) (j : ℕ) : ℕ := if w ≤ j ∧ j < w' then g u j else 0
  have hv (u j) : v u j < tower a (Num.k j) := by
    dsimp only [v]
    split_ifs with hj
    exacts [hg u j hj.1 hj.2, (Num.k_pos j).trans_le (le_tower a _)]
  let φ (z : Finset ℕ) : ↥(T ×ˢ Finset.range b) → ℕ := fun i ↦ v (i.val.1 ∪ y i.val.1 z) i.val.2
  let F (j : ℕ) (z : Finset ℕ) : ↥T → ℕ := fun t ↦ v (t.val ∪ y t.val z) j
  have hbase : 2 ^ b ≤ base (a + 1) b := by
    refine Nat.pow_le_pow_right two_pos ?_
    exact (Nat.le_add_left b _).trans ((Nat.le_succ _).trans (le_tower a _))
  have hTb : T.card ≤ 2 ^ b := hT.trans (Nat.pow_le_pow_right two_pos hwb)
  obtain ⟨N', hN', hnor, -, hφ, hF⟩ := h.test (fun _ ↦ 0) φ F
    (fun _ ↦ (Nat.zero_le b).trans_lt (lt_base n b)) (by
      refine (card_image_pi_le' (X := base a b) N φ fun z i ↦ ?_).trans
        ((pow_le_tower (base_mono_left (Nat.le_succ a) b) ?_).trans ?_)
      · have hi := Finset.mem_range.mp (Finset.mem_product.mp i.property).2
        refine (hv _ _).trans_le (tower_mono_right a ?_)
        have := k_le_prev hi
        omega
      · rw [Fintype.card_coe, Finset.card_product, Finset.card_range]
        have h1 : 1 ≤ base (a + 1) b := (Nat.one_le_two_pow).trans hbase
        exact (Nat.mul_le_mul (hTb.trans hbase) (Nat.lt_two_pow_self.le.trans hbase)).trans
          (Nat.le_mul_of_pos_right _ h1)
      · rw [base, tower_tower]
        exact base_mono_left (by omega) b) (fun j hj ↦ by
      have hY : 2 ^ b ≤ tower (a + 1) (Num.k j) :=
        Nat.pow_le_pow_right two_pos (hj.trans ((lt_k j).le.trans (le_tower a _)))
      refine (card_image_pi_le' N (F j) fun z t ↦ hv _ j).trans
        ((pow_le_tower (tower_mono_left (Nat.le_succ a) _) ?_).trans ?_)
      · rw [Fintype.card_coe]
        have h1 := (Nat.one_le_two_pow (n := b)).trans hY
        exact (hTb.trans hY).trans ((Nat.le_mul_of_pos_right _ h1).trans
          (Nat.le_mul_of_pos_right _ h1))
      · rw [tower_tower]
        exact tower_mono_left (by omega) _)
  refine ⟨N', hN', hnor.anti (by omega), fun j hwj hjw ↦ ?_⟩
  have hvg (u) : v u j = g u j := ite_eq_left ⟨hwj, hjw⟩
  have hk := mul_le_k (hw.trans hwj)
  rcases Nat.eq_zero_or_pos e with rfl | he
  · simpa using Nat.succ_le_of_lt (hP j)
  -- it is enough to bound the number of values by `2 ^ (w + 1) * r`
  suffices hr : ∃ r, r ^ (2 * e) ≤ Num.P j ∧ ((T.image fun t ↦ g t j) ∪
      (T ×ˢ N').image fun x ↦ g (x.1 ∪ y x.1 x.2) j).card ≤ 2 ^ (w + 1) * r by
    obtain ⟨r, hr, hc⟩ := hr
    refine (Nat.pow_le_pow_left hc e).trans ((Nat.pow_le_pow_iff_left two_ne_zero).mp ?_)
    calc ((2 ^ (w + 1) * r) ^ e) ^ 2 = 2 ^ (2 * (w + 1) * e) * r ^ (2 * e) := by
          rw [mul_pow, mul_pow]
          congr 1 <;> simp only [← pow_mul] <;> congr 1 <;> ring
      _ ≤ Num.P j * Num.P j := Nat.mul_le_mul (Nat.pow_le_pow_right two_pos
          ((Nat.mul_le_mul_right e (by omega)).trans hk)) hr
      _ = _ := (sq _).symm
  have hold : (T.image fun t ↦ g t j).card ≤ 2 ^ w := Finset.card_image_le.trans hT
  obtain ⟨z₀, hz₀⟩ := hnor.nonempty
  rcases Nat.lt_or_ge j b with hjb | hbj
  · refine ⟨1, by simpa using Nat.succ_le_of_lt (hP j), (Finset.card_union_le _ _).trans ?_⟩
    have hsub : ((T ×ˢ N').image fun x ↦ g (x.1 ∪ y x.1 x.2) j) ⊆
        T.image fun t ↦ g (t ∪ y t z₀) j := by
      intro x hx
      obtain ⟨⟨t, z⟩, htz, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨ht, hz⟩ := Finset.mem_product.mp htz
      refine Finset.mem_image.mpr ⟨t, ht, ?_⟩
      have := congrFun (hφ z hz z₀ hz₀) ⟨(t, j), Finset.mem_product.mpr ⟨ht,
        Finset.mem_range.mpr hjb⟩⟩
      simpa only [φ, hvg] using this.symm
    have := (Finset.card_le_card hsub).trans (Finset.card_image_le.trans hT)
    rw [pow_succ]
    omega
  · let r := (N'.image (F j)).card
    have hr1 : 1 ≤ r := Finset.card_pos.mpr ⟨_, Finset.mem_image_of_mem _ hz₀⟩
    refine ⟨r, (Nat.pow_le_pow_right hr1 (by omega)).trans (hF j hbj),
      (Finset.card_union_le _ _).trans ?_⟩
    have hsub : ((T ×ˢ N').image fun x ↦ g (x.1 ∪ y x.1 x.2) j) ⊆
        (T.attach ×ˢ N'.image (F j)).image fun x ↦ x.2 x.1 := by
      intro x hx
      obtain ⟨⟨t, z⟩, htz, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨ht, hz⟩ := Finset.mem_product.mp htz
      exact Finset.mem_image.mpr ⟨(⟨t, ht⟩, F j z), Finset.mem_product.mpr
        ⟨Finset.mem_attach _ _, Finset.mem_image_of_mem _ hz⟩, hvg _⟩
    have h1 := (Finset.card_le_card hsub).trans Finset.card_image_le
    rw [Finset.card_product, Finset.card_attach] at h1
    have h2 : T.card * r ≤ 2 ^ w * r := Nat.mul_le_mul_right r hT
    have h3 : 2 ^ w ≤ 2 ^ w * r := Nat.le_mul_of_pos_right _ hr1
    rw [pow_succ, mul_assoc, mul_comm 2 r, ← mul_assoc, mul_two]
    exact Nat.add_le_add (hold.trans h3) (h1.trans h2)

end TopologyByExample.Forcing.FiniteNorm
