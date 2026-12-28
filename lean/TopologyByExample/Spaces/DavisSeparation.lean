/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DavisCategory
public import TopologyByExample.Theorems.Separation

/-!
# Clopen neighbourhoods at the extra points

Distinct extra points prescribe incompatible codes on all sufficiently
late pairs of cylinders. The earlier cylinders are avoided by first letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Function Topology TopologicalSpace

namespace TopologyByExample.Davis

theorem first_letter {x : Branch} {t : Tip} {n : ℕ} (h : leaf x ∈ box t n) :
    x 0 = t.val.2 n 0 :=
  (leaf_mem_cyl.mp h 0 (Nat.zero_le _)).trans (word_zero _ _)

private theorem incompatible {x : Branch} {t s : Tip} {n m : ℕ}
    (hn : s.val.1 ≤ n) (hm : t.val.1 ≤ m)
    (ht : leaf x ∈ box t n) (hs : leaf x ∈ box s m) : t = s := by
  let i := s.val.1 + t.val.1 + 1
  have hx : x i = code t := (leaf_mem_cyl.mp ht i (by unfold i; omega)).trans
    (ite_eq_right (by unfold i; omega))
  have hy : x i = code s := (leaf_mem_cyl.mp hs i (by unfold i; omega)).trans
    (ite_eq_right (by unfold i; omega))
  exact code.injective (hx.symm.trans hy)

private theorem early_bound (s t : Tip) :
    ∃ k, ∀ m ≥ k, ∀ n < s.val.1, s.val.2 m 0 ≠ t.val.2 n 0 := by
  have hf := ((finite_Iio s.val.1).image (fun n ↦ t.val.2 n 0)).preimage s.property.injOn
  obtain ⟨k, hk⟩ := hf.bddAbove
  exact ⟨k + 1, fun m hm n hn he ↦ (Nat.not_succ_le_self _)
    (hm.trans (hk ⟨n, hn, he.symm⟩))⟩

theorem closed_tail (t : Tip) (r : ℕ) : IsClosed (tail t r) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro p hp
  cases p with
  | inl x =>
    obtain ⟨N, hN⟩ := avoid t (x 0)
    refine ⟨t.val.1 + 1 + N, fun z hz he ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := (show z ∈ cyl x _ from hz)
    rcases he with h | h
    · exact leaf_ne_tip h
    obtain ⟨n, hn, hb⟩ := mem_iUnion₂.mp h
    have hl : n < N :=
      lt_of_not_ge fun hle ↦ hN _ hle ((first_letter hb).symm.trans (hy 0 (Nat.zero_le _)))
    apply hp
    apply box_subset_tail t hn
    exact leaf_mem_cyl.mpr fun i hi ↦ (hy i (by omega)).symm.trans (leaf_mem_cyl.mp hb i hi)
  | inr s =>
    obtain ⟨k, hk⟩ := early_bound s t
    refine ⟨max t.val.1 k, fun z hz he ↦ ?_⟩
    rcases (show z ∈ tail s _ from hz) with h | h
    · exact hp (show tip s ∈ tail t r from h ▸ he)
    obtain ⟨m, hm, x, hx, rfl⟩ := mem_iUnion₂.mp h
    rcases he with h | h
    · exact leaf_ne_tip h
    obtain ⟨n, hn, hb⟩ := mem_iUnion₂.mp h
    have hs : leaf x ∈ box s m := leaf_mem_cyl.mpr hx
    by_cases he : s.val.1 ≤ n
    · exact hp (tip_mem_tail.mpr (incompatible he (le_of_max_le_left hm) hb hs).symm)
    exact hk _ (le_of_max_le_right hm) _ (lt_of_not_ge he)
      ((first_letter hs).symm.trans (first_letter hb))

theorem closed_basic (p : Point) (k : ℕ) : IsClosed (basic p k) := by
  cases p with
  | inl x => exact closed_cyl x k
  | inr t => exact closed_tail t k

/-- Both kinds of points have bases of clopen sets. -/
theorem zero : ZeroDimensionalSpace Point := by
  refine ZeroDimensionalSpace.of_hasBasis fun p ↦ ⟨ℕ, fun _ ↦ True, basic p,
    fun k _ ↦ ⟨closed_basic p k, open_basic p k⟩, ⟨fun U ↦ ?_⟩⟩
  constructor
  · intro hU
    obtain ⟨V, hs, hv, hp⟩ := mem_nhds_iff.mp hU
    obtain ⟨k, hk⟩ := isOpen_iff.mp hv p hp
    exact ⟨k, trivial, hk.trans hs⟩
  rintro ⟨k, -, hk⟩
  exact Filter.mem_of_superset ((open_basic p k).mem_nhds (basic_self p k)) hk

/-- Different branches disagree at a finite coordinate. The other points are
separated by the first-coordinate cylinders and the tails. -/
theorem t1 : T1Space Point := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro q hq
  cases p with
  | inl x =>
    cases q with
    | inl y =>
      have h : ∃ i, y i ≠ x i := not_forall.mp fun he ↦ hq (congrArg leaf (funext he))
      obtain ⟨i, hi⟩ := h
      refine ⟨i, fun z hz he ↦ ?_⟩
      change z = leaf x at he
      subst z
      exact hi (leaf_mem_cyl.mp hz i le_rfl).symm
    | inr s =>
      obtain ⟨k, hk⟩ := isOpen_iff.mp (closed_cyl x 0).isOpen_compl (tip s)
        (tip_not_mem_cyl s x 0)
      refine ⟨k, fun z hz he ↦ hk hz ?_⟩
      change z = leaf x at he
      subst z
      exact cyl_self x 0
  | inr t =>
    refine ⟨0, fun z hz he ↦ ?_⟩
    change z = tip t at he
    subst z
    cases q with
    | inl y => exact tip_not_mem_cyl t y 0 hz
    | inr s => exact hq (congrArg tip (tip_mem_tail.mp hz).symm)

/-- There are continuum many branches and at most continuum many extra points. -/
theorem cardinal : #Point = 𝔠 := by
  have h : #Branch = 𝔠 := by
    rw [← power_def, mk_nat, cardinal_letter, continuum_power_aleph0]
  apply le_antisymm _ (h ▸ mk_le_of_injective leaf_injective)
  have ht := mk_le_of_injective code.injective
  rw [cardinal_letter] at ht
  rw [Point, mk_sum, h, lift_id, lift_id]
  exact (add_le_add_right ht _).trans (add_eq_self aleph0_le_continuum).le

end TopologyByExample.Davis
