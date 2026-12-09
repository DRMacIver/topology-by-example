/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeMaps3

/-!
# The tree maps separate the continuum

If all the tree maps `σt k` agree on two points `(z, s, a)` and `(z', s', a')` of the parameter
space, then the points are equal, or they are two points over a common end `dEnd a = dEnd a'`
(`s = s' = 1`), or two points `(z, 0, a)`, `(z, 0, a')` over a common end `eEnd a = eEnd a'` with
`z` the itinerary of that end (`σt_sep`). These are exactly the identifications of the continuum
built from the parameter space, so the tree maps descend to maps that together separate its
points.

The parameter is read off each tree. For `0 < s < 1` the middle vertices determine the cells, hence
`z`, and the laps at every level up to merged E-pairs; merged pairs at all large levels would put
both ends at `e`. For `s = 1` the centres determine the end `dEnd` at every level. For `s = 0` the
base vertices determine the cells and the end `eEnd`; when `a ≠ a'` the gluing must eventually be by
bridges, whose cells are those of the itinerary of the end.

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Auxiliary facts -/

/-- Cells at a level determine the cells at all lower levels. -/
theorem tmCellOf_eq_of_le {i j : ℕ} {z z' : ItinSpace gE obs} (h : tmCellOf j z = tmCellOf j z')
    (hij : i ≤ j) : tmCellOf i z = tmCellOf i z' := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  induction d with
  | zero => exact h
  | succ d ih => exact ih (tmCellOf_eq_of_succ h) (by omega)

/-- Points of the itinerary space with the same cells from some level on are equal. -/
theorem tm_eq_of_eventually_tmCellOf {z z' : ItinSpace gE obs} (k0 : ℕ)
    (h : ∀ k, k0 ≤ k → tmCellOf k z = tmCellOf k z') : z = z' := by
  have h' : ∀ k, tmCellOf k z = tmCellOf k z' := fun k ↦
    tmCellOf_eq_of_le (h (max k k0) (le_max_right _ _)) (le_max_left _ _)
  refine eq_of_forall_cell_eq fun k ↦ ?_
  rcases k with _ | k
  · exact cell_eq_of_cell_succ_eq (congrArg Subtype.val (h' 0))
  · exact congrArg Subtype.val (h' k)

/-- Threads agreeing at arbitrarily high levels are equal. -/
theorem tm_base_eq_of_frequently {x x' : Base} (h : ∀ k, ∃ i, k ≤ i ∧ x.val i = x'.val i) :
    x = x' := by
  apply Subtype.ext
  funext j
  obtain ⟨i, hi, hx⟩ := h j
  exact coord_eq_of_le hx hi

/-- Distinct threads of `A` have distinct laps at all large levels. -/
theorem tm_exists_lapIdx_ne {a a' : A} (hne : a ≠ a') :
    ∃ j, ∀ i, j ≤ i → lapIdx a i ≠ lapIdx a' i := by
  by_contra hcon
  push Not at hcon
  apply hne
  apply Subtype.ext
  refine tm_base_eq_of_frequently fun k ↦ ?_
  obtain ⟨i, hi, he⟩ := hcon k
  exact ⟨i, hi, tm_coord_eq_of_lapIdx_eq he⟩

/-- The end of a thread whose lap is in a merged E-pair of the `k`-th tree vanishes at level
`k + 2`. -/
theorem tm_coord_eq_zero_of_merged {k t : ℕ} {a : A} (ht : (tmD k).merged t)
    (hp : (lapIdx a (tmL k) + 1) / 2 = t) : ((eEnd a).val (k + 2) : ℝ) = 0 := by
  have hx : (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * t := by
    rw [tm_mul_eEnd_coord, hp]
  rw [tmL_eq] at hx
  exact (tm_coord_eq_zero_iff hx).mpr ht.1

/-- The lap level is at least `k + 2`. -/
theorem le_tmL (k : ℕ) : k + 2 ≤ tmL k := by unfold tmL; omega

/-! ### Separation -/

/-- On the open legs, the tree maps separate the points of the parameter space. -/
theorem tm_sep_mid {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A}
    (h0 : 0 < (s : ℝ)) (h1 : (s : ℝ) < 1) (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) :
    z = z' ∧ a = a' := by
  have hM : ∀ k, (tmD k).legMid (tmLap k a) (tmCellOf k z) =
      (tmD k).legMid (tmLap k a') (tmCellOf k z') := fun k ↦ (σt_eq_iff.mp (h k)).2.2.1 h0 h1
  refine ⟨tm_eq_of_eventually_tmCellOf 0 fun k _ ↦
    (StarChainData.legMid_eq_legMid_iff.mp (hM k)).1, ?_⟩
  by_contra hne
  obtain ⟨j, hj⟩ := tm_exists_lapIdx_ne hne
  have hzero : ∀ k, j ≤ k →
      ((eEnd a).val (k + 2) : ℝ) = 0 ∧ ((eEnd a').val (k + 2) : ℝ) = 0 := by
    intro k hk
    have hlap := hj (tmL k) (hk.trans ((Nat.le_add_right k 2).trans (le_tmL k)))
    rcases (StarChainData.legMid_eq_legMid_iff.mp (hM k)).2 with he | ⟨t, ht, hm⟩
    · exact absurd (congrArg Fin.val he) hlap
    · simp only [tmLap_val] at hm
      exact ⟨tm_coord_eq_zero_of_merged ht (by omega), tm_coord_eq_zero_of_merged ht (by omega)⟩
  have hea : eEnd a = e := eq_e_of_coord_eq_zero (j + 2) fun i hi ↦ by
    simpa [show i - 2 + 2 = i by omega] using (hzero (i - 2) (by omega)).1
  have hea' : eEnd a' = e := eq_e_of_coord_eq_zero (j + 2) fun i hi ↦ by
    simpa [show i - 2 + 2 = i by omega] using (hzero (i - 2) (by omega)).2
  exact hne ((eEnd_eq_e_iff.mp hea).trans (eEnd_eq_e_iff.mp hea').symm)

/-- At the centres, the tree maps determine the end `dEnd`. -/
theorem tm_sep_one {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A} (hs : (s : ℝ) = 1)
    (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) : dEnd a = dEnd a' := by
  refine tm_base_eq_of_frequently fun k ↦ ⟨k + 2, by omega, ?_⟩
  have hC := (σt_eq_iff.mp (h k)).2.2.2 hs
  have hle := le_tmL k
  rcases StarChainData.center_eq_center_iff.mp hC with hd | ⟨t, ht, hm⟩
  · exact coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hd) hle
  · simp only [tmLap_val] at hm
    obtain ⟨hdv, h1, -⟩ := ht
    have hsum : (N (k + 2 + (2 * k + 1)) : ℝ) *
        (((dEnd a).val (k + 2 + (2 * k + 1)) : ℝ) + ((dEnd a').val (k + 2 + (2 * k + 1)) : ℝ)) =
        4 * t := by
      rw [← tmL_eq, mul_add, tm_mul_dEnd_coord, tm_mul_dEnd_coord]
      have h4 : lapIdx a (tmL k) / 2 + lapIdx a' (tmL k) / 2 + 1 = 2 * t := by omega
      have h4' : ((lapIdx a (tmL k) / 2 : ℕ) : ℝ) + ((lapIdx a' (tmL k) / 2 : ℕ) : ℝ) + 1 =
          2 * t := by exact_mod_cast h4
      linarith
    exact tm_coord_eq_of_add hsum hdv

/-- At the bases, the tree maps determine the cell and the end `eEnd`, and, for distinct threads,
force the point of the itinerary space to be the itinerary of the end. -/
theorem tm_sep_zero {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A} (hs : (s : ℝ) = 0)
    (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) :
    z = z' ∧ eEnd a = eEnd a' ∧ (a ≠ a' → ∃ h : a ≠ a0,
      z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e h⟩) := by
  have hB : ∀ k, (tmD k).legBase (tmLap k a) (tmCellOf k z) =
      (tmD k).legBase (tmLap k a') (tmCellOf k z') := fun k ↦ (σt_eq_iff.mp (h k)).2.1 hs
  have hc : ∀ k, tmCellOf k z = tmCellOf k z' := fun k ↦ by
    rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨-, hc⟩ | ⟨hc, -⟩ <;> exact hc
  have hzz : z = z' := tm_eq_of_eventually_tmCellOf 0 fun k _ ↦ hc k
  subst hzz
  have he : eEnd a = eEnd a' := by
    refine tm_base_eq_of_frequently fun k ↦ ⟨tmL k, (Nat.le_add_right k 2).trans (le_tmL k), ?_⟩
    rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨hm, -⟩ | ⟨-, t, h1, hm, -⟩
    · exact tm_eEnd_coord_eq_iff.mpr (by rw [← tmLap_val, ← tmLap_val, hm])
    · simp only [tmLap_val] at hm
      exact tm_eEnd_coord_eq_iff.mpr (by omega)
  refine ⟨rfl, he, fun hne ↦ ?_⟩
  have ha0 : a ≠ a0 := by
    rintro rfl
    apply hne
    rw [eEnd_eq_e_iff.mpr rfl, eq_comm, eEnd_eq_e_iff] at he
    exact he.symm
  refine ⟨ha0, ?_⟩
  obtain ⟨j, hj⟩ := tm_exists_lapIdx_ne hne
  have hy := eEnd_ne_e ha0
  refine tm_eq_of_eventually_tmCellOf (j + i0 (eEnd a)) fun k hk ↦ ?_
  have hlap := hj (tmL k) (by have := le_tmL k; omega)
  have hnz : ((eEnd a).val (k + 2) : ℝ) ≠ 0 :=
    (coord_mem_Ioo_of_i0_le hy (by omega)).1.ne'
  rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨hm, -⟩ | ⟨-, t, h1, hm, hmc⟩
  · exact absurd (congrArg Fin.val hm) hlap
  have hlt : lapIdx a (tmL k) < 2 * tmNh k := (tmLap k a).isLt
  have hlt' : lapIdx a' (tmL k) < 2 * tmNh k := (tmLap k a').isLt
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL k) + 1) / 2 = t := by omega
  have h2 : t < tmNh k := by omega
  have hmt : ¬ (tmD k).merged t := fun ht ↦ hnz (tm_coord_eq_zero_of_merged ht hp)
  have hγ : tmCellOf k z = tmGamma k t := by
    rcases hmc with hmc | hmc
    · exact absurd hmc hmt
    · exact hmc
  rw [hγ]
  refine tmGamma_spec h1 h2 (fun hd ↦ hmt ⟨hd, h1, h2⟩) _ ?_
  change (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * t
  rw [tm_mul_eEnd_coord, hp]

/-- **Separation.** If all the tree maps agree on two points of the parameter space, the points
are equal or are identified in the continuum: they lie over a common end `dEnd` (at `s = 1`), or
over a common end `eEnd` at `s = 0` with the same point of the itinerary space, which is the
itinerary of that end. -/
theorem σt_sep {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (h : ∀ k, σt k (z, s, a) = σt k (z', s', a')) :
    (z, s, a) = (z', s', a') ∨ (s = 1 ∧ s' = 1 ∧ dEnd a = dEnd a') ∨
      (s = 0 ∧ s' = 0 ∧ z = z' ∧ a ≠ a' ∧ eEnd a = eEnd a' ∧
        ∃ h : a ≠ a0, z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e h⟩) := by
  obtain ⟨hss, -⟩ := σt_eq_iff.mp (h 0)
  change s = s' at hss
  subst hss
  rcases s.property.1.eq_or_lt with h0 | h0
  · have hs0 : s = 0 := Subtype.ext h0.symm
    obtain ⟨rfl, he, hz⟩ := tm_sep_zero h0.symm h
    by_cases haa : a = a'
    · exact Or.inl (by rw [haa])
    · exact Or.inr (Or.inr ⟨hs0, hs0, rfl, haa, he, hz haa⟩)
  rcases s.property.2.lt_or_eq with h1 | h1
  · obtain ⟨rfl, rfl⟩ := tm_sep_mid h0 h1 h
    exact Or.inl rfl
  · have hs1 : s = 1 := Subtype.ext h1
    exact Or.inr (Or.inl ⟨hs1, hs1, tm_sep_one h1 h⟩)

end TopologyByExample.TreeLike.PeriodicPointFree
