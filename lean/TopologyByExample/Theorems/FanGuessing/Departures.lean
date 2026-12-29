/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.PathLevels

/-!
# Separating finite traces along a path

Within each non-singleton class of points on the current coordinates, choose a coordinate
separating two members. Extending the word to include these coordinates gives a new level at
which a point leaves each such class. Iteration gives arbitrarily many levels for all the
classes which still have two members at the end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)

variable {X Y : Set Point} {t u : Finset OmegaOne} {x : Point} {b : OmegaOne}
  {L L' : ℕ → Finset OmegaOne} {m n k : ℕ} {R : Run}

/-- The class of `x` on the coordinates in `t` has at least two members in `Y`. -/
@[expose] def Multiple (Y : Set Point) (t : Finset OmegaOne) (x : Point) : Prop :=
  ∃ y ∈ Y, ∃ z ∈ Y, y ≠ z ∧ Agree t y x ∧ Agree t z x

theorem Multiple.mono (h : Multiple Y t x) (hu : u ⊆ t) : Multiple Y u x := by
  obtain ⟨y, hy, z, hz, hne, h₁, h₂⟩ := h
  exact ⟨y, hy, z, hz, hne, h₁.mono hu, h₂.mono hu⟩

theorem multiple_of_limit (h : LimitBelow X x b) (hY : X ⊆ Y) (ht : ∀ a ∈ t, a < b) :
    Multiple Y t x := by
  classical
  obtain ⟨y, hy, h₁, hn⟩ := h t ht
  obtain ⟨a, ha, hne⟩ : ∃ a < b, y a ≠ x a := by
    by_contra! h'
    exact hn h'
  obtain ⟨z, hz, h₂, -⟩ := h (insert a t) (by simpa [ha])
  refine ⟨y, hY hy, z, hY hz, fun he ↦ hne ?_, h₁, fun d hd ↦ h₂ d (Finset.mem_insert_of_mem hd)⟩
  exact (congrFun he a).trans (h₂ a (Finset.mem_insert_self _ _))

private theorem exists_separators (Y : Set Point) (t : Finset OmegaOne) :
    ∃ u : Finset OmegaOne, ∀ x, Multiple Y t x → ∃ y ∈ Y, Agree t y x ∧ ¬ Agree u y x := by
  classical
  have hc (s : Finset OmegaOne) (h : Multiple Y t (ofTrace s)) :
      ∃ a, ∃ y ∈ Y, ∃ z ∈ Y, y a ≠ z a ∧ Agree t y (ofTrace s) ∧ Agree t z (ofTrace s) := by
    obtain ⟨y, hy, z, hz, hne, h₁, h₂⟩ := h
    obtain ⟨a, ha⟩ := Function.ne_iff.mp hne
    exact ⟨a, y, hy, z, hz, ha, h₁, h₂⟩
  choose! a ha using hc
  refine ⟨t.powerset.image a, fun x hx ↦ ?_⟩
  let s := trace t x
  have hs : Agree t x (ofTrace s) := (agree_ofTrace _ _).symm
  have hm : Multiple Y t (ofTrace s) := by
    obtain ⟨y, hy, z, hz, hne, h₁, h₂⟩ := hx
    exact ⟨y, hy, z, hz, hne, h₁.trans hs, h₂.trans hs⟩
  obtain ⟨y, hy, z, hz, hne, h₁, h₂⟩ := ha s hm
  have hu : a s ∈ t.powerset.image a :=
    Finset.mem_image_of_mem _ (Finset.mem_powerset.mpr trace_subset)
  by_cases h : Agree (t.powerset.image a) y x
  · exact ⟨z, hz, h₂.trans hs.symm, fun h' ↦ hne ((h _ hu).trans (h' _ hu).symm)⟩
  · exact ⟨y, hy, h₁.trans hs.symm, h⟩

/-- Levels at which a point of `Y` leaves the class of `x`. -/
@[expose] def departures (Y : Set Point) (L : ℕ → Finset OmegaOne) (k n : ℕ) (x : Point) : Set ℕ :=
  {j | k ≤ j ∧ j < n ∧ ∃ y ∈ Y, Agree (L j) y x ∧ ¬ Agree (L (j + 1)) y x}

theorem finite_departures : (departures Y L k n x).Finite :=
  (finite_Iio n).subset fun _ h ↦ h.2.1

theorem departures_eq (h : ∀ i ≤ n, L i = L' i) :
    departures Y L k n x = departures Y L' k n x := by
  ext j
  change (_ ∧ j < n ∧ _) ↔ (_ ∧ j < n ∧ _)
  exact and_congr_right fun _ ↦ and_congr_right fun hj ↦ by rw [h _ hj.le, h _ hj]

private theorem more_departures (hL : Monotone L) (hk : k ≤ m)
    (h : ∃ y ∈ Y, Agree (L m) y x ∧ ¬ Agree (L n) y x) :
    (departures Y L k m x).ncard + 1 ≤ (departures Y L k n x).ncard := by
  classical
  obtain ⟨y, hy, h₁, h₂⟩ := h
  have he : ∃ i, ¬ Agree (L i) y x := ⟨n, h₂⟩
  have hm : m < Nat.find he := by
    by_contra! h'
    exact Nat.find_spec he (h₁.mono (hL h'))
  have hn := Nat.find_min' he h₂
  let j := Nat.find he - 1
  have hj : j ∈ departures Y L k n x := by
    unfold j
    refine ⟨by omega, by omega, y, hy, not_not.mp (Nat.find_min he (by omega)), ?_⟩
    rw [Nat.sub_add_cancel (by omega)]
    exact Nat.find_spec he
  have hnot : j ∉ departures Y L k m x := fun h ↦
    (not_lt.mpr (show m ≤ j by unfold j; omega)) h.2.1
  rw [← Set.ncard_insert_of_notMem hnot finite_departures]
  refine Set.ncard_le_ncard (insert_subset hj ?_) finite_departures
  exact fun i hi ↦ ⟨hi.1, hi.2.1.trans_le (by omega), hi.2.2⟩

theorem exists_departures (h : ∀ a, IsStep R a) (Y : Set Point) (p : Path) (k m : ℕ) :
    ∃ q n, k ≤ n ∧ Prefix k p q ∧ ∀ x, Multiple Y (level R q n) x →
      m ≤ (departures Y (level R q) k n x).ncard := by
  induction m with
  | zero => exact ⟨p, k, le_rfl, fun _ _ ↦ rfl, fun _ _ ↦ Nat.zero_le _⟩
  | succ m ih =>
    obtain ⟨q, n, hkn, hq, hn⟩ := ih
    obtain ⟨u, hu⟩ := exists_separators Y (level R q n)
    obtain ⟨r, j, hnj, hr, hj⟩ := extend_level h q n u
    have he (i : ℕ) (hi : i ≤ n) : level R q i = level R r i :=
      level_local R _ _ _ fun l hl ↦ hr l (hl.trans_le hi)
    have hL := level_mono (R := R) (p := r) fun _ ↦ h _
    refine ⟨r, j, hkn.trans hnj.le, fun l hl ↦ (hq l hl).trans (hr l (hl.trans_le hkn)),
      fun x hx ↦ ?_⟩
    have hx' : Multiple Y (level R q n) x := (he n le_rfl).symm ▸ hx.mono (hL hnj.le)
    have hm := hn x hx'
    rw [departures_eq he] at hm
    obtain ⟨y, hy, h₁, h₂⟩ := hu x hx'
    exact (Nat.succ_le_succ hm).trans (more_departures hL hkn
      ⟨y, hy, he n le_rfl ▸ h₁, fun ha ↦ h₂ (ha.mono hj)⟩)

theorem departures_subset_levels (hY : Y ⊆ X) :
    departures Y L k n x ⊆ levels X L L (n, traces Y (L n)) k x := by
  rintro j ⟨hk, hj, y, hy, h₁, h₂⟩
  exact ⟨hk, hj, y, hY hy, trace_mem_traces hy _, h₁, h₂, fun _ _ _ _ ha ↦
    ((Finset.mem_sdiff.mp ha).2 (Finset.mem_sdiff.mp ha).1).elim⟩

end TopologyByExample.Capturing.Guided
