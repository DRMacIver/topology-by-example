/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestCriteria

/-!
# Uncountable separated subfamilies under the cardinal inequality

The strong obstruction needs equality of the two powers, as in
Tall's Theorem D.1(c), Open Problems in Topology, Chapter 3, page 27.
Here each test with countably many classes accounts for at most
continuum many cuts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

theorem count_cuts {Y I : Type} {p : I → Y → ℕ} (h : Captures p) :
    2 ^ #Y ≤ #I * 𝔠 := by
  let f (t : I × Set ℕ) := p t.1 ⁻¹' t.2
  have hs : Function.Surjective f := by
    intro A
    obtain ⟨i, hi⟩ := h A
    refine ⟨(i, p i '' A), subset_antisymm ?_ (subset_preimage_image _ _)⟩
    rintro z ⟨y, hy, he⟩
    exact Classical.byContradiction fun hn ↦ hi y hy z hn he
  simpa only [mk_set, mk_prod, lift_id, mk_nat, two_power_aleph0] using mk_le_of_surjective hs

/-- In the strict cardinal gap the stronger form is impossible. -/
theorem no_strong (h : (𝔠 : Cardinal.{0}) < 2 ^ (ℵ₁ : Cardinal.{0})) :
    ¬ StrongObstruction (2 ^ (ℵ₁ : Cardinal.{0})) := by
  rw [strong_iff]
  rintro ⟨Y, I, p, hy, hi, hp⟩
  have hc := count_cuts hp
  rw [hy] at hc
  exact hc.not_gt (mul_lt_of_lt (aleph0_le_continuum.trans h.le) hi h)

/-- The ordinary obstruction follows by forgetting the restriction
on all uncountable subfamilies. -/
theorem obstruction_of_strong {κ : Cardinal.{0}} (h : StrongObstruction κ) :
    Obstruction κ := by
  obtain ⟨X, t, Y, hn, ht, hc, hd, hy, hw, hs⟩ := h
  refine ⟨X, t, Y, hn, ht, hc, hd, hy, hw, ?_⟩
  rintro ⟨U, ho, he⟩
  have hcount := hs univ U (fun y _ ↦ ho y) fun _ _ _ _ h' ↦ he h'
  exact aleph0_lt_aleph_one.not_ge (hy.symm.trans_le
    (le_aleph0_iff_set_countable.mpr (Set.countable_coe_iff.mp
      (countable_univ_iff.mp hcount))))

end TopologyByExample.FiniteTests
