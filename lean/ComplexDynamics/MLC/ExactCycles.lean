/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.FiniteOrbit
public import MLC.NoTwins

@[expose] public section

/-!
# Cyclic labellings and exact periods

The conversions from `SatRoot` between a cycle as a labelled orbit and
a marked point with a multiplier do not need the satellite estimates.
This file makes them available independently.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set

namespace MLC.SatRoot

open MLC.FinOrb MLC.Quad

lemma isCycle_of_cycle {c : ℂ} {n : ℕ} [NeZero n] (B : Cycle c n) (i : ZMod n) : IsCycle c n (B.b i) B.mult := by
  have hn := NeZero.pos n
  have h1 : Function.IsPeriodicPt (f c) n (B.b i) := B.iterate_period i
  refine ⟨hn, Nat.dvd_antisymm h1.minimalPeriod_dvd ?_, (B.hasDerivAt_return i).deriv⟩
  have h2 := Function.iterate_minimalPeriod (f := f c) (x := B.b i)
  rw [B.iterate_b] at h2
  exact (ZMod.natCast_eq_zero_iff _ _).1 (by simpa using B.inj h2)

lemma iter_mod {c z : ℂ} {n : ℕ} (h : (f c)^[n] z = z) (a : ℕ) : (f c)^[a % n] z = (f c)^[a] z := by
  conv_rhs => rw [← Nat.mod_add_div a n, Function.iterate_add_apply, Function.iterate_mul, Function.iterate_fixed h]

lemma iter_inj {c z m : ℂ} {n : ℕ} (h : IsCycle c n z m) {a b : ℕ} (hab : (f c)^[a] z = (f c)^[b] z) : a ≡ b [MOD n] := by
  exact (Function.iterate_eq_iterate_iff_of_lt_minimalPeriod (by rw [h.per]; exact Nat.mod_lt _ h.pos)
    (by rw [h.per]; exact Nat.mod_lt _ h.pos)).1 (by rw [iter_mod h.fix, iter_mod h.fix, hab])

lemma cycle_of_isCycle {c z m : ℂ} {n : ℕ} [NeZero n] (h : IsCycle c n z m) :
    ∃ B : Cycle c n, (∀ i, B.b i = (f c)^[i.val] z) ∧ B.mult = m ∧ range B.b = cyc c n z := by
  let B : Cycle c n := ⟨fun i => (f c)^[i.val] z, fun i j hij => by
      have := iter_inj h hij
      exact ZMod.val_injective n (by rwa [Nat.ModEq, Nat.mod_eq_of_lt (ZMod.val_lt i), Nat.mod_eq_of_lt (ZMod.val_lt j)] at this),
    fun i => by
      rw [← Function.iterate_succ_apply' (f c), ZMod.val_add, ZMod.val_one_eq_one_mod, Nat.add_mod_mod, iter_mod h.fix]⟩
  have hB : ∀ i, B.b i = (f c)^[i.val] z := fun _ => rfl
  refine ⟨B, hB, ?_, ?_⟩
  · have := (B.hasDerivAt_return 0).deriv
    rw [hB, ZMod.val_zero, Function.iterate_zero, id, h.mult] at this; exact this.symm
  · ext w
    simp only [cyc, Finset.coe_image, mem_range, mem_image, Finset.coe_range, mem_Iio, hB]
    constructor
    · rintro ⟨i, rfl⟩; exact ⟨i.val, ZMod.val_lt i, rfl⟩
    · rintro ⟨i, hi, rfl⟩; exact ⟨i, by rw [ZMod.val_natCast, Nat.mod_eq_of_lt hi]⟩

lemma cyc_eq_of_mem {c z m w : ℂ} {n : ℕ} (h : IsCycle c n z m) (hw : w ∈ cyc c n z) : cyc c n w = cyc c n z := by
  obtain ⟨a, rfl⟩ := IsCycle.exists_of_mem hw
  refine Finset.eq_of_subset_of_card_le (fun x hx => ?_) ?_
  · obtain ⟨b, rfl⟩ := IsCycle.exists_of_mem hx
    rw [← Function.iterate_add_apply]; exact h.mem _
  · have hinj : ∀ i ∈ Finset.range n, ∀ j ∈ Finset.range n, (f c)^[i] ((f c)^[a] z) = (f c)^[j] ((f c)^[a] z) → i = j := by
      intro i hi j hj hij
      rw [← Function.iterate_add_apply, ← Function.iterate_add_apply] at hij
      have := Nat.ModEq.add_right_cancel' a (iter_inj h hij)
      rw [Finset.mem_range] at hi hj
      rwa [Nat.ModEq, Nat.mod_eq_of_lt hi, Nat.mod_eq_of_lt hj] at this
    rw [h.card, cyc, Finset.card_image_of_injOn (fun i hi j hj hij => hinj i (by simpa using hi) j (by simpa using hj) hij), Finset.card_range]

/-- every point of a cycle is on a cycle of the same period and multiplier -/
lemma isCycle_shift {c z m : ℂ} {n : ℕ} (h : IsCycle c n z m) (a : ℕ) : IsCycle c n ((f c)^[a] z) m := by
  have : NeZero n := ⟨h.pos.ne'⟩
  obtain ⟨B, hB, hm, -⟩ := cycle_of_isCycle h
  have h1 := isCycle_of_cycle B (a : ZMod n)
  rwa [hB, ZMod.val_natCast, iter_mod h.fix, hm] at h1

lemma attracting_cyc {c z w m m' : ℂ} {n : ℕ} (h : IsCycle c n z m) (h' : IsCycle c n w m') (hm : ‖m‖ < 1) (hm' : ‖m'‖ < 1) :
    cyc c n z = cyc c n w ∧ m = m' := by
  have : NeZero n := ⟨h.pos.ne'⟩
  obtain ⟨B, -, h1, h2⟩ := cycle_of_isCycle h
  obtain ⟨W, -, h3, h4⟩ := cycle_of_isCycle h'
  have h5 := attracting_unique B W (by rwa [h1]) (by rwa [h3])
  exact ⟨by exact_mod_cast h2.symm.trans (h5.trans h4), by rw [← h1, ← h3, mult_eq_of_range h5]⟩

end MLC.SatRoot
