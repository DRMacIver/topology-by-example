/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Binary sequences: lexicographic order, cones, tail equivalence and prefix replacement

We work in the Cantor cube `ℕ → Bool`. Two distinct sequences are compared at their first
difference (`LexLt`). The *cone* of `x` at level `j` is the set of sequences agreeing with `x`
below `j` and differing from it at `j`; it is the cylinder of the sequence obtained by flipping
the `j`-th digit of `x`. Two sequences are *tail equivalent* if they agree after shifting each by
some finite amount. Replacing a prefix of length `m` by a prefix of length `n` maps a cylinder
onto a cylinder, preserves the lexicographic order and the tail-equivalence class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

/-- The Cantor cube of binary sequences. -/
abbrev Cantor := ℕ → Bool

/-! ### First differences -/

/-- The first difference is characterised by agreement below it and a difference at it. -/
theorem firstDiff_eq {x y : Cantor} {d : ℕ} (h : ∀ i < d, x i = y i) (hd : x d ≠ y d) :
    firstDiff x y = d := by
  have hne : x ≠ y := fun e ↦ hd (e ▸ rfl)
  refine le_antisymm ?_ ?_
  · by_contra! hlt
    exact hd (apply_eq_of_lt_firstDiff hlt)
  · by_contra! hlt
    exact apply_firstDiff_ne hne (h _ hlt)

/-- Sequences agreeing below their first difference with a third one. -/
theorem firstDiff_eq_of_mem_cylinder {x y z : Cantor} {k : ℕ} (hx : x ∉ cylinder y k)
    (hz : z ∈ cylinder y k) : firstDiff x z = firstDiff x y := by
  have hne : x ≠ y := fun e ↦ hx (e ▸ self_mem_cylinder _ _)
  have hlt : firstDiff x y < k := by
    by_contra! hle
    exact hx ((mem_cylinder_iff_le_firstDiff hne k).2 hle)
  apply firstDiff_eq
  · intro i hi
    rw [hz i (hi.trans hlt)]
    exact apply_eq_of_lt_firstDiff hi
  · rw [hz _ hlt]
    exact apply_firstDiff_ne hne

/-! ### The lexicographic order -/

/-- `LexLt x y`: at the first index where they differ, `x` has `false` and `y` has `true`. -/
def LexLt (x y : Cantor) : Prop := ∃ n, (∀ i < n, x i = y i) ∧ x n = false ∧ y n = true

open Classical in
/-- The Boolean value of `LexLt`. -/
def lexB (x y : Cantor) : Bool := decide (LexLt x y)

@[simp] theorem lexB_eq_true {x y : Cantor} : lexB x y = true ↔ LexLt x y := by
  simp [lexB]

@[simp] theorem lexB_eq_false {x y : Cantor} : lexB x y = false ↔ ¬ LexLt x y := by
  simp [lexB]

theorem lexB_congr {a b c d : Cantor} (h : LexLt a b ↔ LexLt c d) : lexB a b = lexB c d :=
  Bool.eq_iff_iff.2 (by simpa using h)

theorem lexLt_iff_firstDiff {x y : Cantor} :
    LexLt x y ↔ x ≠ y ∧ x (firstDiff x y) = false := by
  constructor
  · rintro ⟨n, h, hx, hy⟩
    have hd : x n ≠ y n := by rw [hx, hy]; decide
    have he := firstDiff_eq h hd
    exact ⟨fun e ↦ hd (e ▸ rfl), he ▸ hx⟩
  · rintro ⟨hne, hf⟩
    refine ⟨firstDiff x y, fun i hi ↦ apply_eq_of_lt_firstDiff hi, hf, ?_⟩
    have := apply_firstDiff_ne hne
    rw [hf] at this
    simpa using this.symm

theorem lexLt_irrefl (x : Cantor) : ¬ LexLt x x := fun h ↦ (lexLt_iff_firstDiff.1 h).1 rfl

theorem lexLt_asymm {x y : Cantor} (h : LexLt x y) : ¬ LexLt y x := by
  intro h'
  obtain ⟨hne, hf⟩ := lexLt_iff_firstDiff.1 h
  obtain ⟨-, hf'⟩ := lexLt_iff_firstDiff.1 h'
  rw [firstDiff_comm] at hf'
  exact apply_firstDiff_ne hne (hf.trans hf'.symm)

theorem lexLt_trichotomy (x y : Cantor) : x = y ∨ LexLt x y ∨ LexLt y x := by
  by_cases hne : x = y
  · exact Or.inl hne
  · right
    have hd := apply_firstDiff_ne hne
    cases hx : x (firstDiff x y)
    · exact Or.inl (lexLt_iff_firstDiff.2 ⟨hne, hx⟩)
    · right
      refine lexLt_iff_firstDiff.2 ⟨Ne.symm hne, ?_⟩
      rw [firstDiff_comm]
      rw [hx] at hd
      simpa using hd.symm

theorem lexLt_trans {x y z : Cantor} (h₁ : LexLt x y) (h₂ : LexLt y z) : LexLt x z := by
  obtain ⟨m, hm, hxm, hym⟩ := h₁
  obtain ⟨n, hn, hyn, hzn⟩ := h₂
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · exact ⟨m, fun i hi ↦ (hm i hi).trans (hn i (hi.trans hlt)), hxm,
      (hn m hlt).symm.trans hym⟩
  · simp [hym] at hyn
  · exact ⟨n, fun i hi ↦ (hm i (hi.trans hgt)).trans (hn i hi),
      (hm n hgt).trans hyn, hzn⟩

/-- Sequences above a fixed one form an open set. -/
theorem isOpen_lexLt_right (x : Cantor) : IsOpen {y | LexLt x y} := by
  have : {y | LexLt x y} = ⋃ n, ⋃ (_ : x n = false),
      (cylinder x n ∩ {y : Cantor | y n = true}) := by
    ext y
    simp only [LexLt, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_cylinder_iff, exists_prop]
    constructor
    · rintro ⟨n, h, hx, hy⟩
      exact ⟨n, hx, fun i hi ↦ (h i hi).symm, hy⟩
    · rintro ⟨n, hx, h, hy⟩
      exact ⟨n, fun i hi ↦ (h i hi).symm, hx, hy⟩
  rw [this]
  refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
    (isOpen_cylinder (E := fun _ ↦ Bool) x n).inter ?_
  exact (isOpen_discrete ({true} : Set Bool)).preimage
    (continuous_apply (A := fun _ : ℕ ↦ Bool) n)

/-- Sequences below a fixed one form an open set. -/
theorem isOpen_lexLt_left (x : Cantor) : IsOpen {y | LexLt y x} := by
  have : {y | LexLt y x} = ⋃ n, ⋃ (_ : x n = true),
      (cylinder x n ∩ {y : Cantor | y n = false}) := by
    ext y
    simp only [LexLt, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_cylinder_iff, exists_prop]
    constructor
    · rintro ⟨n, h, hy, hx⟩
      exact ⟨n, hx, h, hy⟩
    · rintro ⟨n, hx, h, hy⟩
      exact ⟨n, h, hy, hx⟩
  rw [this]
  refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
    (isOpen_cylinder (E := fun _ ↦ Bool) x n).inter ?_
  exact (isOpen_discrete ({false} : Set Bool)).preimage
    (continuous_apply (A := fun _ : ℕ ↦ Bool) n)

/-- The position of `x` relative to points of a cylinder not containing it is constant. -/
theorem lexLt_congr_right {x y z : Cantor} {k : ℕ} (hx : x ∉ cylinder y k)
    (hz : z ∈ cylinder y k) : LexLt x z ↔ LexLt x y := by
  have hxy : x ≠ y := fun e ↦ hx (e ▸ self_mem_cylinder _ _)
  have hxz : x ≠ z := fun e ↦ hx (e ▸ hz)
  rw [lexLt_iff_firstDiff, lexLt_iff_firstDiff, firstDiff_eq_of_mem_cylinder hx hz]
  simp [hxy, hxz]

/-- The position of `x` relative to points of a cylinder not containing it is constant. -/
theorem lexLt_congr_left {x y z : Cantor} {k : ℕ} (hx : x ∉ cylinder y k)
    (hz : z ∈ cylinder y k) : LexLt z x ↔ LexLt y x := by
  have hxy : x ≠ y := fun e ↦ hx (e ▸ self_mem_cylinder _ _)
  have hxz : x ≠ z := fun e ↦ hx (e ▸ hz)
  rcases lexLt_trichotomy x z with h | h | h
  · exact absurd h hxz
  · have h' := (lexLt_congr_right hx hz).1 h
    exact iff_of_false (lexLt_asymm h) (lexLt_asymm h')
  · rcases lexLt_trichotomy x y with h' | h' | h'
    · exact absurd h' hxy
    · exact absurd ((lexLt_congr_right hx hz).2 h') (lexLt_asymm h)
    · exact iff_of_true h h'

/-! ### Cones -/

/-- The cone of `x` at level `j`: sequences agreeing with `x` below `j` and differing at `j`. -/
def cone (x : Cantor) (j : ℕ) : Set Cantor := {y | (∀ i < j, y i = x i) ∧ y j ≠ x j}

/-- The sequence `x` with its `j`-th digit flipped. -/
def flip (x : Cantor) (j : ℕ) : Cantor := Function.update x j (!x j)

theorem cone_eq_cylinder (x : Cantor) (j : ℕ) : cone x j = cylinder (flip x j) (j + 1) := by
  ext y
  simp only [cone, mem_ofPred_eq, mem_cylinder_iff, flip]
  constructor
  · rintro ⟨h, hj⟩ i hi
    rcases (Nat.lt_succ_iff.1 hi).lt_or_eq with hi | rfl
    · rw [Function.update_of_ne hi.ne, h i hi]
    · rw [Function.update_self]
      cases hx : x i <;> cases hy : y i <;> simp_all
  · intro h
    refine ⟨fun i hi ↦ ?_, ?_⟩
    · rw [h i (hi.trans (Nat.lt_succ_self j)), Function.update_of_ne hi.ne]
    · rw [h j (Nat.lt_succ_self j), Function.update_self]
      cases x j <;> simp

theorem isOpen_cone (x : Cantor) (j : ℕ) : IsOpen (cone x j) := by
  rw [cone_eq_cylinder]
  exact isOpen_cylinder (E := fun _ ↦ Bool) _ _

theorem mem_cone_firstDiff {x y : Cantor} (h : y ≠ x) : y ∈ cone x (firstDiff y x) :=
  ⟨fun _ hi ↦ apply_eq_of_lt_firstDiff hi, apply_firstDiff_ne h⟩

theorem firstDiff_of_mem_cone {x y : Cantor} {j : ℕ} (h : y ∈ cone x j) : firstDiff y x = j :=
  firstDiff_eq h.1 h.2

theorem cone_subset_cylinder {x : Cantor} {j k : ℕ} (h : k ≤ j) : cone x j ⊆ cylinder x k :=
  fun _ hy i hi ↦ hy.1 i (hi.trans_le h)

theorem not_mem_cone_self (x : Cantor) (j : ℕ) : x ∉ cone x j := fun h ↦ h.2 rfl

/-- In the cone at level `j`, being above `x` is decided by the digit `x j`. -/
theorem lexLt_of_mem_cone {x y : Cantor} {j : ℕ} (h : y ∈ cone x j) :
    LexLt x y ↔ x j = false := by
  have hne : x ≠ y := fun e ↦ not_mem_cone_self x j (e ▸ h)
  rw [lexLt_iff_firstDiff, firstDiff_comm, firstDiff_of_mem_cone h]
  simp [hne]

/-- In the cone at level `j`, being below `x` is decided by the digit `x j`. -/
theorem lexLt_of_mem_cone' {x y : Cantor} {j : ℕ} (h : y ∈ cone x j) :
    LexLt y x ↔ x j = true := by
  have hne : y ≠ x := fun e ↦ not_mem_cone_self x j (e ▸ h)
  rw [lexLt_iff_firstDiff, firstDiff_of_mem_cone h]
  have := h.2
  cases hx : x j <;> cases hy : y j <;> simp_all

/-! ### Tail equivalence -/

/-- Two sequences are tail equivalent if they agree after shifting each by a finite amount. -/
def TailEq (x y : Cantor) : Prop := ∃ m n, ∀ k, x (m + k) = y (n + k)

theorem TailEq.refl (x : Cantor) : TailEq x x := ⟨0, 0, fun _ ↦ rfl⟩

theorem TailEq.symm {x y : Cantor} (h : TailEq x y) : TailEq y x := by
  obtain ⟨m, n, h⟩ := h
  exact ⟨n, m, fun k ↦ (h k).symm⟩

theorem TailEq.trans {x y z : Cantor} (h₁ : TailEq x y) (h₂ : TailEq y z) : TailEq x z := by
  obtain ⟨m, n, h₁⟩ := h₁
  obtain ⟨p, q, h₂⟩ := h₂
  refine ⟨m + p, n + q, fun k ↦ ?_⟩
  rw [show m + p + k = m + (p + k) by omega, h₁, show n + (p + k) = p + (n + k) by omega, h₂,
    show q + (n + k) = n + q + k by omega]

/-- A set closed under tail equivalence. -/
def TailSaturated (S : Set Cantor) : Prop := ∀ ⦃x y⦄, TailEq x y → x ∈ S → y ∈ S

/-- The tail-equivalence class of a sequence is countable. -/
theorem countable_tailClass (x : Cantor) : {y | TailEq y x}.Countable := by
  have hcov : {y | TailEq y x} ⊆ ⋃ (m : ℕ) (n : ℕ), range
      (fun p : Fin m → Bool ↦ fun i ↦ if h : i < m then p ⟨i, h⟩ else x (n + (i - m))) := by
    rintro y ⟨m, n, h⟩
    refine mem_iUnion₂.2 ⟨m, n, fun i ↦ y i, funext fun i ↦ ?_⟩
    by_cases hi : i < m
    · simp [hi]
    · simp only [hi, dite_false]
      rw [← h (i - m), show m + (i - m) = i by omega]
  exact (countable_iUnion fun m ↦ countable_iUnion fun n ↦ countable_range _).mono hcov

/-! ### Prefix replacement -/

/-- Replace the first `m` digits (of a point of `cylinder s m`) by the first `n` digits of `t`. -/
def repl (m : ℕ) (t : Cantor) (n : ℕ) (y : Cantor) : Cantor :=
  fun i ↦ if i < n then t i else y (i - n + m)

theorem repl_mem_cylinder (m : ℕ) (t : Cantor) (n : ℕ) (y : Cantor) :
    repl m t n y ∈ cylinder t n := fun i hi ↦ by simp [repl, hi]

theorem repl_repl {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) {y : Cantor}
    (hy : y ∈ cylinder s m) : repl n s m (repl m t n y) = y := by
  funext i
  by_cases hi : i < m
  · simp [repl, hi, hy i hi]
  · simp only [repl, hi, ite_false]
    rw [ite_eq_right_iff.2 (fun h ↦ absurd h (show ¬ (i - m + n < n) by omega))]
    congr 1
    omega

theorem continuous_repl (m : ℕ) (t : Cantor) (n : ℕ) : Continuous (repl m t n) := by
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i < n
  · simp only [repl, hi, ite_true]
    exact continuous_const
  · simp only [repl, hi, ite_false]
    exact continuous_apply _

theorem tailEq_repl (m : ℕ) (t : Cantor) (n : ℕ) (y : Cantor) : TailEq (repl m t n y) y :=
  ⟨n, m, fun k ↦ by simp [repl, add_comm]⟩

theorem repl_injOn {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) :
    InjOn (repl m t n) (cylinder s m) := fun y hy z hz h ↦ by
  rw [← repl_repl t n hy, ← repl_repl t n hz, h]

/-- Prefix replacement preserves the lexicographic order inside a cylinder. -/
theorem lexLt_repl {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) {y z : Cantor}
    (hy : y ∈ cylinder s m) (hz : z ∈ cylinder s m) :
    LexLt (repl m t n y) (repl m t n z) ↔ LexLt y z := by
  constructor
  · rintro ⟨d, h, h1, h2⟩
    have hd : n ≤ d := by
      by_contra! hd
      have h1' : t d = false := by simpa [repl, hd] using h1
      have h2' : t d = true := by simpa [repl, hd] using h2
      rw [h1'] at h2'
      exact absurd h2' (by decide)
    refine ⟨d - n + m, fun i hi ↦ ?_, ?_, ?_⟩
    · by_cases him : i < m
      · rw [hy i him, hz i him]
      · have := h (i - m + n) (by omega)
        simp only [repl, show ¬ (i - m + n < n) by omega, ite_false] at this
        rwa [show i - m + n - n + m = i by omega] at this
    · simpa [repl, show ¬ d < n by omega] using h1
    · simpa [repl, show ¬ d < n by omega] using h2
  · rintro ⟨d, h, h1, h2⟩
    have hd : m ≤ d := by
      by_contra! hd
      rw [hy d hd, hz d hd] at *
      rw [h1] at h2
      exact absurd h2 (by decide)
    refine ⟨d - m + n, fun i hi ↦ ?_, ?_, ?_⟩
    · by_cases hin : i < n
      · simp [repl, hin]
      · simp only [repl, hin, ite_false]
        exact h _ (by omega)
    · simpa [repl, show ¬ d - m + n < n by omega, Nat.sub_add_cancel hd] using h1
    · simpa [repl, show ¬ d - m + n < n by omega, Nat.sub_add_cancel hd] using h2

/-- Prefix replacement maps cylinders inside the source cylinder to cylinders. -/
theorem repl_mem_cylinder_of {m : ℕ} (t : Cantor) (n : ℕ) {y z : Cantor} {k : ℕ}
    (hk : m ≤ k) (hz : z ∈ cylinder y k) :
    repl m t n z ∈ cylinder (repl m t n y) (k - m + n) := by
  intro i hi
  by_cases hin : i < n
  · simp [repl, hin]
  · simp only [repl, hin, ite_false]
    exact hz _ (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
