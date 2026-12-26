/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Basic.Real.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic.Linarith

/-!
# Adjoining a bounded orbit to a pseudometric space

We keep a system of labels with an integer action and two distinguished labels exchanged
by the generator. Every orbit has diameter at most ρ. The iterates of each label eventually
avoid the open ball about any given label with radius the smaller of ρ and the distance
of the moving label to the distinguished pair.

A finite distance prescription can be realized at the start of an entire new orbit, while
preserving both estimates. We allow zero distances so the construction also works if the
prescribed point is already present.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Finset

namespace TopologyByExample.SphereShift

/-- Labels with a pseudometric of diameter at most one and a bounded isometric action
of the integers. The two distinguished labels are the only possible periodic points,
up to distance zero. -/
structure System (ρ : ℝ) where
  /-- The set of labels. -/
  Label : Type
  /-- Distances between labels. -/
  d : Label → Label → ℝ
  /-- The distance of a label to itself vanishes. -/
  self : ∀ x, d x x = 0
  /-- Symmetry of the pseudometric. -/
  symm : ∀ x y, d x y = d y x
  /-- The triangle inequality. -/
  tri : ∀ x y z, d x z ≤ d x y + d y z
  /-- The diameter bound. -/
  diam : ∀ x y, d x y ≤ 1
  /-- The first distinguished label. -/
  a : Label
  /-- The second distinguished label. -/
  b : Label
  /-- Their prescribed distance. -/
  sep : d a b = ρ
  /-- The action of the integers. -/
  shift : ℤ → Label → Label
  /-- The zero shift. -/
  zero : ∀ x, shift 0 x = x
  /-- Iteration of shifts. -/
  add : ∀ i j x, shift (i + j) x = shift i (shift j x)
  /-- Each shift preserves distances. -/
  iso : ∀ i x y, d (shift i x) (shift i y) = d x y
  /-- The generator exchanges the two labels. -/
  swap_a : shift 1 a = b
  /-- The generator exchanges the two labels. -/
  swap_b : shift 1 b = a
  /-- All orbits have diameter at most ρ. -/
  small : ∀ i x, d (shift i x) x ≤ ρ
  /-- Eventually each orbit avoids a ball at any given label. -/
  far : ∀ x y, ∀ᶠ i : ℤ in atTop, min ρ (min (d x a) (d x b)) ≤ d (shift i x) y

variable {ρ : ℝ}

namespace System

variable (M : System ρ)

/-- Distances are nonnegative. -/
theorem nonneg (x y : M.Label) : 0 ≤ M.d x y := by
  have h := M.tri x y x
  rw [M.self, M.symm y x] at h
  linarith only [h]

include M in
/-- The bound on orbit diameters is nonnegative. -/
theorem rho_nonneg : 0 ≤ ρ := (M.nonneg M.a M.b).trans_eq M.sep

include M in
/-- The exchanged pair lies within the diameter bound. -/
theorem rho_le_one : ρ ≤ 1 := M.sep.symm.trans_le (M.diam M.a M.b)

/-- All translates of a point lie within ρ of each other. -/
theorem pair_le (i j : ℤ) (x : M.Label) : M.d (M.shift i x) (M.shift j x) ≤ ρ := by
  have h := M.small (i - j) (M.shift j x)
  rwa [← M.add, sub_add_cancel] at h

/-- The system consisting solely of the distinguished pair, interchanged by odd shifts. -/
def pair (hρ : 0 < ρ) (h₁ : ρ ≤ 1) : System ρ where
  Label := Bool
  d x y := if x = y then 0 else ρ
  self _ := ite_eq_left rfl
  symm x y := by cases x <;> cases y <;> rfl
  tri x y z := by
    cases x <;> cases y <;> cases z <;> simp [hρ.le]
  diam _ _ := by split <;> first | exact zero_le_one | exact h₁
  a := false
  b := true
  sep := rfl
  shift i x := if i % 2 = 0 then x else !x
  zero _ := rfl
  add i j x := by
    split_ifs <;> first | rfl | omega | exact (Bool.not_not _).symm
  iso i x y := by by_cases hi : i % 2 = 0 <;> simp [hi]
  swap_a := rfl
  swap_b := rfl
  small _ _ := by split_ifs <;> first | exact le_rfl | exact hρ.le
  far x y := by
    apply Eventually.of_forall
    intro i
    apply min_le_of_right_le
    cases x
    · apply min_le_of_left_le
      change 0 ≤ _
      split_ifs <;> first | exact le_rfl | exact hρ.le
    · apply min_le_of_right_le
      change 0 ≤ _
      split_ifs <;> first | exact le_rfl | exact hρ.le

end System

/-- A one-point distance prescription supported on a finite set of labels. -/
structure Request (M : System ρ) where
  /-- The support. -/
  S : Finset M.Label
  /-- There is at least one old label. -/
  ne : S.Nonempty
  /-- Requested distances. -/
  f : M.Label → ℝ
  /-- Lower bound. -/
  nonneg : ∀ s ∈ S, 0 ≤ f s
  /-- Upper bound. -/
  le_one : ∀ s ∈ S, f s ≤ 1
  /-- First triangle inequality. -/
  lip : ∀ s ∈ S, ∀ t ∈ S, f s ≤ f t + M.d s t
  /-- Second triangle inequality. -/
  sum : ∀ s ∈ S, ∀ t ∈ S, M.d s t ≤ f s + f t

namespace Request

variable {M : System ρ} (p : Request M)

/-- Distance from new label i to an old point x. -/
def cross (i : ℤ) (x : M.Label) : ℝ :=
  min 1 (p.S.inf' p.ne fun s ↦ p.f s + M.d (M.shift i s) x)

/-- Distance within the new orbit. -/
def gap (i j : ℤ) : ℝ :=
  if i = j then 0 else
  min ρ (p.S.inf' p.ne fun s ↦ p.S.inf' p.ne fun t ↦
    p.f s + M.d (M.shift i s) (M.shift j t) + p.f t)

private theorem cross_le (i : ℤ) (x : M.Label) {s} (hs : s ∈ p.S) :
    p.cross i x ≤ p.f s + M.d (M.shift i s) x :=
  min_le_of_right_le (inf'_le _ hs)

private theorem cross_cases (i : ℤ) (x : M.Label) :
    p.cross i x = 1 ∨ ∃ s ∈ p.S, p.cross i x = p.f s + M.d (M.shift i s) x := by
  unfold cross
  apply (min_choice _ _).imp_right
  intro h
  obtain ⟨s, hs, he⟩ := p.S.exists_mem_eq_inf' p.ne fun s ↦ p.f s + M.d (M.shift i s) x
  exact ⟨s, hs, h.trans he⟩

private theorem cross_nonneg (i : ℤ) (x : M.Label) : 0 ≤ p.cross i x :=
  le_min zero_le_one (le_inf' _ _ fun s hs ↦ add_nonneg (p.nonneg s hs) (M.nonneg _ _))

/-- The new orbit realizes the prescription translated by the same shift. -/
theorem cross_shift (i : ℤ) {s} (hs : s ∈ p.S) : p.cross i (M.shift i s) = p.f s := by
  refine le_antisymm ?_ (le_min (p.le_one s hs) (le_inf' _ _ fun t ht ↦ ?_))
  · simpa only [M.self, add_zero] using p.cross_le i (M.shift i s) hs
  · rw [M.iso, M.symm]
    exact p.lip s hs t ht

private theorem cross_tri (i : ℤ) (x y : M.Label) :
    p.cross i y ≤ p.cross i x + M.d x y := by
  rcases p.cross_cases i x with hx | ⟨s, hs, hx⟩
  · rw [hx]
    exact (min_le_left _ _).trans (le_add_of_nonneg_right (M.nonneg x y))
  · rw [hx, add_assoc]
    exact (p.cross_le i y hs).trans (add_le_add_right (M.tri _ _ _) _)

private theorem le_cross_add_cross (i : ℤ) (x y : M.Label) :
    M.d x y ≤ p.cross i x + p.cross i y := by
  rcases p.cross_cases i x with hx | ⟨s, hs, hx⟩
  · rw [hx]
    exact (M.diam x y).trans (le_add_of_nonneg_right (p.cross_nonneg _ _))
  rcases p.cross_cases i y with hy | ⟨t, ht, hy⟩
  · rw [hy]
    exact (M.diam x y).trans (le_add_of_nonneg_left (p.cross_nonneg _ _))
  have h := M.tri (M.shift i s) (M.shift i t) y
  rw [M.iso] at h
  rw [hx, hy, M.symm (M.shift i s) x]
  linarith only [h, M.tri x (M.shift i s) y, p.sum s hs t ht]

private theorem gap_le_rho (i j : ℤ) : p.gap i j ≤ ρ := by
  unfold gap
  split
  · exact M.rho_nonneg
  · exact min_le_left _ _

private theorem gap_le (i j : ℤ) {s t} (hs : s ∈ p.S) (ht : t ∈ p.S) :
    p.gap i j ≤ p.f s + M.d (M.shift i s) (M.shift j t) + p.f t := by
  unfold gap
  split
  · exact add_nonneg (add_nonneg (p.nonneg s hs) (M.nonneg _ _)) (p.nonneg t ht)
  · exact min_le_of_right_le ((inf'_le _ hs).trans (inf'_le _ ht))

private theorem gap_cases (i j : ℤ) :
    i = j ∨ p.gap i j = ρ ∨ ∃ s ∈ p.S, ∃ t ∈ p.S,
      p.gap i j = p.f s + M.d (M.shift i s) (M.shift j t) + p.f t := by
  by_cases h : i = j
  · exact .inl h
  right
  rw [gap, ite_eq_right h]
  apply (min_choice _ _).imp_right
  intro h
  obtain ⟨s, hs, e⟩ := p.S.exists_mem_eq_inf' p.ne fun s ↦ p.S.inf' p.ne fun t ↦
    p.f s + M.d (M.shift i s) (M.shift j t) + p.f t
  obtain ⟨t, ht, e'⟩ := p.S.exists_mem_eq_inf' p.ne fun t ↦
    p.f s + M.d (M.shift i s) (M.shift j t) + p.f t
  exact ⟨s, hs, t, ht, (h.trans e).trans e'⟩

private theorem gap_nonneg (i j : ℤ) : 0 ≤ p.gap i j := by
  unfold gap
  split
  · exact le_rfl
  · exact le_min M.rho_nonneg (le_inf' _ _ fun s hs ↦ le_inf' _ _ fun t ht ↦
      add_nonneg (add_nonneg (p.nonneg s hs) (M.nonneg _ _)) (p.nonneg t ht))

private theorem gap_symm (i j : ℤ) : p.gap i j = p.gap j i := by
  suffices h : ∀ i j, p.gap i j ≤ p.gap j i from le_antisymm (h i j) (h j i)
  intro i j
  rcases p.gap_cases j i with rfl | h | ⟨s, hs, t, ht, h⟩
  · exact le_rfl
  · exact h.symm ▸ p.gap_le_rho _ _
  · rw [h, M.symm]
    linarith only [p.gap_le i j ht hs]

private theorem cross_le_rho_add (i j : ℤ) (x : M.Label) :
    p.cross i x ≤ ρ + p.cross j x := by
  rcases p.cross_cases j x with hx | ⟨s, hs, hx⟩
  · rw [hx]
    exact (min_le_left _ _).trans (le_add_of_nonneg_left M.rho_nonneg)
  · rw [hx]
    linarith only [p.cross_le i x hs, M.tri (M.shift i s) (M.shift j s) x, M.pair_le i j s]

private theorem cross_le_gap_add (i j : ℤ) (x : M.Label) :
    p.cross i x ≤ p.gap i j + p.cross j x := by
  rcases p.gap_cases i j with rfl | h | ⟨s, hs, t, ht, h⟩
  · simp only [gap, ite_eq_left, zero_add, le_refl]
  · rw [h]
    exact p.cross_le_rho_add i j x
  · have htx := p.le_cross_add_cross j (M.shift j t) x
    rw [p.cross_shift j ht] at htx
    rw [h]
    linarith only [p.cross_le i x hs, M.tri (M.shift i s) (M.shift j t) x, htx]

private theorem gap_le_cross_add (i j : ℤ) (x : M.Label) :
    p.gap i j ≤ p.cross i x + p.cross j x := by
  have h₁ := (p.gap_le_rho i j).trans M.rho_le_one
  rcases p.cross_cases i x with hi | ⟨s, hs, hi⟩
  · rw [hi]
    exact h₁.trans (le_add_of_nonneg_right (p.cross_nonneg _ _))
  rcases p.cross_cases j x with hj | ⟨t, ht, hj⟩
  · rw [hj]
    exact h₁.trans (le_add_of_nonneg_left (p.cross_nonneg _ _))
  rw [hi, hj, M.symm (M.shift j t) x]
  linarith only [p.gap_le i j hs ht, M.tri (M.shift i s) x (M.shift j t)]

private theorem gap_tri (i j k : ℤ) : p.gap i k ≤ p.gap i j + p.gap j k := by
  rcases p.gap_cases i j with rfl | h | ⟨s, hs, t, ht, h⟩
  · simp only [gap, ite_eq_left, zero_add, le_refl]
  · rw [h]
    exact (p.gap_le_rho _ _).trans (le_add_of_nonneg_right (p.gap_nonneg _ _))
  · have hkt := p.cross_le_gap_add k j (M.shift j t)
    rw [p.cross_shift j ht, p.gap_symm k j] at hkt
    rw [h]
    linarith only [p.gap_le_cross_add i k (M.shift j t), p.cross_le i (M.shift j t) hs, hkt]

/-- The old pseudometric, together with the distances to and within the new orbit. -/
def d : M.Label ⊕ ℤ → M.Label ⊕ ℤ → ℝ
  | .inl x, .inl y => M.d x y
  | .inl x, .inr i => p.cross i x
  | .inr i, .inl x => p.cross i x
  | .inr i, .inr j => p.gap i j

private theorem tri (x y z : M.Label ⊕ ℤ) : p.d x z ≤ p.d x y + p.d y z := by
  rcases x with x | i <;> rcases y with y | j <;> rcases z with z | k
  · exact M.tri x y z
  · simpa only [d, M.symm y x, add_comm] using p.cross_tri k y x
  · exact p.le_cross_add_cross j x z
  · simpa only [d, p.gap_symm k j, add_comm] using p.cross_le_gap_add k j x
  · exact p.cross_tri i y z
  · exact p.gap_le_cross_add i k y
  · exact p.cross_le_gap_add i j z
  · exact p.gap_tri i j k

/-- Shifting the old labels and translating the new orbit. -/
def translate (M : System ρ) (k : ℤ) : M.Label ⊕ ℤ → M.Label ⊕ ℤ
  | .inl x => .inl (M.shift k x)
  | .inr i => .inr (k + i)

private theorem cross_iso (k i : ℤ) (x : M.Label) :
    p.cross (k + i) (M.shift k x) = p.cross i x := by
  simp only [cross, M.add, M.iso]

private theorem gap_iso (k i j : ℤ) : p.gap (k + i) (k + j) = p.gap i j := by
  simp only [gap, M.add, M.iso, add_right_inj]

private theorem radius_le (i : ℤ) {s : M.Label} (hs : s ∈ p.S) :
    min ρ (min (p.cross i M.a) (p.cross i M.b)) ≤
      p.f s + min ρ (min (M.d (M.shift i s) M.a) (M.d (M.shift i s) M.b)) := by
  rw [← min_add_add_left, ← min_add_add_left]
  exact le_min ((min_le_left _ _).trans (le_add_of_nonneg_left (p.nonneg s hs)))
    ((min_le_right _ _).trans (min_le_min (p.cross_le _ _ hs) (p.cross_le _ _ hs)))

private theorem far_left (i : ℤ) (y : M.Label) :
    ∀ᶠ k : ℤ in atTop, min ρ (min (p.cross i M.a) (p.cross i M.b)) ≤ p.cross (k + i) y := by
  have h : ∀ᶠ k : ℤ in atTop, ∀ s ∈ p.S,
      min ρ (min (M.d (M.shift i s) M.a) (M.d (M.shift i s) M.b)) ≤
        M.d (M.shift k (M.shift i s)) y :=
    p.S.eventually_all.mpr fun s _ ↦ M.far _ _
  filter_upwards [h] with k hk
  rcases p.cross_cases (k + i) y with h | ⟨s, hs, h⟩
  · rw [h]
    exact (min_le_left _ _).trans M.rho_le_one
  · rw [h, M.add]
    exact (p.radius_le i hs).trans (add_le_add_right (hk s hs) _)

private theorem far_right (x : M.Label) (j : ℤ) :
    ∀ᶠ k : ℤ in atTop, min ρ (min (M.d x M.a) (M.d x M.b)) ≤ p.cross j (M.shift k x) := by
  have h : ∀ᶠ k : ℤ in atTop, ∀ t ∈ p.S,
      min ρ (min (M.d x M.a) (M.d x M.b)) ≤ M.d (M.shift k x) (M.shift j t) :=
    p.S.eventually_all.mpr fun t _ ↦ M.far _ _
  filter_upwards [h] with k hk
  rcases p.cross_cases j (M.shift k x) with h | ⟨t, ht, h⟩
  · rw [h]
    exact (min_le_left _ _).trans M.rho_le_one
  · rw [h, M.symm (M.shift j t)]
    exact (hk t ht).trans (le_add_of_nonneg_left (p.nonneg _ ht))

private theorem far_gap (i j : ℤ) :
    ∀ᶠ k : ℤ in atTop, min ρ (min (p.cross i M.a) (p.cross i M.b)) ≤ p.gap (k + i) j := by
  have h : ∀ᶠ k : ℤ in atTop, ∀ t ∈ p.S,
      min ρ (min (p.cross i M.a) (p.cross i M.b)) ≤ p.cross (k + i) (M.shift j t) :=
    p.S.eventually_all.mpr fun t _ ↦ p.far_left i _
  filter_upwards [h, eventually_gt_atTop (j - i)] with k hk hki
  rcases p.gap_cases (k + i) j with h | h | ⟨s, hs, t, ht, h⟩
  · omega
  · rw [h]
    exact min_le_left _ _
  · rw [h]
    exact (hk t ht).trans ((p.cross_le _ _ hs).trans (le_add_of_nonneg_right (p.nonneg _ ht)))

/-- Adjoin the prescribed orbit while keeping every old distance and both bounds on
the action. The labels of the enlarged system are the old labels and the integers. -/
def extend : System ρ where
  Label := M.Label ⊕ ℤ
  d := p.d
  self := by
    rintro (x | i)
    · exact M.self x
    · exact ite_eq_left rfl
  symm := by
    rintro (x | i) (y | j)
    · exact M.symm x y
    · rfl
    · rfl
    · exact p.gap_symm i j
  tri := by exact p.tri
  diam := by
    rintro (x | i) (y | j)
    · exact M.diam x y
    · exact min_le_left _ _
    · exact min_le_left _ _
    · exact (p.gap_le_rho i j).trans M.rho_le_one
  a := .inl M.a
  b := .inl M.b
  sep := M.sep
  shift := translate M
  zero := by
    rintro (x | i)
    · exact congrArg Sum.inl (M.zero x)
    · exact congrArg Sum.inr (zero_add i)
  add := by
    rintro i j (x | k)
    · exact congrArg Sum.inl (M.add i j x)
    · exact congrArg Sum.inr (add_assoc i j k)
  iso := by
    rintro k (x | i) (y | j)
    · exact M.iso k x y
    · exact p.cross_iso k j x
    · exact p.cross_iso k i y
    · exact p.gap_iso k i j
  swap_a := congrArg Sum.inl M.swap_a
  swap_b := congrArg Sum.inl M.swap_b
  small := by
    rintro k (x | i)
    · exact M.small k x
    · exact p.gap_le_rho _ _
  far := by
    rintro (x | i) (y | j)
    · exact M.far x y
    · exact p.far_right x j
    · exact p.far_left i y
    · exact p.far_gap i j

end Request
end TopologyByExample.SphereShift
