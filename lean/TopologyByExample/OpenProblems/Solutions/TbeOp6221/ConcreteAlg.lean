/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Concrete
public import Mathlib.Order.Interval.Set.Infinite

/-!
# TBE-OP-6221: coordinate maps commuting with the shift and the swap are the identity

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set

namespace ConcreteAlg

/-- `Sh` in coordinates. -/
theorem Sh_apply (p : LA) (m : ℤ) : Sh p m = p (m - 1) := by
  simp [Sh, Finsupp.domCongr_apply, Finsupp.equivMapDomain_apply]
  rfl

/-- `Sw` in coordinates. -/
theorem Sw_apply (p : LA) (m : ℤ) : Sw p m = p (Equiv.swap (0 : ℤ) 1 m) := by
  simp [Sw, Finsupp.domCongr_apply, Finsupp.equivMapDomain_apply]

/-- `Sh` on monomials. -/
theorem Sh_single (n : ℤ) : Sh (Finsupp.single n 1) = Finsupp.single (n + 1) 1 := by
  simp [Sh, Finsupp.domCongr_apply, Finsupp.equivMapDomain_single]

/-- `Sw` on `x⁰`. -/
theorem Sw_single0 : Sw (Finsupp.single 0 1) = Finsupp.single 1 1 := by
  simp [Sw, Finsupp.domCongr_apply, Finsupp.equivMapDomain_single]

/-- A nonzero `p` with `Sw p = Sh p` is `x⁰`. -/
theorem eq_single_of_Sw_eq_Sh (p : LA) (hp : p ≠ 0) (h : Sw p = Sh p) :
    p = Finsupp.single 0 1 := by
  have hm : ∀ m, p (Equiv.swap (0 : ℤ) 1 m) = p (m - 1) := fun m => by
    rw [← Sw_apply, ← Sh_apply, h]
  have up : ∀ m : ℤ, 1 ≤ m → p m = p 1 := by
    intro m hm1
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = 1 + k := ⟨(m - 1).toNat, by omega⟩
    induction k with
    | zero => simp
    | succ n ih =>
      have := hm (1 + (n + 1 : ℕ))
      rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)] at this
      rw [this, ← ih (by omega)]
      congr 1
      push_cast
      ring
  have h1 : p 1 = 0 := by
    by_contra hne
    apply Set.Ici_infinite (1 : ℤ)
    refine p.support.finite_toSet.subset fun m (hm1 : 1 ≤ m) => ?_
    rw [Finset.mem_coe, Finsupp.mem_support_iff, up m hm1]
    exact hne
  have hm1 : p (-1) = 0 := by
    have := hm 0
    rw [Equiv.swap_apply_left, zero_sub] at this
    rw [← this, h1]
  have down : ∀ m : ℤ, m ≤ -1 → p m = 0 := by
    intro m hm'
    obtain ⟨k, rfl⟩ : ∃ k : ℕ, m = -1 - k := ⟨(-1 - m).toNat, by omega⟩
    induction k with
    | zero => simpa using hm1
    | succ n ih =>
      have := hm (-1 - n)
      rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)] at this
      have e : (-1 - ((n + 1 : ℕ) : ℤ)) = -1 - n - 1 := by push_cast; ring
      rw [e, ← this, ih (by omega)]
  have hz : ∀ m : ℤ, m ≠ 0 → p m = 0 := by
    intro m hm0
    rcases lt_or_gt_of_ne hm0 with h' | h'
    · exact down m (by omega)
    · rw [up m (by omega), h1]
  have h0 : p 0 = 1 := by
    have : p 0 ≠ 0 := by
      intro h0'
      apply hp
      ext m
      by_cases hm0 : m = 0
      · subst hm0; simpa using h0'
      · simpa using hz m hm0
    generalize p 0 = c at this
    fin_cases c
    · exact absurd rfl this
    · rfl
  ext m
  by_cases hm0 : m = 0
  · subst hm0; simp [h0]
  · simp [hz m hm0, Ne.symm hm0]

/-- A single additive bijection commuting with `Sh` and `Sw` is the identity. -/
theorem eq_id_of_comm (f : LA → LA) (hinj : Function.Injective f)
    (h0 : f 0 = 0) (hadd : ∀ a b, f (a + b) = f a + f b)
    (hSh : ∀ x, Sh (f x) = f (Sh x)) (hSw : ∀ x, Sw (f x) = f (Sw x)) :
    ∀ a, f a = a := by
  have hp : f (Finsupp.single 0 1) = Finsupp.single 0 1 := by
    apply eq_single_of_Sw_eq_Sh
    · intro h
      have := hinj (h.trans h0.symm)
      exact (by decide : (1 : ZMod 2) ≠ 0) (Finsupp.single_eq_zero.mp this)
    · rw [hSw, Sw_single0, hSh, Sh_single, zero_add]
  have hs : ∀ n : ℤ, f (Finsupp.single n 1) = Finsupp.single n 1 := by
    intro n
    induction n using Int.induction_on with
    | zero => exact hp
    | succ n ih => rw [← Sh_single, ← hSh, ih]
    | pred n ih =>
      apply Sh.injective
      rw [hSh, Sh_single, sub_add_cancel]
      rw [← sub_add_cancel (-(n : ℤ)) 1, ← Sh_single, ← hSh, ih] at *
  intro a
  induction a using Finsupp.induction with
  | zero => exact h0
  | single_add n b a _ hb ih =>
    rw [hadd, ih]
    obtain rfl : b = 1 := (by decide : ∀ c : ZMod 2, c ≠ 0 → c = 1) b hb
    rw [hs n]

end ConcreteAlg

/-- The final algebraic step: coordinate maps that are additive bijections, intertwined along
every edge, are the identity. -/
theorem coords_id (g : ℕ → LA → LA) (hbij : ∀ i, Function.Bijective (g i))
    (h0 : ∀ i, g i 0 = 0) (hadd : ∀ i a b, g i (a + b) = g i a + g i b)
    (hlab : ∀ k x, concrete.lab k (g (concrete.edge k).2 x) =
      g (concrete.edge k).1 (concrete.lab k x)) :
    ∀ i a, g i a = a := by
  have e : ∀ k x, clab k (g (cedge k).2 x) = g (cedge k).1 (clab k x) := hlab
  have eq : ∀ k, k ≠ 4 → k ≠ 6 → g (cedge k).2 = g (cedge k).1 := fun k h4 h6 => by
    funext x
    simpa [clab, h4, h6] using e k x
  have h01 := eq 0 (by decide) (by decide)
  have h12 := eq 1 (by decide) (by decide)
  have h23 := eq 2 (by decide) (by decide)
  have h34 := eq 3 (by decide) (by decide)
  have h50 := eq 5 (by decide) (by decide)
  have h16 := eq 7 (by decide) (by decide)
  simp only [cedge] at h01 h12 h23 h34 h50 h16
  have hall : ∀ i, g i = g 0 := by
    have ray : ∀ k, g (k + 6) = g 0 := by
      intro k
      induction k with
      | zero => rw [h16, h01]
      | succ k ih =>
        have := eq (k + 8) (by omega) (by omega)
        simp only [cedge] at this
        rw [show k + 1 + 6 = k + 7 by omega, this, ih]
    intro i
    match i with
    | 0 => rfl
    | 1 => exact h01
    | 2 => rw [h12, h01]
    | 3 => rw [h23, h12, h01]
    | 4 => rw [h34, h23, h12, h01]
    | 5 => rw [← h50]
    | k + 6 => exact ray k
  have hSh : ∀ x, Sh (g 0 x) = g 0 (Sh x) := fun x => by
    simpa [clab, cedge, hall 3] using e 6 x
  have hSw : ∀ x, Sw (g 0 x) = g 0 (Sw x) := fun x => by
    simpa [clab, cedge, hall 4, hall 5] using e 4 x
  intro i a
  rw [hall i]
  exact ConcreteAlg.eq_id_of_comm (g 0) (hbij 0).1 (h0 0) (hadd 0) hSh hSw a

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
