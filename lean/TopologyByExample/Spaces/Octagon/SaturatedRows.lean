/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Relations

/-!
# Saturation of the boundary relations

When the orientation row of the double contributes, three of the four
adjacent doubles split off in the central product. The fourth contributes
to all three of those coordinates. In degree four two complementary
boundary homomorphisms recover its coefficient integrally.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon.Octagon

open Bridge

/-- The four kernel conditions for a relation carried by the orientation row. -/
def kernelTriple (n : ℕ) (a b c : H Surface n) :=
  ∃ t, hmap (leftAttach (false, false)) n (a - t) = 0 ∧
    hmap (leftAttach (false, true)) n (b - t) = 0 ∧
    hmap (leftAttach (true, false)) n (c + t) = 0 ∧
    hmap (leftAttach (true, true)) n t = 0

theorem high_sum (n : ℕ) (x y z t : H Surface n) :
    (Book.high Surface n (false, false) x + Book.high Surface n (false, true) y) +
      (Book.high Surface n (true, false) z + Book.high Surface n (true, true) t) =
        Book.triple n (x + t) (y + t) (z - t) := by
  rw [Book.high_relation, Book.triple, map_add, map_add, map_sub]
  abel

theorem relation_high (n : ℕ) (u : H (Surface × Book) (n + 3)) :
    Bridge.relation (collect inner) (family outer) (n + 3) u ↔
      ∃ a b c, Book.triple n a b c = u ∧ kernelTriple n a b c := by
  rw [four_relations]
  constructor
  · rintro ⟨x, y, z, t, hx, hy, hz, ht, hu⟩
    have hs := (Double.high_bijective Surface.bases surface_short n).2
    obtain ⟨x, rfl⟩ := hs x
    obtain ⟨y, rfl⟩ := hs y
    obtain ⟨z, rfl⟩ := hs z
    obtain ⟨t, rfl⟩ := hs t
    rw [inner_high, inner_high, inner_high, inner_high, high_sum] at hu
    refine ⟨x + t, y + t, z - t, hu, t, ?_⟩
    rw [add_sub_cancel_right, add_sub_cancel_right, sub_add_cancel]
    exact ⟨(high_zero _ _ _).mp hx, (high_zero _ _ _).mp hy,
      (high_zero _ _ _).mp hz, (high_zero _ _ _).mp ht⟩
  rintro ⟨a, b, c, rfl, t, ha, hb, hc, ht⟩
  refine ⟨Double.high Surface n (a - t), Double.high Surface n (b - t),
    Double.high Surface n (c + t), Double.high Surface n t,
    (high_zero _ _ _).mpr ha, (high_zero _ _ _).mpr hb,
    (high_zero _ _ _).mpr hc, (high_zero _ _ _).mpr ht, ?_⟩
  rw [inner_high, inner_high, inner_high, inner_high, high_sum, sub_add_cancel,
    sub_add_cancel, add_sub_cancel_right]

theorem left_cancel (i : Side) (n : ℕ) (x : H Surface n) {k : ℕ} (hk : k ≠ 0)
    (h : hmap (leftAttach i) n (k • x) = 0) : hmap (leftAttach i) n x = 0 := by
  have := Core.free i.1 n
  exact noTorsion_of_free _ k hk (by rwa [← map_nsmul])

theorem kernelTriple_one (a b c : H Surface 1) {k : ℕ} (hk : k ≠ 0)
    (h : kernelTriple 1 (k • a) (k • b) (k • c)) : kernelTriple 1 a b c := by
  obtain ⟨t, ha, hb, hc, ht⟩ := h
  obtain ⟨s, he⟩ := split.surjective (project false a, -(project true c))
  have hs : project false s = project false a := congrArg Prod.fst he
  have hs' : project true s = -project true c := congrArg Prod.snd he
  have ht' : t = k • s := by
    apply split.injective
    rw [leftAttach_first, map_sub, sub_eq_zero] at ha
    rw [leftAttach_first, map_add, add_eq_zero_iff_neg_eq] at hc
    rw [split_apply, split_apply, map_nsmul, map_nsmul, hs, hs', smul_neg]
    rw [map_nsmul] at ha hc
    exact Prod.ext ha.symm hc.symm
  subst t
  refine ⟨s, left_cancel _ _ _ hk ?_, left_cancel _ _ _ hk ?_, left_cancel _ _ _ hk ?_,
    left_cancel _ _ _ hk ht⟩
  · rwa [nsmul_sub]
  · rwa [nsmul_sub]
  rwa [nsmul_add]

theorem kernelTriple_saturated (n : ℕ) (a b c : H Surface n) {k : ℕ} (hk : k ≠ 0)
    (h : kernelTriple n (k • a) (k • b) (k • c)) : kernelTriple n a b c := by
  match n with
  | 0 =>
    obtain ⟨t, ha, hb, hc, ht⟩ := h
    have hz : t = 0 := (hmap_zero_bijective _).1 (ht.trans (map_zero _).symm)
    subst t
    simp only [sub_zero, add_zero] at ha hb hc
    refine ⟨0, ?_⟩
    rw [sub_zero, sub_zero, add_zero]
    exact ⟨left_cancel _ _ _ hk ha, left_cancel _ _ _ hk hb, left_cancel _ _ _ hk hc, map_zero _⟩
  | 1 => exact kernelTriple_one _ _ _ hk h
  | n + 2 =>
    have := core_vanish false n
    have := core_vanish true n
    exact ⟨0, Subsingleton.elim _ _, Subsingleton.elim _ _, Subsingleton.elim _ _,
      Subsingleton.elim _ _⟩

end TopologyByExample.CWOctagon.Octagon
