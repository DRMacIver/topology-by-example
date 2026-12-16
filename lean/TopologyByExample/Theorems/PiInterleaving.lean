/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiMonotone

/-!
# Interleaving ranks of inverse stars

Repeated inverse stars assign increasing initial segments of a well-order to
each point. Under a crossing condition the unions agree at nearby points
when the first segment of inverse stars has no greatest member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*} [LinearOrder ι]

/-- Rank cuts obtained by iterating shrinking inverse stars. -/
def D (r : X → ι) (W : X → ℕ → Set X) : ℕ → X → Set ι
  | 0, x => Iic (r x)
  | j + 1, x => ⋂ n, ⋃ y, ⋃ (_ : x ∈ W y n), D r W j y

variable {r : X → ι} {W : X → ℕ → Set X} {x y : X} {i : ι} {j : ℕ}

/-- Membership in the next rank cut can be witnessed at each depth. -/
theorem D_succ_iff : i ∈ D r W (j + 1) x ↔ ∀ n, ∃ z, x ∈ W z n ∧ i ∈ D r W j z := by
  simp only [D, mem_iInter, mem_iUnion, exists_prop]

/-- The successive cuts increase if each neighbourhood contains its centre. -/
theorem D_mono (hc : ∀ x n, x ∈ W x n) (r : X → ι) (x : X) :
    Monotone (fun j ↦ D r W j x) :=
  monotone_nat_of_le_succ fun _ _ hi ↦ D_succ_iff.mpr fun n ↦ ⟨x, hc x n, hi⟩

/-- Each rank cut is downward closed. -/
theorem D_lower (r : X → ι) (W : X → ℕ → Set X) (j : ℕ) (x : X) :
    IsLowerSet (D r W j x) := by
  induction j generalizing x with
  | zero => exact IsLowerSet.Iic _
  | succ j ih =>
    intro a b hab ha
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, ha'⟩ := D_succ_iff.mp ha n
    exact ⟨z, hz, ih z hab ha'⟩

/-- A decreasing sequence of initial segments stabilizes. -/
theorem D_stable [WellFoundedLT ι] (ha : ∀ x, Antitone (W x)) (r : X → ι) (j : ℕ) (x : X) :
    ∃ n, ∀ m ≥ n, ∀ y, x ∈ W y m → D r W j y ⊆ D r W (j + 1) x := by
  classical
  rcases (D r W (j + 1) x)ᶜ.eq_empty_or_nonempty with he | hs
  · exact ⟨0, fun _ _ _ _ i _ ↦ by_contra fun h ↦
      (show i ∈ (∅ : Set ι) by exact he ▸ (show i ∈ (D r W (j + 1) x)ᶜ from h)).elim⟩
  have wf : WellFounded ((· < ·) : ι → ι → Prop) := (inferInstance : WellFoundedLT ι)
  let b := wf.min _ hs
  have hb : b ∉ D r W (j + 1) x := wf.min_mem _ hs
  rw [D_succ_iff] at hb
  push Not at hb
  obtain ⟨n, hn⟩ := hb
  exact ⟨n, fun _ hm y hy i hi ↦ by_contra fun h ↦ hn y (ha y hm hy)
    (D_lower r W j y (le_of_not_gt (wf.not_lt_min _ (show i ∈ (D r W (j + 1) x)ᶜ from h))) hi)⟩

variable (hc : ∀ x n, x ∈ W x n)
    (hr : ∀ x y, x ∈ W y 0 → r x ≤ r y)
    (hcross : ∀ x y z n m, x ∈ W y (n + 1) → x ∈ W z (m + 1) → y ∈ W z m ∨ z ∈ W y n)

include hc hr hcross in
/-- A neighbourhood of depth j suffices to bound the j-th cut of its points. -/
theorem D_subset (j : ℕ) {x y : X} (h : x ∈ W y j) : D r W j x ⊆ D r W j y := by
  induction j generalizing x y with
  | zero => exact Iic_subset_Iic.mpr (hr _ _ h)
  | succ j ih =>
    intro i hi
    refine D_succ_iff.mpr fun n ↦ ?_
    obtain ⟨z, hz, hi'⟩ := D_succ_iff.mp hi (n + 1)
    rcases hcross _ _ _ _ _ h hz with he | he
    · exact ⟨z, he, hi'⟩
    · exact ⟨y, hc _ _, ih he hi'⟩

/-- The initial cut consists of ranks at most the rank of the point. -/
theorem D_zero (r : X → ι) (W : X → ℕ → Set X) (x : X) : D r W 0 x = Iic (r x) :=
  by rw [D]

variable (ha : ∀ x, Antitone (W x))

include hr hcross in
private theorem advance (h : x ∈ W y 1) {z : X} (hz : x ∈ W z 1)
    (hy : r y ∈ D r W 1 x) (hz' : r z ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (n : ℕ) :
    ∃ w, x ∈ W w (n + 1) ∧ y ∈ W w n ∧ z ∈ W w n := by
  have hm : max (r y) (r z) ∈ D r W 1 x := by
    rcases le_total (r y) (r z) with e | e
    · rwa [max_eq_right e]
    · rwa [max_eq_left e]
  obtain ⟨i, hi, hlt⟩ := hl _ hm
  obtain ⟨w, hw, hiw⟩ := D_succ_iff.mp hi (n + 1)
  have hg : max (r y) (r z) < r w := hlt.trans_le (show i ≤ r w from hiw)
  exact ⟨w, hw, (hcross x y w 0 n h hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).1.not_ge (hr _ _ e)),
    (hcross x z w 0 n hz hw).resolve_right (fun e ↦
    (max_lt_iff.mp hg).2.not_ge (hr _ _ e))⟩

include hc hr hcross ha in
/-- An inverse-star cut with no last rank gives interleaving of all subsequent cuts. -/
theorem D_interleave [WellFoundedLT ι] (h : x ∈ W y 1) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) (j : ℕ) :
    D r W (j + 1) x ⊆ D r W (j + 1) y ∧ D r W j y ⊆ D r W (j + 1) x := by
  constructor
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨m, hm⟩ := D_stable ha r 0 x
    obtain ⟨z, hz, hiz⟩ := D_succ_iff.mp hi (m + 1)
    have hzr : r z ∈ D r W 1 x := hm (m + 1) (by omega) z hz (show r z ≤ r z from le_rfl)
    obtain ⟨w, -, hw, hw'⟩ := advance hr hcross h
      (ha z (by omega : 1 ≤ m + 1) hz) hy hzr hl (max n j)
    exact ⟨w, ha w (le_max_left _ _) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hiz⟩
  · intro i hi
    apply D_succ_iff.mpr
    intro n
    obtain ⟨w, hw, hw', -⟩ := advance hr hcross h h hy hy hl (max n j)
    exact ⟨w, ha w (by omega : n ≤ max n j + 1) hw,
      D_subset hc hr hcross j (ha w (le_max_right _ _) hw') hi⟩

include hc hr hcross ha in
/-- The union of the iterated cuts is locally constant on each stabilized limit stratum. -/
theorem interleave [WellFoundedLT ι] (h : x ∈ W y 2) (hy : r y ∈ D r W 1 x)
    (hl : ∀ i ∈ D r W 1 x, ∃ k ∈ D r W 1 x, i < k) :
    (⋃ j, D r W j x) = ⋃ j, D r W j y := by
  have hi := D_interleave hc hr hcross ha (ha y (by decide : 1 ≤ 2) h) hy hl
  exact Subset.antisymm
    (iUnion_subset fun j ↦ ((D_mono hc r x (Nat.le_succ j)).trans (hi j).1).trans
      (subset_iUnion (fun n ↦ D r W n y) (j + 1)))
    (iUnion_subset fun j ↦ (hi j).2.trans (subset_iUnion (fun n ↦ D r W n x) (j + 1)))

end TopologyByExample.MonotoneCover
