/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.CompactLabels

/-!
# Labelling necessary coordinates in a countable test family

Choose a finite control of minimum size. For each coordinate removed from it, choose a violating
test and a second test that restores only the value at that coordinate. Blending the two tests
preserves both sets of constraints away from the coordinate. A rational interval of switch
values then suffices to distinguish the two output regimes.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015
variable {Z X J K : Type} [TopologicalSpace K]

/-- A finite set on which a neighborhood of the center controls the output. -/
def Ctrl (p : Z → X → ℝ) (o : Z → ℝ) (z : Z) (r : ℝ) (S : Finset X) :=
  ∀ f : Z, (∀ x ∈ S, dist (p f x) (p z x) < r) → |o f| ≤ 1

/-- Each output reading varies continuously for the topology of finite input tests. -/
def Tubes (p : Z → X → ℝ) (o : Z → ℝ) :=
  ∀ w : Z, ∀ ε : ℝ, 0 < ε → ∃ T : Finset X, ∃ d : ℝ, 0 < d ∧
    ∀ f, (∀ t ∈ T, dist (p f t) (p w t) < d) → dist (o f) (o w) < ε

/-- Modify one coordinate of w to take the value of z without changing the other finitely
many coordinates. Only existence in the chosen countable family is required. -/
def Edit (p : Z → X → ℝ) :=
  ∀ z w : Z, ∀ x : X, ∀ T : Finset X, ∃ u : Z, p u x = p z x ∧
    ∀ t ∈ T, t ≠ x → p u t = p w t

/-- A minimum control has individually labelled coordinates. -/
theorem label_controls (p : Z → X → ℝ) (o : Z → ℝ) (tube : Tubes p o)
    (z : Z) (hz : o z = 0) (edit : Edit p) (ι : X → K) (s : J → C(K, I))
    (m : Z → Z → J → Z)
    (hm : ∀ u v j x, p (m u v j) x =
      (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x) :
    ∃ k : ℕ, ∃ S : Finset X, Ctrl p o z (1 / ((k : ℝ) + 1)) S ∧
      ∀ x ∈ S, ∃ (u v : Z) (δ b : ℚ), 0 < δ ∧ 1 < b ∧ ∀ j,
        (((s j (ι x)).val < δ → clip 1 b |o (m u v j)| = 0) ∧
         (1 - (s j (ι x)).val < δ → clip 1 b |o (m u v j)| = 1)) := by
  classical
  obtain ⟨T, d, hd, hT⟩ := tube z 1 zero_lt_one
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / d)
  let r := 1 / ((k : ℝ) + 1)
  have hr : 0 < r := by dsimp [r]; positivity
  have hrd : r < d := by
    apply (div_lt_iff₀ (by positivity)).mpr
    nlinarith [(div_lt_iff₀ hd).mp hk]
  have ex : ∃ n, ∃ S : Finset X, S.card = n ∧ Ctrl p o z r S := by
    refine ⟨T.card, T, rfl, fun f hf ↦ ?_⟩
    simpa [Real.dist_eq, hz] using (hT f (fun t ht ↦ (hf t ht).trans hrd)).le
  obtain ⟨S, hSc, good⟩ := Nat.find_spec ex
  refine ⟨k, S, good, fun x hx ↦ ?_⟩
  have bad : ¬ Ctrl p o z r (S.erase x) := fun he ↦
    Nat.find_min ex (show (S.erase x).card < Nat.find ex from hSc ▸ Finset.card_erase_lt_of_mem hx)
      ⟨S.erase x, rfl, he⟩
  unfold Ctrl at bad
  push Not at bad
  obtain ⟨w, hw, hval⟩ := bad
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn hval
  obtain ⟨U, e, he, hU⟩ := tube w (|o w| - b) (sub_pos.mpr hb')
  obtain ⟨u, hux, hu⟩ := edit z w x (S ∪ U)
  let D := |p w x - p u x|
  have posD : 0 < D + 1 := by dsimp [D]; positivity
  obtain ⟨δ, hδ, hδ'⟩ := exists_rat_btwn (div_pos (lt_min hr he) posD)
  have δlt := (lt_div_iff₀ posD).mp hδ'
  have hδD : (δ : ℝ) * D < min r e := by linarith
  refine ⟨u, w, δ, b, by exact_mod_cast hδ, by exact_mod_cast hb, fun j ↦ ?_⟩
  let a := (s j (ι x)).val
  have da : dist (p (m u w j) x) (p u x) = a * D := by
    rw [hm, Real.dist_eq]
    dsimp [a, D]
    rw [show (1 - ↑(s j (ι x))) * p u x + ↑(s j (ι x)) * p w x - p u x =
      ↑(s j (ι x)) * (p w x - p u x) by ring, abs_mul, abs_of_nonneg (s j (ι x)).prop.1]
  have db : dist (p (m u w j) x) (p w x) = (1 - a) * D := by
    rw [hm, Real.dist_eq]
    dsimp [a, D]
    rw [show (1 - ↑(s j (ι x))) * p u x + ↑(s j (ι x)) * p w x - p w x =
      (1 - ↑(s j (ι x))) * (p u x - p w x) by ring, abs_mul,
      abs_of_nonneg (sub_nonneg.mpr (s j (ι x)).prop.2), abs_sub_comm]
  have same (t) (ht : t ∈ S ∪ U) (hne : t ≠ x) : p (m u w j) t = p w t := by
    rw [hm, hu t ht hne]; ring
  constructor
  · intro h
    apply clip_left (by exact_mod_cast hb)
    norm_num only [Rat.cast_one]
    apply good
    intro t ht
    by_cases htx : t = x
    · subst t; rw [← hux, da]
      exact ((mul_le_mul_of_nonneg_right h.le (abs_nonneg _)).trans_lt hδD).trans_le
          (min_le_left ..)
    · rw [same _ (Finset.mem_union_left _ ht) htx]
      exact hw t (Finset.mem_erase.mpr ⟨htx, ht⟩)
  · intro h
    apply clip_right (by exact_mod_cast hb)
    have near := hU (m u w j) (fun t ht ↦ by
      by_cases htx : t = x
      · subst t; rw [db]
        exact ((mul_le_mul_of_nonneg_right h.le (abs_nonneg _)).trans_lt hδD).trans_le
            (min_le_right ..)
      · rw [same _ (Finset.mem_union_right _ ht) htx, dist_self]; exact he)
    have absbound := abs_sub_abs_le_abs_sub (o w) (o (m u w j))
    rw [Real.dist_eq, abs_sub_comm] at near
    linarith
end TopologyByExample.OpenProblems.Solutions.CompactLabels0015
