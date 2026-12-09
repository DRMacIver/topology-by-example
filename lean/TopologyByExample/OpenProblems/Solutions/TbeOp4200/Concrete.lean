/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.ListSpace
public import TopologyByExample.OpenProblems.Solutions.TbeOp4200.Defs

/-!
# The neighbourhood data of Brandenburg and Mysior's space

Let `α` be a type and `Z : (ℕ → α) → ℤ` a partition of the sequences into classes `Z⁻¹{i}`. On
`P = (ℕ → α) × (ℕ → α)` the points with distinct coordinates are isolated, and a diagonal point
`(x, x)` has the basic neighbourhoods `U n x`, consisting of `(x, x)`, the points `(x, z)` with `z`
in the next class and agreeing with `x` on the first `n` terms, and the points `(z, x)` with `z`
in the previous class and agreeing with `x` on the first `n` terms. The punctured neighbourhoods
of the two ends are the unions of the `U n x` over the classes below `-n`, respectively above `n`.

This is the space `S` of Lemma 2 of H. Brandenburg and A. Mysior, *For every Hausdorff space Y
there exists a non-trivial Moore space on which all continuous functions into Y are constant*,
Pacific J. Math. 111 (1984) 1–8, without its two end points, with two changes made by the agents:
the metric condition `d(x, z) < 1/n` is replaced by agreement on the first `n` terms, and the
horizontal and vertical parts of `U n x` use only the adjacent class. We check the axioms of
`NbhdData`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BrandenburgMysior

section Agree

variable {α : Type}

/-- Agreement on `m` terms gives agreement on fewer terms. -/
theorem Agree.mono {m n : ℕ} {x z : ℕ → α} (h : Agree m x z) (hnm : n ≤ m) : Agree n x z :=
  fun i hi => h i (by omega)

/-- Agreement is symmetric. -/
theorem Agree.symm {n : ℕ} {x z : ℕ → α} (h : Agree n x z) : Agree n z x :=
  fun i hi => (h i hi).symm

/-- Distinct sequences disagree within some initial segment. -/
theorem exists_not_agree {x z : ℕ → α} (h : x ≠ z) : ∃ n, ¬Agree n x z := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  exact ⟨i + 1, fun ha => hi (ha i (by omega))⟩

end Agree

variable {α : Type} (Z : (ℕ → α) → ℤ)

/-- The basic neighbourhoods of a diagonal point `(x, x)`. -/
def U (n : ℕ) (x : ℕ → α) : Set ((ℕ → α) × (ℕ → α)) :=
  {q | q = (x, x) ∨ (q.1 = x ∧ Z q.2 = Z x + 1 ∧ Agree n x q.2) ∨
    (q.2 = x ∧ Z q.1 + 1 = Z x ∧ Agree n x q.1)}

variable {Z}

/-- The neighbourhoods `U n x` decrease with `n`. -/
theorem U_anti {m n : ℕ} (h : n ≤ m) (x : ℕ → α) : U Z m x ⊆ U Z n x := by
  rintro q (hq | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
  exacts [Or.inl hq, Or.inr (Or.inl ⟨h1, h2, h3.mono h⟩), Or.inr (Or.inr ⟨h1, h2, h3.mono h⟩)]

/-- `(x, x)` lies in each of its neighbourhoods. -/
theorem self_mem_U (n : ℕ) (x : ℕ → α) : (x, x) ∈ U Z n x := Or.inl rfl

/-- The horizontal part of `U n x`. -/
theorem horiz_mem_U {n : ℕ} {x z : ℕ → α} (hz : Z z = Z x + 1) (ha : Agree n x z) :
    (x, z) ∈ U Z n x := Or.inr (Or.inl ⟨rfl, hz, ha⟩)

/-- The vertical part of `U n z`. -/
theorem vert_mem_U {n : ℕ} {x z : ℕ → α} (hz : Z x + 1 = Z z) (ha : Agree n z x) :
    (x, z) ∈ U Z n z := Or.inr (Or.inr ⟨rfl, hz, ha⟩)

/-- The classes of the coordinates of a point of `U n x`. -/
theorem Z_of_mem_U {n : ℕ} {x : ℕ → α} {q : (ℕ → α) × (ℕ → α)} (hq : q ∈ U Z n x) :
    Z x - 1 ≤ Z q.1 ∧ Z q.1 ≤ Z x ∧ Z x ≤ Z q.2 ∧ Z q.2 ≤ Z x + 1 := by
  rcases hq with rfl | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩
  · simp
  · rw [h1]; omega
  · rw [h1]; omega

/-- The only diagonal point of `U n x` is `(x, x)`. -/
theorem diag_mem_U {n : ℕ} {x y : ℕ → α} (h : (y, y) ∈ U Z n x) : y = x := by
  rcases h with h | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩
  · exact (Prod.mk.inj h).1
  · simp only at h1 h2; rw [h1] at h2; omega
  · simp only at h1 h2; rw [h1] at h2; omega

/-- An off-diagonal point of `U n x` has `x` as a coordinate, and its coordinates agree on the
first `n` terms. -/
theorem off_mem_U {n : ℕ} {x : ℕ → α} {q : (ℕ → α) × (ℕ → α)} (hq : q ∈ U Z n x)
    (hne : q.1 ≠ q.2) : (q.1 = x ∨ q.2 = x) ∧ Agree n q.1 q.2 := by
  rcases hq with rfl | ⟨h1, -, h3⟩ | ⟨h1, -, h3⟩
  · exact absurd rfl hne
  · exact ⟨Or.inl h1, h1 ▸ h3⟩
  · exact ⟨Or.inr h1, (h1 ▸ h3).symm⟩

variable (Z)

open Classical in
/-- The basic neighbourhoods of the points of `P`. -/
noncomputable def Bc (n : ℕ) (q : (ℕ → α) × (ℕ → α)) : Set ((ℕ → α) × (ℕ → α)) :=
  if q.1 = q.2 then U Z n q.1 else {q}

/-- Punctured neighbourhoods of the upper end. -/
def Upc (n : ℕ) : Set ((ℕ → α) × (ℕ → α)) := {q | ∃ x, (n : ℤ) < Z x ∧ q ∈ U Z n x}

/-- Punctured neighbourhoods of the lower end. -/
def Umc (n : ℕ) : Set ((ℕ → α) × (ℕ → α)) := {q | ∃ x, Z x < -(n : ℤ) ∧ q ∈ U Z n x}

variable {Z}

/-- The basic neighbourhoods of a diagonal point. -/
theorem Bc_diag (n : ℕ) (x : ℕ → α) : Bc Z n (x, x) = U Z n x := by simp [Bc]

/-- Off-diagonal points are isolated. -/
theorem Bc_off {n : ℕ} {q : (ℕ → α) × (ℕ → α)} (h : q.1 ≠ q.2) : Bc Z n q = {q} := by
  simp [Bc, h]

/-- A diagonal point of `U n x` is `(x, x)`. -/
theorem eq_of_mem_U_diag {n : ℕ} {x : ℕ → α} {t : (ℕ → α) × (ℕ → α)} (ht : t ∈ U Z n x)
    (hd : t.1 = t.2) : t = (x, x) := by
  obtain ⟨a, b⟩ := t
  simp only at hd
  subst hd
  rw [diag_mem_U ht]

/-- Each point lies in its basic neighbourhoods. -/
theorem mem_Bc_self (n : ℕ) (q : (ℕ → α) × (ℕ → α)) : q ∈ Bc Z n q := by
  by_cases h : q.1 = q.2
  · obtain ⟨a, b⟩ := q
    simp only at h
    subst h
    rw [Bc_diag]
    exact self_mem_U n a
  · rw [Bc_off h]; rfl

/-- Basic neighbourhoods are either `{t}` or the whole basic neighbourhood. -/
theorem Bc_of_mem {n : ℕ} {s t : (ℕ → α) × (ℕ → α)} (ht : t ∈ Bc Z n s) :
    Bc Z n t ⊆ Bc Z n s := by
  by_cases htd : t.1 = t.2
  · by_cases hsd : s.1 = s.2
    · obtain ⟨x, y⟩ := s
      simp only at hsd
      subst hsd
      rw [Bc_diag] at ht
      rw [eq_of_mem_U_diag ht htd]
    · rw [Bc_off hsd] at ht
      rw [ht]
  · rw [Bc_off htd]
    exact singleton_subset_iff.2 ht

variable (Z) in
/-- The neighbourhood data of Brandenburg and Mysior's space. -/
noncomputable def nd : NbhdData ((ℕ → α) × (ℕ → α)) where
  B := Bc Z
  Up := Upc Z
  Um := Umc Z
  mem_B := mem_Bc_self
  B_anti := fun s m n h => by
    by_cases hs : s.1 = s.2
    · simp only [Bc, hs, ite_true]
      exact U_anti h _
    · simp [Bc, hs]
  B_open := fun n s t ht => ⟨n, Bc_of_mem ht⟩
  B_reg := fun s n => by
    refine ⟨n, fun t ht => ?_⟩
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      by_cases hsd : s.1 = s.2
      · obtain ⟨x, x'⟩ := s
        simp only at hsd
        subst hsd
        have hxy : y ≠ x := fun h => ht (by rw [h]; exact mem_Bc_self n _)
        obtain ⟨k, hk⟩ := exists_not_agree hxy
        refine ⟨k, disjoint_left.2 fun q h1 h2 => ?_⟩
        rw [Bc_diag] at h1 h2
        by_cases hqd : q.1 = q.2
        · exact hxy ((eq_of_mem_U_diag h1 hqd).symm.trans (eq_of_mem_U_diag h2 hqd) |>
            fun h => (Prod.mk.inj h).1)
        · obtain ⟨hy, hay⟩ := off_mem_U h1 hqd
          obtain ⟨hx, -⟩ := off_mem_U h2 hqd
          rcases hy with hy | hy <;> rcases hx with hx | hx
          · exact hxy (hy.symm.trans hx)
          · exact hk (hy ▸ hx ▸ hay)
          · exact hk (hy ▸ hx ▸ hay.symm)
          · exact hxy (hy.symm.trans hx)
      · obtain ⟨k, hk⟩ := exists_not_agree hsd
        refine ⟨k, disjoint_left.2 fun q h1 h2 => ?_⟩
        rw [Bc_off hsd] at h2
        rw [mem_singleton_iff.1 h2, Bc_diag] at h1
        exact hk (off_mem_U h1 hsd).2
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 ht
  B_t1 := fun s t hts => by
    by_cases hsd : s.1 = s.2
    · obtain ⟨x, x'⟩ := s
      simp only at hsd
      subst hsd
      by_cases htd : t.1 = t.2
      · refine ⟨0, fun h => hts ?_⟩
        rw [Bc_diag] at h
        exact eq_of_mem_U_diag h htd
      · obtain ⟨k, hk⟩ := exists_not_agree htd
        exact ⟨k, fun h => hk (off_mem_U (by rwa [Bc_diag] at h) htd).2⟩
    · exact ⟨0, by rw [Bc_off hsd]; exact hts⟩
  B_dev := fun s n => by
    by_cases hsd : s.1 = s.2
    · refine ⟨n, fun t hst => ?_⟩
      by_cases htd : t.1 = t.2
      · obtain ⟨y, y'⟩ := t
        simp only at htd
        subst htd
        rw [Bc_diag] at hst
        rw [eq_of_mem_U_diag hst hsd, Bc_diag]
      · rw [Bc_off htd] at hst ⊢
        rw [← mem_singleton_iff.1 hst]
        exact singleton_subset_iff.2 (mem_Bc_self n s)
    · obtain ⟨k, hk⟩ := exists_not_agree hsd
      refine ⟨k, fun t hst => ?_⟩
      by_cases htd : t.1 = t.2
      · obtain ⟨y, y'⟩ := t
        simp only at htd
        subst htd
        rw [Bc_diag] at hst
        exact absurd (off_mem_U hst hsd).2 hk
      · rw [Bc_off htd] at hst ⊢
        rw [← mem_singleton_iff.1 hst]
        exact singleton_subset_iff.2 (mem_Bc_self n s)
  Up_anti := fun m n h q ⟨x, hx, hq⟩ => ⟨x, by omega, U_anti h x hq⟩
  Um_anti := fun m n h q ⟨x, hx, hq⟩ => ⟨x, by omega, U_anti h x hq⟩
  Up_open := fun n t ⟨x, hx, ht⟩ => by
    refine ⟨n, ?_⟩
    by_cases htd : t.1 = t.2
    · rw [eq_of_mem_U_diag ht htd, Bc_diag]
      exact fun q hq => ⟨x, hx, hq⟩
    · rw [Bc_off htd]
      exact singleton_subset_iff.2 ⟨x, hx, ht⟩
  Um_open := fun n t ⟨x, hx, ht⟩ => by
    refine ⟨n, ?_⟩
    by_cases htd : t.1 = t.2
    · rw [eq_of_mem_U_diag ht htd, Bc_diag]
      exact fun q hq => ⟨x, hx, hq⟩
    · rw [Bc_off htd]
      exact singleton_subset_iff.2 ⟨x, hx, ht⟩
  disj := fun n => disjoint_left.2 fun q ⟨x, hx, h1⟩ ⟨x', hx', h2⟩ => by
    have := Z_of_mem_U h1
    have := Z_of_mem_U h2
    omega
  Up_sep := fun n t ht => by
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      have hy : Z y ≤ n := by
        by_contra h
        exact ht ⟨y, by omega, self_mem_U n y⟩
      refine ⟨0, disjoint_left.2 fun q h1 ⟨x, hx, h2⟩ => ?_⟩
      rw [Bc_diag] at h1
      have := Z_of_mem_U h1
      have := Z_of_mem_U h2
      push_cast at hx
      omega
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 fun ⟨x, hx, h⟩ =>
        ht ⟨x, by push_cast at hx; omega, U_anti (by omega) x h⟩
  Um_sep := fun n t ht => by
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      have hy : -(n : ℤ) ≤ Z y := by
        by_contra h
        exact ht ⟨y, by omega, self_mem_U n y⟩
      refine ⟨0, disjoint_left.2 fun q h1 ⟨x, hx, h2⟩ => ?_⟩
      rw [Bc_diag] at h1
      have := Z_of_mem_U h1
      have := Z_of_mem_U h2
      push_cast at hx
      omega
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 fun ⟨x, hx, h⟩ =>
        ht ⟨x, by push_cast at hx; omega, U_anti (by omega) x h⟩
  eventually := fun s => by
    refine ⟨(Z s.1).natAbs + 1, fun ⟨x, hx, h⟩ => ?_, fun ⟨x, hx, h⟩ => ?_⟩
    · have := Z_of_mem_U h
      have := le_abs_self (Z s.1)
      push_cast at hx
      omega
    · have := Z_of_mem_U h
      have := neg_abs_le (Z s.1)
      push_cast at hx
      omega

/-- The basic neighbourhoods of a diagonal point, for `nd Z`. -/
theorem nd_B_diag (n : ℕ) (x : ℕ → α) : (nd Z).B n (x, x) = U Z n x := Bc_diag n x

/-- Diagonal points in classes below `-n` lie near the lower end. -/
theorem diag_mem_nd_Um {n : ℕ} {x : ℕ → α} (h : Z x < -(n : ℤ)) : (x, x) ∈ (nd Z).Um n :=
  ⟨x, h, self_mem_U n x⟩

/-- Diagonal points in classes above `n` lie near the upper end. -/
theorem diag_mem_nd_Up {n : ℕ} {x : ℕ → α} (h : (n : ℤ) < Z x) : (x, x) ∈ (nd Z).Up n :=
  ⟨x, h, self_mem_U n x⟩

end TopologyByExample.BrandenburgMysior
