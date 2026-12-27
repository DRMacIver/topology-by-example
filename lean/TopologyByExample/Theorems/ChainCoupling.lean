/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Preorder.Finite

/-!
# Coupling masses on two finite chains

Given two nonnegative weight functions on finite posets, each supported
on a chain, a chain-supported joint distribution with these marginals
must match the largest supported points as far as possible. Subtracting
that amount removes at least one vertex. This gives existence and
uniqueness by induction on the total number of supported vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.McCord

/-- Nonnegative masses carried by a chain. -/
structure ChainMass {P : Type*} [PartialOrder P] (f : P → ℝ) : Prop where
  nonneg : ∀ p, 0 ≤ f p
  comparable : ∀ ⦃p q⦄, 0 < f p → 0 < f q → p ≤ q ∨ q ≤ p

/-- A chain-supported coupling with specified marginals. -/
structure Coupling {P Q : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
    (f : P → ℝ) (g : Q → ℝ) (z : P × Q → ℝ) : Prop extends ChainMass z where
  row : ∀ p, ∑ q, z (p, q) = f p
  col : ∀ q, ∑ p, z (p, q) = g q

namespace ChainMass

variable {P : Type*} {f : P → ℝ}

open Classical in
/-- Place mass at one point. -/
def point (a : P) (d : ℝ) : P → ℝ := fun x ↦ if x = a then d else 0

@[simp]
theorem point_self (a : P) (d : ℝ) : point a d a = d := ite_eq_left rfl

theorem point_nonneg {d : ℝ} (hd : 0 ≤ d) (a p : P) : 0 ≤ point a d p := by
  unfold point
  split <;> simp [hd]

theorem trim [PartialOrder P] (hf : ChainMass f) {a : P} {d : ℝ} (hd : 0 ≤ d) (ha : d ≤ f a) :
    ChainMass (f - point a d) where
  nonneg x := by
    rw [Pi.sub_apply, sub_nonneg]
    by_cases h : x = a
    · rwa [h, point_self]
    rw [point, ite_eq_right h]
    exact hf.nonneg _
  comparable x y hx hy :=
    hf.comparable (lt_of_lt_of_le hx (sub_le_self _ (point_nonneg hd _ _)))
      (lt_of_lt_of_le hy (sub_le_self _ (point_nonneg hd _ _)))

theorem put [PartialOrder P] (hf : ChainMass f) {a : P} {d : ℝ} (hd : 0 ≤ d)
    (ha : ∀ x, 0 < f x → x ≤ a) : ChainMass (f + point a d) where
  nonneg p := add_nonneg (hf.nonneg _) (point_nonneg hd _ _)
  comparable p q hp hq := by
    have h {x : P} (hx : 0 < (f + point a d) x) : x = a ∨ 0 < f x := by
      apply or_iff_not_imp_left.mpr
      intro he
      simpa only [Pi.add_apply, point, ite_eq_right he, add_zero] using hx
    rcases h hp with rfl | hp' <;> rcases h hq with rfl | hq'
    · exact Or.inl le_rfl
    · exact Or.inr (ha _ hq')
    · exact Or.inl (ha _ hp')
    · exact hf.comparable hp' hq'

@[simp]
theorem sum_point [Fintype P] (a : P) (d : ℝ) : ∑ p, point a d p = d := by
  classical
  simp [point]

theorem greatest [Fintype P] [PartialOrder P] (hf : ChainMass f) (hs : 0 < ∑ p, f p) :
    ∃ a, 0 < f a ∧ ∀ p, 0 < f p → p ≤ a := by
  obtain ⟨p, hp⟩ : ∃ p, 0 < f p := by
    by_contra! h
    exact hs.not_ge (Finset.sum_nonpos fun i _ ↦ h i)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal (p := fun x ↦ 0 < f x) hp
  exact ⟨a, ha.1, fun i hi ↦ (hf.comparable hi ha.1).elim id (ha.2 hi)⟩

/-- Number of vertices with positive mass. -/
def size (f : P → ℝ) : ℕ := {p | 0 < f p}.ncard

private theorem trim_subset (a : P) {d : ℝ} (hd : 0 ≤ d) :
    {p | 0 < (f - point a d) p} ⊆ {p | 0 < f p} :=
  fun _ hp ↦ lt_of_lt_of_le hp (sub_le_self _ (point_nonneg hd _ _))

theorem size_le [Finite P] (f : P → ℝ) (a : P) {d : ℝ} (hd : 0 ≤ d) :
    size (f - point a d) ≤ size f :=
  ncard_le_ncard (trim_subset a hd)

theorem size_lt [Finite P] (f : P → ℝ) {a : P} (ha : 0 < f a) :
    size (f - point a (f a)) < size f := by
  refine ncard_lt_ncard ⟨trim_subset a ha.le, fun h ↦ ?_⟩
  have ht : 0 < (f - point a (f a)) a := h ha
  simp only [Pi.sub_apply, point_self, sub_self, lt_self_iff_false] at ht

end ChainMass

namespace Coupling

open ChainMass

variable {P Q : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  {f : P → ℝ} {g : Q → ℝ} {z : P × Q → ℝ}

theorem le_row (h : Coupling f g z) (p : P) (q : Q) : z (p, q) ≤ f p := by
  rw [← h.row]
  exact Finset.single_le_sum (fun i _ ↦ h.nonneg (p, i)) (Finset.mem_univ q)

theorem le_col (h : Coupling f g z) (p : P) (q : Q) : z (p, q) ≤ g q := by
  rw [← h.col]
  exact Finset.single_le_sum (fun i _ ↦ h.nonneg (i, q)) (Finset.mem_univ p)

/-- At the greatest supported pair the mass is forced by the two marginals. -/
theorem corner (h : Coupling f g z) {a : P} {b : Q}
    (ha : ∀ p, 0 < f p → p ≤ a) (hb : ∀ q, 0 < g q → q ≤ b) :
    z (a, b) = min (f a) (g b) := by
  apply le_antisymm (le_min (h.le_row _ _) (h.le_col _ _))
  by_contra! k
  obtain ⟨p, hpa, hp⟩ : ∃ p, p ≠ a ∧ 0 < z (p, b) := by
    by_contra! hh
    apply ((lt_min_iff.mp k).2).ne
    rw [← h.col]
    exact (Finset.sum_eq_single_of_mem a (Finset.mem_univ _)
      fun i _ hi ↦ le_antisymm (hh i hi) (h.nonneg _)).symm
  obtain ⟨q, hqb, hq⟩ : ∃ q, q ≠ b ∧ 0 < z (a, q) := by
    by_contra! hh
    apply ((lt_min_iff.mp k).1).ne
    rw [← h.row]
    exact (Finset.sum_eq_single_of_mem b (Finset.mem_univ _)
      fun i _ hi ↦ le_antisymm (hh i hi) (h.nonneg _)).symm
  rcases h.comparable hp hq with he | he
  · exact hqb (le_antisymm (hb _ (hq.trans_le (h.le_col _ _))) he.2)
  exact hpa (le_antisymm (ha _ (hp.trans_le (h.le_row _ _))) he.1)

omit [PartialOrder P] [Fintype P] [PartialOrder Q] in
@[simp]
theorem row_point (p a : P) (b : Q) (d : ℝ) :
    ∑ q, point (a, b) d (p, q) = point a d p := by
  classical
  by_cases h : p = a <;> simp [point, h]

omit [PartialOrder P] [PartialOrder Q] [Fintype Q] in
@[simp]
theorem col_point (q b : Q) (a : P) (d : ℝ) :
    ∑ p, point (a, b) d (p, q) = point b d q := by
  classical
  by_cases h : q = b <;> simp [point, h]

theorem trim (h : Coupling f g z) {a : P} {b : Q} {d : ℝ}
    (hd : 0 ≤ d) (he : z (a, b) = d) :
    Coupling (f - point a d) (g - point b d) (z - point (a, b) d) where
  toChainMass := h.toChainMass.trim hd he.ge
  row p := by simp only [Pi.sub_apply, Finset.sum_sub_distrib, h.row, row_point]
  col q := by simp only [Pi.sub_apply, Finset.sum_sub_distrib, h.col, col_point]

theorem put {a : P} {b : Q} {d : ℝ}
    (h : Coupling (f - point a d) (g - point b d) z) (hd : 0 ≤ d)
    (ha : ∀ p, 0 < f p → p ≤ a) (hb : ∀ q, 0 < g q → q ≤ b) :
    Coupling f g (z + point (a, b) d) where
  toChainMass := h.toChainMass.put hd fun x hx ↦
    ⟨ha _ (hx.trans_le ((h.le_row _ _).trans (sub_le_self _ (point_nonneg hd _ _)))),
      hb _ (hx.trans_le ((h.le_col _ _).trans (sub_le_self _ (point_nonneg hd _ _))))⟩
  row p := by simp only [Pi.add_apply, Finset.sum_add_distrib, h.row, row_point, Pi.sub_apply,
      sub_add_cancel]
  col q := by simp only [Pi.add_apply, Finset.sum_add_distrib, h.col, col_point, Pi.sub_apply,
      sub_add_cancel]

/-- Equal total masses on two finite chains admit exactly one joint mass
on a chain in the product with the specified marginals. -/
theorem existsUnique {f : P → ℝ} {g : Q → ℝ} (hf : ChainMass f) (hg : ChainMass g)
    (he : ∑ p, f p = ∑ q, g q) :
    ∃! z, Coupling f g z := by
  by_cases hs : 0 < ∑ p, f p
  · obtain ⟨a, hap, ha⟩ := hf.greatest hs
    obtain ⟨b, hbp, hb⟩ := hg.greatest (he ▸ hs)
    let d := min (f a) (g b)
    have hd : 0 ≤ d := (lt_min hap hbp).le
    have h' : ∑ p, (f - point a d) p = ∑ q, (g - point b d) q := by
      simp only [Pi.sub_apply, Finset.sum_sub_distrib, sum_point, he]
    have hsize : size (f - point a d) + size (g - point b d) < size f + size g := by
      rcases min_choice (f a) (g b) with h | h
      · exact add_lt_add_of_lt_of_le (by rw [show d = f a from h]; exact size_lt _ hap)
          (size_le _ _ hd)
      exact add_lt_add_of_le_of_lt (size_le _ _ hd)
        (by rw [show d = g b from h]; exact size_lt _ hbp)
    obtain ⟨z, hz, hu⟩ := existsUnique (hf.trim hd (min_le_left _ _))
      (hg.trim hd (min_le_right _ _)) h'
    refine ⟨_, hz.put hd ha hb, fun w hw ↦ ?_⟩
    exact sub_eq_iff_eq_add.mp (hu _ (hw.trim hd (hw.corner ha hb)))
  have hf0 (p : P) : f p = 0 := le_antisymm
    ((Finset.single_le_sum (fun i _ ↦ hf.nonneg i) (Finset.mem_univ p)).trans
      (not_lt.mp hs)) (hf.nonneg p)
  rw [he] at hs
  have hg0 (q : Q) : g q = 0 := le_antisymm
    ((Finset.single_le_sum (fun i _ ↦ hg.nonneg i) (Finset.mem_univ q)).trans
      (not_lt.mp hs)) (hg.nonneg q)
  refine ⟨0, ⟨⟨fun _ ↦ le_rfl, fun _ _ h ↦ (lt_irrefl _ h).elim⟩,
    fun p ↦ by simp [hf0], fun q ↦ by simp [hg0]⟩, fun w hw ↦ ?_⟩
  funext p
  exact le_antisymm ((hw.le_row _ _).trans_eq (hf0 p.1)) (hw.nonneg _)
termination_by size f + size g

end Coupling

end TopologyByExample.McCord
