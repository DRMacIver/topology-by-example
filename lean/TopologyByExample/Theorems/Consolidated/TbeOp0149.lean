/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0149`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0149/Cantor.lean
section _Consolidated_001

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
  simp only [lexB, decide_eq_true_eq]

@[simp] theorem lexB_eq_false {x y : Cantor} : lexB x y = false ↔ ¬ LexLt x y := by
  simp only [lexB, decide_eq_false_iff_not]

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
    simpa only [ne_eq, Bool.not_eq_false] using this.symm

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
      simpa only [ne_eq, Bool.not_eq_true] using hd.symm

theorem lexLt_trans {x y z : Cantor} (h₁ : LexLt x y) (h₂ : LexLt y z) : LexLt x z := by
  obtain ⟨m, hm, hxm, hym⟩ := h₁
  obtain ⟨n, hn, hyn, hzn⟩ := h₂
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · exact ⟨m, fun i hi ↦ (hm i hi).trans (hn i (hi.trans hlt)), hxm,
      (hn m hlt).symm.trans hym⟩
  · simp only [hym, Bool.true_eq_false] at hyn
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
  simp only [ne_eq, hxz, not_false_eq_true, true_and, hxy]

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
  simp only [ne_eq, hne, not_false_eq_true, true_and]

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
    · simp only [hi, ↓reduceDIte]
    · simp only [hi, dite_false]
      rw [← h (i - m), show m + (i - m) = i by omega]
  exact (countable_iUnion fun m ↦ countable_iUnion fun n ↦ countable_range _).mono hcov

/-! ### Prefix replacement -/

/-- Replace the first `m` digits (of a point of `cylinder s m`) by the first `n` digits of `t`. -/
def repl (m : ℕ) (t : Cantor) (n : ℕ) (y : Cantor) : Cantor :=
  fun i ↦ if i < n then t i else y (i - n + m)

theorem repl_mem_cylinder (m : ℕ) (t : Cantor) (n : ℕ) (y : Cantor) :
    repl m t n y ∈ cylinder t n := fun i hi ↦ by simp only [repl, hi, ↓reduceIte]

theorem repl_repl {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) {y : Cantor}
    (hy : y ∈ cylinder s m) : repl n s m (repl m t n y) = y := by
  funext i
  by_cases hi : i < m
  · simp only [repl, hi, ↓reduceIte, hy i hi]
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
      have h1' : t d = false := by simpa only [repl, hd, ↓reduceIte] using h1
      have h2' : t d = true := by simpa only [repl, hd, ↓reduceIte] using h2
      rw [h1'] at h2'
      exact absurd h2' (by decide)
    refine ⟨d - n + m, fun i hi ↦ ?_, ?_, ?_⟩
    · by_cases him : i < m
      · rw [hy i him, hz i him]
      · have := h (i - m + n) (by omega)
        simp only [repl, show ¬ (i - m + n < n) by omega, ite_false] at this
        rwa [show i - m + n - n + m = i by omega] at this
    · simpa only [repl, show ¬d < n by omega, ↓reduceIte] using h1
    · simpa only [repl, show ¬d < n by omega, ↓reduceIte] using h2
  · rintro ⟨d, h, h1, h2⟩
    have hd : m ≤ d := by
      by_contra! hd
      rw [hy d hd, hz d hd] at *
      rw [h1] at h2
      exact absurd h2 (by decide)
    refine ⟨d - m + n, fun i hi ↦ ?_, ?_, ?_⟩
    · by_cases hin : i < n
      · simp only [repl, hin, ↓reduceIte]
      · simp only [repl, hin, ite_false]
        exact h _ (by omega)
    · simpa only [repl, show ¬d - m + n < n by omega, ↓reduceIte, add_tsub_cancel_right,
        Nat.sub_add_cancel hd] using h1
    · simpa only [repl, show ¬d - m + n < n by omega, ↓reduceIte, add_tsub_cancel_right,
        Nat.sub_add_cancel hd] using h2

/-- Prefix replacement maps cylinders inside the source cylinder to cylinders. -/
theorem repl_mem_cylinder_of {m : ℕ} (t : Cantor) (n : ℕ) {y z : Cantor} {k : ℕ}
    (hk : m ≤ k) (hz : z ∈ cylinder y k) :
    repl m t n z ∈ cylinder (repl m t n y) (k - m + n) := by
  intro i hi
  by_cases hin : i < n
  · simp only [repl, hin, ↓reduceIte]
  · simp only [repl, hin, ite_false]
    exact hz _ (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_001

-- Source: TbeOp0149/Gap.lean
section _Consolidated_002

/-!
# A Hausdorff gap and a λ′-set of size ℵ₁

We build Hausdorff's gap: two families `a α, b α` (for `α < ω₁`) of subsets of `ℕ` such that
`a β \ a α` and `b β \ b α` are finite for `β < α`, `a α ∩ b β` is finite for all `α, β`, and no
set `c` almost contains every `a α` while meeting every `b α` in a finite set.

The construction is by recursion on `α`, keeping a reserve of unused natural numbers and
maintaining Hausdorff's condition: for every `α` and `n`, only finitely many `β < α` have
`a α ∩ b β` contained in `{0, …, n - 1}`. This condition is what rules out a separating set.

As remarked by A. W. Miller ("On λ′-sets"), the left side `{a α}` of a Hausdorff gap is a
λ′-set: viewing sets of natural numbers as points of the Cantor space `ℕ → Bool`, every
countable set `C` is a relative `G_δ` in `C ∪ {a α}`. We prove this in the form used here:
for each countable `C` there are countably many closed sets, each disjoint from `C`, covering
every `a α` outside `C` (`TopologyByExample.OpenProblems.Solutions.TbeOp0149.exists_lambdaPrime`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

/-! ### Preliminaries on sets of natural numbers -/

private theorem exists_bound {s : Set ℕ} (hs : s.Finite) : ∃ k, ∀ y ∈ s, y < k :=
  let ⟨M, hM⟩ := hs.bddAbove
  ⟨M + 1, fun _ hy ↦ Nat.lt_succ_of_le (hM hy)⟩

private theorem exists_split {s : Set ℕ} (hs : s.Infinite) :
    ∃ S₁ S₂ S₃ : Set ℕ, S₁ ⊆ s ∧ S₂ ⊆ s ∧ S₃ ⊆ s ∧ S₁.Infinite ∧ S₂.Infinite ∧ S₃.Infinite ∧
      Disjoint S₁ S₂ ∧ Disjoint S₁ S₃ ∧ Disjoint S₂ S₃ := by
  have hs' : (Set.ofPred (· ∈ s)).Infinite := hs
  have hf : StrictMono (Nat.nth (· ∈ s)) := Nat.nth_strictMono hs'
  let S (i : ℕ) : Set ℕ := range fun k ↦ Nat.nth (· ∈ s) (3 * k + i)
  have hsub (i : ℕ) : S i ⊆ s := by
    rintro _ ⟨k, rfl⟩
    exact Nat.nth_mem_of_infinite hs' _
  have hinf (i : ℕ) : (S i).Infinite :=
    infinite_range_of_injective (hf.injective.comp fun a b (h : 3 * a + i = 3 * b + i) ↦ by omega)
  have hdisj (i j : ℕ) (hij : i < j) (hj : j < 3) : Disjoint (S i) (S j) := by
    rw [disjoint_left]
    rintro _ ⟨k, rfl⟩ ⟨k', h⟩
    have := hf.injective h
    omega
  exact ⟨S 0, S 1, S 2, hsub 0, hsub 1, hsub 2, hinf 0, hinf 1, hinf 2,
    hdisj 0 1 (by norm_num) (by norm_num), hdisj 0 2 (by norm_num) (by norm_num),
    hdisj 1 2 (by norm_num) (by norm_num)⟩

/-! ### The recursion step -/

/-- The conditions for a pair `a, b` to extend the towers `A, B` below `α`. -/
private structure Ext (A B : OmegaOne → Set ℕ) (α : OmegaOne) (a b : Set ℕ) : Prop where
  sub_a : ∀ β < α, (A β \ a).Finite
  sub_b : ∀ β < α, (B β \ b).Finite
  strict_a : ∀ β < α, (a \ A β).Infinite
  strict_b : ∀ β < α, (b \ B β).Infinite
  inf_a : a.Infinite
  inf_b : b.Infinite
  disj : Disjoint a b
  reserve : (a ∪ b)ᶜ.Infinite
  gap : ∀ n, {β | β < α ∧ a ∩ B β ⊆ Iio n}.Finite

/-- The towers `A, B` satisfy the extension conditions at every stage below `α`. -/
private def Good (A B : OmegaOne → Set ℕ) (α : OmegaOne) : Prop :=
  ∀ γ < α, Ext A B γ (A γ) (B γ)

private theorem Ext.congr {A B A' B' : OmegaOne → Set ℕ} {α : OmegaOne} {a b : Set ℕ}
    (hA : ∀ β < α, A' β = A β) (hB : ∀ β < α, B' β = B β) (h : Ext A B α a b) :
    Ext A' B' α a b where
  sub_a β hβ := by rw [hA β hβ]; exact h.sub_a β hβ
  sub_b β hβ := by rw [hB β hβ]; exact h.sub_b β hβ
  strict_a β hβ := by rw [hA β hβ]; exact h.strict_a β hβ
  strict_b β hβ := by rw [hB β hβ]; exact h.strict_b β hβ
  inf_a := h.inf_a
  inf_b := h.inf_b
  disj := h.disj
  reserve := h.reserve
  gap n := (h.gap n).subset fun β ⟨hβ, h'⟩ ↦ ⟨hβ, by rwa [hB β hβ] at h'⟩

section Step

variable {A B : OmegaOne → Set ℕ} {α : OmegaOne}

private theorem Good.sub_a (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    (A β \ A γ).Finite := by
  rcases hβγ.eq_or_lt with rfl | hlt
  · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
  · exact (h γ hγ).sub_a β hlt

private theorem Good.sub_b (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    (B β \ B γ).Finite := by
  rcases hβγ.eq_or_lt with rfl | hlt
  · simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]
  · exact (h γ hγ).sub_b β hlt

private theorem Good.cross (h : Good A B α) {β γ : OmegaOne} (hβ : β < α) (hγ : γ < α) :
    (A β ∩ B γ).Finite := by
  rcases le_total β γ with hle | hle
  · exact (h.sub_a hle hγ).subset fun y hy ↦
      ⟨hy.1, fun hy' ↦ disjoint_left.1 (h γ hγ).disj hy' hy.2⟩
  · exact (h.sub_b hle hβ).subset fun y hy ↦
      ⟨hy.2, fun hy' ↦ disjoint_left.1 (h β hβ).disj hy.1 hy'⟩

private theorem Good.res (h : Good A B α) {β γ : OmegaOne} (hβγ : β ≤ γ) (hγ : γ < α) :
    ((A γ ∪ B γ)ᶜ \ (A β ∪ B β)ᶜ).Finite := by
  refine ((h.sub_a hβγ hγ).union (h.sub_b hβγ hγ)).subset fun y ⟨hy, hy'⟩ ↦ ?_
  rcases not_not.1 hy' with h1 | h1
  · exact Or.inl ⟨h1, fun h2 ↦ hy (Or.inl h2)⟩
  · exact Or.inr ⟨h1, fun h2 ↦ hy (Or.inr h2)⟩

private theorem exists_ext_of_empty (he : ∀ β, ¬β < α) :
    ∃ p : Set ℕ × Set ℕ, Ext A B α p.1 p.2 := by
  obtain ⟨S₁, S₂, S₃, -, -, -, h₁, h₂, h₃, d₁₂, d₁₃, d₂₃⟩ := exists_split infinite_univ
  refine ⟨(S₁, S₂), ⟨fun β hβ ↦ (he β hβ).elim, fun β hβ ↦ (he β hβ).elim,
    fun β hβ ↦ (he β hβ).elim, fun β hβ ↦ (he β hβ).elim, h₁, h₂, d₁₂, h₃.mono ?_,
    fun n ↦ finite_empty.subset fun β hβ ↦ (he β hβ.1).elim⟩⟩
  intro y hy hy'
  rcases hy' with hy' | hy'
  · exact disjoint_left.1 d₁₃ hy' hy
  · exact disjoint_left.1 d₂₃ hy' hy

/-- A monotone sequence cofinal in the predecessors of `α`. -/
private theorem exists_cofinal (hα : ⊥ < α) :
    ∃ γ : ℕ → OmegaOne, (∀ k, γ k < α) ∧ Monotone γ ∧ ∀ β < α, ∃ k, β ≤ γ k := by
  obtain ⟨e, he⟩ := (OmegaOne.countable_Iio α).exists_eq_range ⟨⊥, hα⟩
  refine ⟨fun k ↦ (Finset.range (k + 1)).sup e, fun k ↦ (Finset.sup_lt_iff hα).2 fun j _ ↦ ?_,
    fun i j hij ↦ Finset.sup_mono (Finset.range_subset_range.2 (by omega)), fun β hβ ↦ ?_⟩
  · have : e j ∈ Iio α := he ▸ mem_range_self j
    exact this
  · obtain ⟨k, rfl⟩ : β ∈ range e := he ▸ hβ
    exact ⟨k, Finset.le_sup (f := e) (Finset.self_mem_range_succ k)⟩

private theorem exists_ext (h : Good A B α) : ∃ p : Set ℕ × Set ℕ, Ext A B α p.1 p.2 := by
  by_cases hne : ∀ β, ¬β < α
  · exact exists_ext_of_empty hne
  push Not at hne
  have hα : ⊥ < α := hne.elim fun β hβ ↦ bot_le.trans_lt hβ
  obtain ⟨γ, hγα, hγmono, hcof⟩ := exists_cofinal hα
  -- a pseudo-intersection of the reserves along `γ`
  have ht : ∀ k, ∃ t, k < t ∧ ∀ j ≤ k, t ∈ (A (γ j) ∪ B (γ j))ᶜ := by
    intro k
    have hfin : (⋃ j ∈ Iic k, ((A (γ k) ∪ B (γ k))ᶜ \ (A (γ j) ∪ B (γ j))ᶜ)).Finite :=
      (finite_Iic k).biUnion fun j hj ↦ h.res (hγmono hj) (hγα k)
    obtain ⟨t, ht, hkt⟩ := (((h (γ k) (hγα k)).reserve).sdiff hfin).exists_gt k
    refine ⟨t, hkt, fun j hj ↦ ?_⟩
    by_contra hn
    exact ht.2 (mem_biUnion (x := j) hj ⟨ht.1, hn⟩)
  choose t hkt htr using ht
  obtain ⟨s, hsinf, hsr⟩ : ∃ s : Set ℕ, s.Infinite ∧
      ∀ j, (s \ (A (γ j) ∪ B (γ j))ᶜ).Finite := by
    refine ⟨range t, infinite_of_forall_exists_gt fun k ↦ ⟨t k, mem_range_self k, hkt k⟩,
      fun j ↦ ((finite_Iio j).image t).subset ?_⟩
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    by_contra hkj
    exact hk (htr k j (not_lt.1 hkj))
  have hAs : ∀ β < α, (A β ∩ s).Finite := by
    intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_a hk (hγα k)).union (hsr k)).subset fun y hy ↦ ?_
    by_cases hyA : y ∈ A (γ k)
    · exact Or.inr ⟨hy.2, fun hr' ↦ hr' (Or.inl hyA)⟩
    · exact Or.inl ⟨hy.1, hyA⟩
  have hBs : ∀ β < α, (B β ∩ s).Finite := by
    intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_b hk (hγα k)).union (hsr k)).subset fun y hy ↦ ?_
    by_cases hyB : y ∈ B (γ k)
    · exact Or.inr ⟨hy.2, fun hr' ↦ hr' (Or.inr hyB)⟩
    · exact Or.inl ⟨hy.1, hyB⟩
  obtain ⟨S₁, S₂, S₃, hS₁, hS₂, hS₃, h₁, h₂, h₃, d₁₂, d₁₃, d₂₃⟩ := exists_split hsinf
  -- the cut-off points
  have hm : ∀ k, ∃ m, k ≤ m ∧ ∀ y ∈ A (γ k), (y ∈ s ∨ ∃ j < k, y ∈ B (γ j)) → y < m := by
    intro k
    have hfin : (A (γ k) ∩ s ∪ ⋃ j ∈ Iio k, A (γ k) ∩ B (γ j)).Finite :=
      (hAs _ (hγα k)).union ((finite_Iio k).biUnion fun j _ ↦ h.cross (hγα k) (hγα j))
    obtain ⟨M, hM⟩ := exists_bound hfin
    refine ⟨max k M, le_max_left _ _, fun y hy hy' ↦ (hM y ?_).trans_le (le_max_right _ _)⟩
    rcases hy' with hy' | ⟨j, hj, hy'⟩
    · exact Or.inl ⟨hy, hy'⟩
    · exact Or.inr (mem_biUnion (x := j) hj ⟨hy, hy'⟩)
  choose m hkm hm using hm
  -- the block of each predecessor
  obtain ⟨kk, hkk, hkk'⟩ : ∃ kk : OmegaOne → ℕ, (∀ β < α, β ≤ γ (kk β)) ∧
      ∀ β, ∀ j < kk β, γ j < β :=
    ⟨fun β ↦ sInf {k | β ≤ γ k}, fun β hβ ↦ Nat.sInf_mem (s := {k | β ≤ γ k}) (hcof β hβ),
      fun _ _ hj ↦ not_le.1 (Nat.notMem_of_lt_sInf hj)⟩
  -- the exceptional predecessors
  set Ex : Set OmegaOne := {β | β < α ∧ ∀ k, β < γ k → A (γ k) ∩ B β ⊆ Iio (m k)} with hEx
  have hExfin : ∀ j, (Ex ∩ Iic (γ j)).Finite := by
    intro j
    refine (((h (γ j) (hγα j)).gap (m j)).insert (γ j)).subset ?_
    rintro β ⟨⟨hβ, hβE⟩, hβj⟩
    rcases (show β ≤ γ j from hβj).eq_or_lt with rfl | hlt
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hlt, hβE j hlt⟩
  -- the extra points for the exceptional predecessors
  have hx : ∀ β, ∃ x, β < α → x ∈ B β ∧ kk β < x ∧ x ∉ s ∧ ∀ j < kk β, x ∉ B (γ j) := by
    intro β
    by_cases hβ : β < α
    swap
    · exact ⟨0, fun h' ↦ (hβ h').elim⟩
    have hY : ((B β \ ⋃ j ∈ Iio (kk β), B (γ j)) \ s).Infinite := by
      rcases hk : kk β with _ | k
      · refine ((h β hβ).inf_b.sdiff (hBs β hβ)).mono ?_
        rintro y ⟨hy1, hy2⟩
        exact ⟨⟨hy1, by simp⟩, fun hs ↦ hy2 ⟨hy1, hs⟩⟩
      · have hδ : γ k < β := hkk' β k (by omega)
        have hF : (⋃ j ∈ Iio (k + 1), (B (γ j) \ B (γ k))).Finite :=
          (finite_Iio _).biUnion fun j hj ↦
            h.sub_b (hγmono (Nat.lt_succ_iff.1 hj)) (hγα k)
        refine ((((h β hβ).strict_b _ hδ).sdiff hF).sdiff (hBs β hβ)).mono ?_
        rintro y ⟨⟨⟨hyβ, hyk⟩, hyF⟩, hys⟩
        refine ⟨⟨hyβ, ?_⟩, fun hs ↦ hys ⟨hyβ, hs⟩⟩
        simp only [mem_iUnion, not_exists]
        intro j hj hyj
        exact hyF (mem_biUnion hj ⟨hyj, hyk⟩)
    obtain ⟨x, hxY, hkx⟩ := hY.exists_gt (kk β)
    exact ⟨x, fun _ ↦ ⟨hxY.1.1, hkx, hxY.2, fun j hj hxj ↦ hxY.1.2 (mem_biUnion hj hxj)⟩⟩
  choose x hx using hx
  -- the new sets
  set Base : Set ℕ := (⋃ k, A (γ k) \ Iio (m k)) ∪ x '' Ex with hBase
  have hBase_s : ∀ y ∈ Base, y ∉ s := by
    rintro y (hy | ⟨β, hβ, rfl⟩) hys
    · obtain ⟨k, hyk⟩ := mem_iUnion.1 hy
      exact hyk.2 (hm k y hyk.1 (Or.inl hys))
    · exact (hx β hβ.1).2.2.1 hys
  have hkey : ∀ j, (Base ∩ B (γ j)).Finite := by
    intro j
    refine (((finite_Iic j).biUnion fun k _ ↦ h.cross (hγα k) (hγα j)).union
      ((hExfin j).image x)).subset ?_
    rintro y ⟨hy | ⟨β, hβ, rfl⟩, hyj⟩
    · obtain ⟨k, hyk⟩ := mem_iUnion.1 hy
      by_cases hkj : k ≤ j
      · exact Or.inl (mem_biUnion (x := k) hkj ⟨hyk.1, hyj⟩)
      · exact (hyk.2 (hm k y hyk.1 (Or.inr ⟨j, not_le.1 hkj, hyj⟩))).elim
    · refine Or.inr ⟨β, ⟨hβ, ?_⟩, rfl⟩
      by_cases hkj : kk β ≤ j
      · exact (hkk β hβ.1).trans (hγmono hkj)
      · exact ((hx β hβ.1).2.2.2 j (not_le.1 hkj) hyj).elim
  have ha'B : ∀ β < α, ((Base ∪ S₁) ∩ B β).Finite := by
    intro β hβ
    obtain ⟨j, hj⟩ := hcof β hβ
    refine (((h.sub_b hj (hγα j)).union (hkey j)).union (hBs _ (hγα j))).subset ?_
    rintro y ⟨hy, hyβ⟩
    by_cases hyj : y ∈ B (γ j)
    · rcases hy with hy | hy
      · exact Or.inl (Or.inr ⟨hy, hyj⟩)
      · exact Or.inr ⟨hyj, hS₁ hy⟩
    · exact Or.inl (Or.inl ⟨hyβ, hyj⟩)
  refine ⟨(Base ∪ S₁, ((⋃ k, B (γ k)) \ (Base ∪ s)) ∪ S₂), ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine ((h.sub_a hk (hγα k)).union (finite_Iio (m k))).subset ?_
    rintro y ⟨hyβ, hy⟩
    by_cases hyk : y ∈ A (γ k)
    · exact Or.inr (show y < m k from not_le.1 fun hle ↦
        hy (Or.inl (Or.inl (mem_iUnion.2 ⟨k, hyk, not_lt.2 hle⟩))))
    · exact Or.inl ⟨hyβ, hyk⟩
  · intro β hβ
    obtain ⟨k, hk⟩ := hcof β hβ
    refine (((h.sub_b hk (hγα k)).union (ha'B β hβ)).union (hBs β hβ)).subset ?_
    rintro y ⟨hyβ, hy⟩
    by_cases hyk : y ∈ B (γ k)
    · by_cases hyB : y ∈ Base
      · exact Or.inl (Or.inr ⟨Or.inl hyB, hyβ⟩)
      · by_cases hys : y ∈ s
        · exact Or.inr ⟨hyβ, hys⟩
        · exact (hy (Or.inl ⟨mem_iUnion.2 ⟨k, hyk⟩, fun h' ↦ h'.elim hyB hys⟩)).elim
    · exact Or.inl (Or.inl ⟨hyβ, hyk⟩)
  · intro β hβ
    refine (h₁.sdiff (hAs β hβ)).mono ?_
    rintro y ⟨hy1, hy2⟩
    exact ⟨Or.inr hy1, fun hA ↦ hy2 ⟨hA, hS₁ hy1⟩⟩
  · intro β hβ
    refine (h₂.sdiff (hBs β hβ)).mono ?_
    rintro y ⟨hy1, hy2⟩
    exact ⟨Or.inr hy1, fun hB ↦ hy2 ⟨hB, hS₂ hy1⟩⟩
  · exact h₁.mono subset_union_right
  · exact h₂.mono subset_union_right
  · rw [disjoint_left]
    rintro y (hy | hy) (⟨-, hy'⟩ | hy')
    · exact hy' (Or.inl hy)
    · exact hBase_s y hy (hS₂ hy')
    · exact hy' (Or.inr (hS₁ hy))
    · exact disjoint_left.1 d₁₂ hy hy'
  · refine h₃.mono fun y hy ↦ ?_
    rintro ((hyB | hy1) | (⟨-, hy'⟩ | hy2))
    · exact hBase_s y hyB (hS₃ hy)
    · exact disjoint_left.1 d₁₃ hy1 hy
    · exact hy' (Or.inr (hS₃ hy))
    · exact disjoint_left.1 d₂₃ hy2 hy
  · intro n
    refine (((finite_Iio n).biUnion fun k _ ↦ (h (γ k) (hγα k)).gap n).union
      (hExfin n)).subset ?_
    rintro β ⟨hβ, hbad⟩
    by_cases hE : β ∈ Ex
    · have h1 : x β < n := hbad ⟨Or.inl (Or.inr ⟨β, hE, rfl⟩), (hx β hβ).1⟩
      have h2 := (hx β hβ).2.1
      exact Or.inr ⟨hE, (hkk β hβ).trans (hγmono (by omega))⟩
    · obtain ⟨k, hβk, hsub⟩ : ∃ k, β < γ k ∧ ¬A (γ k) ∩ B β ⊆ Iio (m k) := by
        by_contra hc
        push Not at hc
        exact hE ⟨hβ, hc⟩
      obtain ⟨y, hy, hym⟩ := not_subset.1 hsub
      have hyn : y < n := hbad ⟨Or.inl (Or.inl (mem_iUnion.2 ⟨k, hy.1, hym⟩)), hy.2⟩
      have hmy : m k ≤ y := not_lt.1 hym
      have hk := hkm k
      refine Or.inl (mem_biUnion (x := k) (show k < n by omega) ⟨hβk, fun z hz ↦ ?_⟩)
      by_cases hzm : z < m k
      · exact show z < n by omega
      · exact hbad ⟨Or.inl (Or.inl (mem_iUnion.2 ⟨k, hz.1, hzm⟩)), hz.2⟩

end Step

/-! ### The recursion -/

open Classical in
/-- One step of the recursion: extend the towers built so far, provided they are good. -/
private def step (α : OmegaOne) (prev : ∀ β, β < α → Set ℕ × Set ℕ) : Set ℕ × Set ℕ :=
  if h : Good (fun β ↦ if h : β < α then (prev β h).1 else ∅)
      (fun β ↦ if h : β < α then (prev β h).2 else ∅) α then (exists_ext h).choose
  else (∅, ∅)

/-- The pairs `(a α, b α)` of the gap, by recursion on `α`. -/
private def pair : OmegaOne → Set ℕ × Set ℕ := wellFounded_lt.fix step

/-- The left side `a α` of the gap. -/
private def gapA (α : OmegaOne) : Set ℕ := (pair α).1

/-- The right side `b α` of the gap. -/
private def gapB (α : OmegaOne) : Set ℕ := (pair α).2

private theorem good (α : OmegaOne) : Ext gapA gapB α (gapA α) (gapB α) := by
  refine WellFoundedLT.induction (motive := fun α ↦ Ext gapA gapB α (gapA α) (gapB α)) α
    fun α ih ↦ ?_
  have hA : ∀ β < α, gapA β = (fun β ↦ if h : β < α then (pair β).1 else ∅) β :=
    fun β hβ ↦ by simp only [gapA, hβ, ↓reduceDIte]
  have hB : ∀ β < α, gapB β = (fun β ↦ if h : β < α then (pair β).2 else ∅) β :=
    fun β hβ ↦ by simp only [gapB, hβ, ↓reduceDIte]
  have hG : Good (fun β ↦ if h : β < α then (pair β).1 else ∅)
      (fun β ↦ if h : β < α then (pair β).2 else ∅) α := by
    intro γ hγ
    change Ext _ _ γ (if h : γ < α then (pair γ).1 else ∅) (if h : γ < α then (pair γ).2 else ∅)
    rw [dite_eq_left hγ, dite_eq_left hγ]
    exact (ih γ hγ).congr (fun β hβ ↦ (hA β (hβ.trans hγ)).symm)
      (fun β hβ ↦ (hB β (hβ.trans hγ)).symm)
  have hp : pair α = (exists_ext hG).choose := by
    have he : pair α = step α (fun β _ ↦ pair β) := WellFounded.fix_eq _ _ _
    rw [he]
    exact dite_eq_left hG
  have := (exists_ext hG).choose_spec
  rw [← hp] at this
  exact this.congr hA hB

private theorem good_lt (α : OmegaOne) : Good gapA gapB α := fun γ _ ↦ good γ

private theorem gapA_sub {β γ : OmegaOne} (h : β ≤ γ) : (gapA β \ gapA γ).Finite :=
  let ⟨_, hα⟩ := exists_gt γ
  (good_lt _).sub_a h hα

private theorem gapB_sub {β γ : OmegaOne} (h : β ≤ γ) : (gapB β \ gapB γ).Finite :=
  let ⟨_, hα⟩ := exists_gt γ
  (good_lt _).sub_b h hα

private theorem gapA_cross (β γ : OmegaOne) : (gapA β ∩ gapB γ).Finite :=
  let ⟨_, hα⟩ := exists_gt (max β γ)
  (good_lt _).cross ((le_max_left _ _).trans_lt hα) ((le_max_right _ _).trans_lt hα)

/-! ### The gap property -/

/-- No set separates the two sides of the gap. -/
private theorem not_separated (c : Set ℕ) :
    ¬∀ α, (gapA α \ c).Finite ∧ (c ∩ gapB α).Finite := by
  intro hc
  have hn : ∀ α, ∃ n, (∀ y ∈ gapA α, n ≤ y → y ∈ c) ∧ ∀ y ∈ c ∩ gapB α, y < n := by
    intro α
    obtain ⟨M, hM⟩ := exists_bound ((hc α).1.union (hc α).2)
    refine ⟨M, fun y hy hny ↦ ?_, fun y hy ↦ hM y (Or.inr hy)⟩
    by_contra hyc
    exact absurd (hM y (Or.inl ⟨hy, hyc⟩)) (not_lt.2 hny)
  choose n hn₁ hn₂ using hn
  obtain ⟨N, hN⟩ : ∃ N, ¬(n ⁻¹' {N}).Countable := by
    by_contra! hall
    exact not_countable (countable_univ_iff.1 ((countable_iUnion hall).mono
      fun α _ ↦ mem_iUnion.2 ⟨n α, rfl⟩))
  have hNinf : (n ⁻¹' {N}).Infinite := fun hf ↦ hN hf.countable
  set D : Set OmegaOne := range fun i ↦ (hNinf.natEmbedding _ i : OmegaOne)
  have hDinf : D.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp (Function.Embedding.injective _))
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range _ : D.Countable)
  obtain ⟨α, hα, hαδ⟩ : ∃ α ∈ n ⁻¹' {N}, ¬α ≤ δ := by
    by_contra! hall
    exact hN ((OmegaOne.countable_Iic δ).mono fun α hα ↦ hall α hα)
  refine hDinf (((good α).gap N).subset ?_)
  rintro _ ⟨i, rfl⟩
  have hiN : n (hNinf.natEmbedding _ i : OmegaOne) = N := (hNinf.natEmbedding _ i).property
  have hαN : n α = N := hα
  refine ⟨(hδ ⟨i, rfl⟩).trans_lt (not_le.1 hαδ), fun y hy ↦ ?_⟩
  by_contra hyN
  have h1 := hn₁ α y hy.1 (by rw [hαN]; exact not_lt.1 hyN)
  have h2 := hn₂ _ y ⟨h1, hy.2⟩
  rw [hiN] at h2
  exact hyN h2

/-! ### The λ′ property -/

open Classical in
/-- The indicator function of a set of natural numbers, a point of the Cantor space. -/
private def code (s : Set ℕ) : ℕ → Bool := fun n ↦ decide (n ∈ s)

private theorem code_eq_true {s : Set ℕ} {n : ℕ} : code s n = true ↔ n ∈ s := by
  simp only [code, decide_eq_true_eq]

private theorem code_eq_false {s : Set ℕ} {n : ℕ} : code s n = false ↔ n ∉ s := by
  simp only [code, decide_eq_false_iff_not]

private theorem isClosed_cond (T : Set ℕ) (k : ℕ) (v : Bool) :
    IsClosed {x : ℕ → Bool | ∀ m ∈ T, k < m → x m = v} := by
  have : {x : ℕ → Bool | ∀ m ∈ T, k < m → x m = v} = ⋂ m ∈ T, ⋂ (_ : k < m), {x | x m = v} := by
    ext
    simp only [mem_ofPred_eq, mem_iInter]
  rw [this]
  exact isClosed_biInter fun m _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq (continuous_apply m) continuous_const

private theorem exists_closed_family (x : ℕ → Bool) (γ : OmegaOne) (kk : OmegaOne → ℕ)
    (hkk : ∀ α, γ ≤ α → (∀ y ∈ gapA α ∩ gapB γ, y < kk α) ∧ ∀ y ∈ gapA γ \ gapA α, y < kk α)
    (θ : OmegaOne) (hθ : θ ≤ γ)
    (hθx : (gapA θ \ {n | x n = true}).Infinite ∨ ({n | x n = true} ∩ gapB θ).Infinite) :
    ∃ Q : ℕ → Set (ℕ → Bool), (∀ k, IsClosed (Q k)) ∧ (∀ k, x ∉ Q k) ∧
      ∀ α, γ ≤ α → ∀ k, kk α ≤ k → code (gapA α) ∈ Q k := by
  rcases hθx with hd | he
  · obtain ⟨g, hg⟩ := exists_bound (gapA_sub hθ)
    refine ⟨fun k ↦ {y | ∀ m ∈ gapA θ \ {n | x n = true}, max g k < m → y m = true},
      fun k ↦ isClosed_cond _ _ _, fun k hk ↦ ?_, fun α hα k hk ↦ ?_⟩
    · obtain ⟨m, hm, hlt⟩ := hd.exists_gt (max g k)
      exact hm.2 (hk m hm hlt)
    · intro m hm hlt
      have hmγ : m ∈ gapA γ := by
        by_contra hc
        exact absurd (hg m ⟨hm.1, hc⟩) (not_lt.2 ((le_max_left _ _).trans hlt.le))
      rw [code_eq_true]
      by_contra hc
      have := (hkk α hα).2 m ⟨hmγ, hc⟩
      have : k < m := (le_max_right _ _).trans_lt hlt
      omega
  · obtain ⟨g, hg⟩ := exists_bound (gapB_sub hθ)
    refine ⟨fun k ↦ {y | ∀ m ∈ gapB θ, max g k < m → y m = false},
      fun k ↦ isClosed_cond _ _ _, fun k hk ↦ ?_, fun α hα k hk ↦ ?_⟩
    · obtain ⟨m, hm, hlt⟩ := he.exists_gt (max g k)
      have h1 := hk m hm.2 hlt
      have h2 : x m = true := hm.1
      rw [h1] at h2
      exact Bool.false_ne_true h2
    · intro m hm hlt
      have hmγ : m ∈ gapB γ := by
        by_contra hc
        exact absurd (hg m ⟨hm, hc⟩) (not_lt.2 ((le_max_left _ _).trans hlt.le))
      rw [code_eq_false]
      intro hc
      have := (hkk α hα).1 m ⟨hc, hmγ⟩
      have : k < m := (le_max_right _ _).trans_lt hlt
      omega

/-- **A Hausdorff gap gives a λ′-set.** There is an injective family `a α` (`α < ω₁`) of points
of the Cantor space `ℕ → Bool`, each with infinitely many ones and infinitely many zeros, such
that for every countable set `C` of points there are countably many closed sets, each disjoint
from `C`, which together contain every `a α` not in `C`. In particular `C` is a relative `G_δ`
in `C ∪ {a α}`. The points are the indicator functions of the left side of Hausdorff's gap. -/
theorem exists_lambdaPrime :
    ∃ a : OmegaOne → (ℕ → Bool), Function.Injective a ∧
      (∀ α, {n | a α n = true}.Infinite ∧ {n | a α n = false}.Infinite) ∧
      ∀ C : Set (ℕ → Bool), C.Countable →
        ∃ K : ℕ → Set (ℕ → Bool), (∀ j, IsClosed (K j)) ∧ (∀ j, Disjoint (K j) C) ∧
          ∀ α, a α ∉ C → ∃ j, a α ∈ K j := by
  classical
  have hset : ∀ s : Set ℕ, {n | code s n = true} = s := fun s ↦ by ext; simp only [code_eq_true,
      ofPred_mem_eq]
  refine ⟨fun α ↦ code (gapA α), fun β γ hβγ ↦ ?_, fun α ↦ ⟨?_, ?_⟩, fun C hC ↦ ?_⟩
  · have h : gapA β = gapA γ := by rw [← hset (gapA β), ← hset (gapA γ)]; simp only [hβγ]
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact (good γ).strict_a β hlt (by rw [h]; simp)
    · exact (good β).strict_a γ hlt (by rw [h]; simp)
  · rw [hset]
    exact (good α).inf_a
  · refine (good α).inf_b.mono fun n hn ↦ ?_
    exact code_eq_false.2 fun ha ↦ disjoint_left.1 (good α).disj ha hn
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, fun _ ↦ disjoint_empty _,
      fun _ _ ↦ ⟨0, mem_univ _⟩⟩
  obtain ⟨c, rfl⟩ := hC.exists_eq_range hne
  have hθ : ∀ i, ∃ θ, (gapA θ \ {n | c i n = true}).Infinite ∨
      ({n | c i n = true} ∩ gapB θ).Infinite := by
    intro i
    by_contra! hall
    exact not_separated {n | c i n = true} fun α ↦
      ⟨(hall α).1, (hall α).2⟩
  choose θ hθ using hθ
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range θ)
  have hkk : ∀ α, ∃ k, γ ≤ α →
      (∀ y ∈ gapA α ∩ gapB γ, y < k) ∧ ∀ y ∈ gapA γ \ gapA α, y < k := by
    intro α
    by_cases hα : γ ≤ α
    · obtain ⟨k, hk⟩ := exists_bound ((gapA_cross α γ).union (gapA_sub hα))
      exact ⟨k, fun _ ↦ ⟨fun y hy ↦ hk y (Or.inl hy), fun y hy ↦ hk y (Or.inr hy)⟩⟩
    · exact ⟨0, fun h ↦ (hα h).elim⟩
  choose kk hkk using hkk
  choose Q hQc hQx hQa using fun i ↦
    exists_closed_family (c i) γ kk hkk (θ i) (hγ ⟨i, rfl⟩) (hθ i)
  obtain ⟨f, hf⟩ := ((OmegaOne.countable_Iio γ).insert ⊥).exists_eq_range (insert_nonempty _ _)
  let S : ℕ → Set (ℕ → Bool) := fun j ↦
    if code (gapA (f j)) ∈ range c then ∅ else {code (gapA (f j))}
  refine ⟨fun j ↦ (⋂ i, Q i j) ∪ S j, fun j ↦ ?_, fun j ↦ ?_, fun α hα ↦ ?_⟩
  · refine (isClosed_iInter fun i ↦ hQc i j).union ?_
    simp only [S]
    split_ifs
    exacts [isClosed_empty, isClosed_singleton]
  · rw [disjoint_union_left]
    refine ⟨disjoint_left.2 ?_, ?_⟩
    · rintro y hy ⟨i, rfl⟩
      exact hQx i j (mem_iInter.1 hy i)
    · simp only [S]
      split_ifs with hm
      · exact empty_disjoint _
      · exact disjoint_singleton_left.2 hm
  · by_cases hγα : γ ≤ α
    · exact ⟨kk α, Or.inl (mem_iInter.2 fun i ↦ hQa i α hγα (kk α) le_rfl)⟩
    · obtain ⟨j, hj⟩ : α ∈ range f := hf ▸ mem_insert_of_mem _ (not_le.1 hγα)
      refine ⟨j, Or.inr ?_⟩
      simp only [S, hj, hα, ↓reduceIte]
      exact mem_singleton _

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_002

-- Source: TbeOp0149/Space.lean
section _Consolidated_003

/-!
# The double arrow space over a set of binary sequences

For `Y ⊆ ℕ → Bool` we split every point of `Y` of the Cantor cube into a left and a right copy.
Concretely, a point of `Space Y` is an assignment of a bit to each digit `i : ℕ` (these bits form
the *base* point `x` of the Cantor cube) and to each `v ∈ Y` (its *coordinate* at `v`), such that
the coordinate at `v` records whether `v` lies lexicographically below `x`; only at `v = x` is
the coordinate free, and it says whether the point is the right copy of `x`. This is a closed
subset of a compact Hausdorff cube, hence a compact Hausdorff space. It is our coordinate model of
the double arrow space `A(Y)` of Hernández-Gutiérrez, Hrušák and van Mill; the order topology is
never used.

The sets `N p k` (agree with the base of `p` below `k`, and lie on the same side of the base of `p`
when that base is in `Y`) form a neighbourhood base of clopen sets at `p`; away from `p`, `N p k`
is the disjoint union of cones of the base of `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable (Y : Set Cantor)

/-- The coordinates of the double arrow space: digits and points of `Y`. -/
abbrev Coord := ℕ ⊕ Y

/-- The base point of an assignment of bits to coordinates. -/
def baseOf (p : Coord Y → Bool) : Cantor := fun i ↦ p (.inl i)

/-- The admissible assignments: the coordinate at `v` records the position of `v`. -/
def IsPt (p : Coord Y → Bool) : Prop :=
  ∀ v : Y, (LexLt v.val (baseOf Y p) → p (.inr v) = true) ∧
    (LexLt (baseOf Y p) v.val → p (.inr v) = false)

/-- The double arrow space over `Y`. -/
abbrev Space := {p : Coord Y → Bool // IsPt Y p}

theorem continuous_baseOf : Continuous (baseOf Y) :=
  continuous_pi fun i ↦ continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inl i)

theorem isClosed_isPt : IsClosed {p : Coord Y → Bool | IsPt Y p} := by
  have : {p : Coord Y → Bool | IsPt Y p} = ⋂ v : Y,
      (({p | LexLt v.val (baseOf Y p)}ᶜ ∪ {p | p (.inr v) = true}) ∩
        ({p | LexLt (baseOf Y p) v.val}ᶜ ∪ {p | p (.inr v) = false})) := by
    ext p
    simp only [IsPt, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, mem_compl_iff,
      imp_iff_not_or]
  rw [this]
  refine isClosed_iInter fun v ↦ (IsClosed.union ?_ ?_).inter (IsClosed.union ?_ ?_)
  · exact ((isOpen_lexLt_right v.val).preimage (continuous_baseOf Y)).isClosed_compl
  · exact (isClosed_discrete ({true} : Set Bool)).preimage
      (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v))
  · exact ((isOpen_lexLt_left v.val).preimage (continuous_baseOf Y)).isClosed_compl
  · exact (isClosed_discrete ({false} : Set Bool)).preimage
      (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v))

instance : CompactSpace (Space Y) :=
  isCompact_iff_compactSpace.mp (isClosed_isPt Y).isCompact

variable {Y}

/-- The base point in the Cantor cube. -/
def base (p : Space Y) : Cantor := baseOf Y p.val

/-- The coordinate at a point of `Y`. -/
def coord (p : Space Y) (v : Y) : Bool := p.val (.inr v)

theorem continuous_base : Continuous (base (Y := Y)) :=
  (continuous_baseOf Y).comp continuous_subtypeVal

theorem continuous_coord (v : Y) : Continuous fun p : Space Y ↦ coord p v :=
  (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v)).comp continuous_subtypeVal

/-- Away from the base, a coordinate records the lexicographic position. -/
theorem coord_eq {p : Space Y} {v : Y} (hv : v.val ≠ base p) :
    coord p v = lexB v.val (base p) := by
  rcases lexLt_trichotomy v.val (base p) with h | h | h
  · exact absurd h hv
  · rw [(lexB_eq_true).2 h]
    exact (p.property v).1 h
  · rw [(lexB_eq_false).2 (lexLt_asymm h)]
    exact (p.property v).2 h

/-- Points with the same base and the same coordinate at the base are equal. -/
theorem ext_of {p q : Space Y} (hb : base p = base q)
    (hc : ∀ h : base p ∈ Y, coord p ⟨_, h⟩ = coord q ⟨_, h⟩) : p = q := by
  apply Subtype.ext
  funext c
  rcases c with i | v
  · exact congrFun hb i
  · by_cases hv : v.val = base p
    · have := hc (hv ▸ v.property)
      have e : (⟨base p, hv ▸ v.property⟩ : Y) = v := Subtype.ext hv.symm
      rw [e] at this
      exact this
    · change coord p v = coord q v
      rw [coord_eq hv, coord_eq (hb ▸ hv), hb]

open Classical in
theorem isPt_mk (x : Cantor) (t : Bool) :
    IsPt Y (fun c ↦ match c with
      | .inl i => x i
      | .inr v => if v.val = x then t else lexB v.val x) := by
  intro v
  have hb : baseOf Y (fun c ↦ match c with
      | .inl i => x i
      | .inr v => if v.val = x then t else lexB v.val x) = x := rfl
  rw [hb]
  constructor
  · intro h
    have hne : v.val ≠ x := fun e ↦ lexLt_irrefl x (e ▸ h)
    simp only [hne, ↓reduceIte, lexB_eq_true, h]
  · intro h
    have hne : v.val ≠ x := fun e ↦ lexLt_irrefl x (e ▸ h)
    simp only [hne, ↓reduceIte, lexB_eq_false, lexLt_asymm h, not_false_eq_true]

open Classical in
/-- The point with base `x`; when `x ∈ Y`, `t` says whether it is the right copy. -/
def mk (x : Cantor) (t : Bool) : Space Y :=
  ⟨fun c ↦ match c with
    | .inl i => x i
    | .inr v => if v.val = x then t else lexB v.val x, isPt_mk x t⟩

@[simp] theorem base_mk (x : Cantor) (t : Bool) : base (mk (Y := Y) x t) = x := rfl

theorem coord_congr {p : Space Y} {v w : Y} (h : v.val = w.val) : coord p v = coord p w := by
  rw [Subtype.ext h]

theorem coord_mk_self {x : Cantor} (t : Bool) (h : x ∈ Y) :
    coord (mk (Y := Y) x t) ⟨x, h⟩ = t := by
  simp only [coord, mk, ↓reduceIte]

open Classical in
/-- The side of a point: its coordinate at its own base (`true` if the base is not in `Y`). -/
def side (p : Space Y) : Bool := if h : base p ∈ Y then coord p ⟨_, h⟩ else true

theorem mk_base_side (p : Space Y) : mk (base p) (side p) = p := by
  refine ext_of rfl fun h ↦ ?_
  have h' : base p ∈ Y := h
  change coord (mk (base p) (side p)) ⟨base p, h'⟩ = coord p ⟨base p, h'⟩
  rw [coord_mk_self _ h']
  simp only [side, h', ↓reduceDIte]

theorem mk_eq_mk_of_not_mem {x : Cantor} (h : x ∉ Y) (t t' : Bool) :
    mk (Y := Y) x t = mk x t' :=
  ext_of rfl fun h' ↦ absurd h' h

theorem side_mk {x : Cantor} (t : Bool) (h : x ∈ Y) : side (mk (Y := Y) x t) = t := by
  simp only [side, base_mk, h, ↓reduceDIte, coord_mk_self]

theorem coord_mk_of_eq {x : Cantor} {t : Bool} {v : Y} (h : v.val = x) :
    coord (mk (Y := Y) x t) v = t := by
  simp only [coord, mk, h, ↓reduceIte]

theorem coord_mk_of_ne {x : Cantor} {t : Bool} {v : Y} (h : v.val ≠ x) :
    coord (mk (Y := Y) x t) v = lexB v.val x := by
  simp only [coord, mk, h, ↓reduceIte]

theorem coord_self_eq_side {p : Space Y} {v : Y} (h : v.val = base p) : coord p v = side p := by
  have hp : base p ∈ Y := h ▸ v.property
  simp only [side, hp, dite_true]
  exact coord_congr h

/-! ### The basic clopen neighbourhoods -/

/-- Agree with the base of `p` below `k`, on the same side of it when it is in `Y`. -/
def N (p : Space Y) (k : ℕ) : Set (Space Y) :=
  {q | base q ∈ cylinder (base p) k ∧ ∀ h : base p ∈ Y, coord q ⟨_, h⟩ = coord p ⟨_, h⟩}

theorem mem_N_self (p : Space Y) (k : ℕ) : p ∈ N p k :=
  ⟨self_mem_cylinder _ _, fun _ ↦ rfl⟩

theorem N_anti (p : Space Y) {k k' : ℕ} (h : k ≤ k') : N p k' ⊆ N p k :=
  fun _ hq ↦ ⟨cylinder_anti _ h hq.1, hq.2⟩

theorem isOpen_N (p : Space Y) (k : ℕ) : IsOpen (N p k) := by
  by_cases hp : base p ∈ Y
  · have : N p k = base ⁻¹' cylinder (base p) k ∩
        (fun q : Space Y ↦ coord q ⟨_, hp⟩) ⁻¹' {coord p ⟨_, hp⟩} := by
      ext q
      simp only [N, mem_cylinder_iff, hp, forall_true_left, mem_ofPred_eq, mem_inter_iff,
          mem_preimage, mem_singleton_iff]
    rw [this]
    exact ((isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage continuous_base).inter
      ((isOpen_discrete _).preimage (continuous_coord _))
  · have : N p k = base ⁻¹' cylinder (base p) k := by
      ext q
      simp only [N, mem_cylinder_iff, hp, IsEmpty.forall_iff, and_true, mem_ofPred_eq, mem_preimage]
    rw [this]
    exact (isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage continuous_base

theorem isClosed_N (p : Space Y) (k : ℕ) : IsClosed (N p k) := by
  by_cases hp : base p ∈ Y
  · have : N p k = base ⁻¹' cylinder (base p) k ∩
        (fun q : Space Y ↦ coord q ⟨_, hp⟩) ⁻¹' {coord p ⟨_, hp⟩} := by
      ext q
      simp only [N, mem_cylinder_iff, hp, forall_true_left, mem_ofPred_eq, mem_inter_iff,
          mem_preimage, mem_singleton_iff]
    rw [this]
    refine IsClosed.inter ?_ ((isClosed_discrete _).preimage (continuous_coord _))
    rw [cylinder_eq_pi]
    exact (isClosed_set_pi fun i _ ↦ isClosed_discrete _).preimage continuous_base
  · have : N p k = base ⁻¹' cylinder (base p) k := by
      ext q
      simp only [N, mem_cylinder_iff, hp, IsEmpty.forall_iff, and_true, mem_ofPred_eq, mem_preimage]
    rw [this, cylinder_eq_pi]
    exact (isClosed_set_pi fun i _ ↦ isClosed_discrete _).preimage continuous_base

/-- Coordinates at points outside a cylinder are constant on the cylinder. -/
theorem coord_eq_of_not_mem_cylinder {p q : Space Y} {v : Y} {k : ℕ}
    (hv : v.val ∉ cylinder (base p) k) (hq : base q ∈ cylinder (base p) k) :
    coord q v = coord p v := by
  have h1 : v.val ≠ base p := fun e ↦ hv (e ▸ self_mem_cylinder _ _)
  have h2 : v.val ≠ base q := fun e ↦ hv (e ▸ hq)
  rw [coord_eq h1, coord_eq h2]
  exact lexB_congr (lexLt_congr_right hv hq)

/-- The sets `N p k` form a neighbourhood base at `p`. -/
theorem nhds_basis_N (p : Space Y) : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (N p) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨k, _, hk⟩ ↦ mem_of_superset
    ((isOpen_N p k).mem_nhds (mem_N_self p k)) hk⟩⟩
  rw [nhds_induced, mem_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hIt⟩ := hV
  let f : Coord Y → ℕ := fun c ↦ match c with
    | .inl i => i + 1
    | .inr v => firstDiff v.val (base p) + 1
  obtain ⟨K, hK⟩ := (hI.image f).bddAbove
  refine ⟨K, trivial, fun q hq ↦ hVU (hIt fun c hc ↦ ?_)⟩
  have hfc : f c ≤ K := hK (mem_image_of_mem f hc)
  have hpc : p.val c ∈ t c := by
    have := ht c
    rw [nhds_discrete, Filter.mem_pure] at this
    exact this
  suffices q.val c = p.val c by rw [this]; exact hpc
  rcases c with i | v
  · exact hq.1 i (by simpa [f] using hfc)
  · by_cases hv : v.val = base p
    · have e : (⟨base p, hv ▸ v.property⟩ : Y) = v := Subtype.ext hv.symm
      have := hq.2 (hv ▸ v.property)
      rw [e] at this
      exact this
    · have hlt : firstDiff v.val (base p) < K := by simpa [f] using hfc
      have hnot : v.val ∉ cylinder (base p) K := fun hm ↦
        absurd ((mem_cylinder_iff_le_firstDiff hv K).1 hm) (not_le.2 hlt)
      exact coord_eq_of_not_mem_cylinder hnot hq.1

/-- A continuity criterion in terms of the basic neighbourhoods. -/
theorem continuousAt_of_N {f : Space Y → Space Y} {p : Space Y}
    (h : ∀ k, ∃ k', ∀ q ∈ N p k', f q ∈ N (f p) k) : ContinuousAt f p := by
  refine ((nhds_basis_N p).tendsto_iff (nhds_basis_N (f p))).2 fun k _ ↦ ?_
  obtain ⟨k', hk'⟩ := h k
  exact ⟨k', trivial, hk'⟩

/-! ### Cones -/

/-- The indices of the cones making up `N p k` away from `p`. -/
def J (p : Space Y) (k : ℕ) : Set ℕ :=
  {j | k ≤ j ∧ ∀ h : base p ∈ Y, base p j = !coord p ⟨_, h⟩}

/-- The points of the space lying over a cone of the base of `p`. -/
def coneSet (p : Space Y) (j : ℕ) : Set (Space Y) := {q | base q ∈ cone (base p) j}

theorem isOpen_coneSet (p : Space Y) (j : ℕ) : IsOpen (coneSet p j) :=
  (isOpen_cone _ _).preimage continuous_base

theorem coord_base_of_mem_coneSet {p q : Space Y} {j : ℕ} (hq : q ∈ coneSet p j)
    (h : base p ∈ Y) : coord q ⟨_, h⟩ = !base p j := by
  have hne : base p ≠ base q := by
    intro e
    have h' : base q ∈ cone (base p) j := hq
    rw [← e] at h'
    exact not_mem_cone_self _ _ h'
  rw [coord_eq hne]
  have := lexLt_of_mem_cone hq
  cases hb : base p j
  · exact lexB_eq_true.2 (this.2 hb)
  · exact lexB_eq_false.2 fun h ↦ absurd (this.1 h) (by simp [hb])

theorem coneSet_subset_N {p : Space Y} {k j : ℕ} (hj : j ∈ J p k) : coneSet p j ⊆ N p k := by
  intro q hq
  refine ⟨cone_subset_cylinder hj.1 hq, fun h ↦ ?_⟩
  rw [coord_base_of_mem_coneSet hq h, hj.2 h, Bool.not_not]

/-- Away from `p`, the set `N p k` is the union of the cones indexed by `J p k`. -/
theorem mem_N_iff {p q : Space Y} {k : ℕ} :
    q ∈ N p k ↔ q = p ∨ ∃ j ∈ J p k, q ∈ coneSet p j := by
  constructor
  · intro hq
    by_cases hb : base q = base p
    · exact Or.inl (ext_of hb fun h ↦
        (coord_congr hb).trans ((hq.2 (hb ▸ h)).trans (coord_congr hb.symm)))
    · right
      refine ⟨firstDiff (base q) (base p), ⟨?_, fun h ↦ ?_⟩, mem_cone_firstDiff hb⟩
      · exact (mem_cylinder_iff_le_firstDiff hb k).1 hq.1
      · have := hq.2 h
        rw [coord_base_of_mem_coneSet (mem_cone_firstDiff hb) h] at this
        rw [← this, Bool.not_not]
  · rintro (rfl | ⟨j, hj, hq⟩)
    · exact mem_N_self _ _
    · exact coneSet_subset_N hj hq

/-- Sequences in `Y` take each value infinitely often. -/
def NoEventuallyConst (Y : Set Cantor) : Prop := ∀ x ∈ Y, ∀ b : Bool, ∀ n, ∃ i, n ≤ i ∧ x i = b

theorem J_infinite (hY : NoEventuallyConst Y) (p : Space Y) (k : ℕ) : (J p k).Infinite := by
  refine Set.infinite_of_forall_exists_gt fun n ↦ ?_
  by_cases h : base p ∈ Y
  · obtain ⟨i, hi, hb⟩ := hY _ h (!coord p ⟨_, h⟩) (max k (n + 1))
    exact ⟨i, ⟨le_of_max_le_left hi, fun _ ↦ hb⟩, by omega⟩
  · exact ⟨max k (n + 1), ⟨le_max_left _ _, fun h' ↦ absurd h' h⟩, by omega⟩

/-- Every neighbourhood of a point contains a cone set. -/
theorem exists_coneSet_subset (hY : NoEventuallyConst Y) {U : Set (Space Y)} {p : Space Y}
    (hU : U ∈ 𝓝 p) : ∃ q j, coneSet q j ⊆ U := by
  obtain ⟨k, -, hk⟩ := (nhds_basis_N p).mem_iff.1 hU
  obtain ⟨j, hj⟩ := (J_infinite hY p k).nonempty
  exact ⟨p, j, (coneSet_subset_N hj).trans hk⟩

/-- Every point of the Cantor cube is a base. -/
theorem mem_coneSet_mk {p : Space Y} {j : ℕ} {x : Cantor} (hx : x ∈ cone (base p) j)
    (t : Bool) : mk x t ∈ coneSet p j := hx

/-- A set of sequences meeting every cone lifts to a dense set. -/
theorem dense_image_mk (hY : NoEventuallyConst Y) {T : Set Cantor}
    (hT : ∀ x j, (T ∩ cone x j).Nonempty) (t : Bool) :
    Dense ((fun x ↦ mk (Y := Y) x t) '' T) := by
  refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_
  obtain ⟨q, j, hqj⟩ := exists_coneSet_subset hY (hU.mem_nhds hp)
  obtain ⟨x, hxT, hx⟩ := hT (base q) j
  exact ⟨mk x t, hqj hx, x, hxT, rfl⟩

/-! ### The coordinate lemma -/

/-- If some point over `v` lies outside `N p k`, the coordinate at `v` is constant on it. -/
theorem coord_const {p : Space Y} {k : ℕ} {v : Y} (hv : ∃ r, base r = v.val ∧ r ∉ N p k)
    {q : Space Y} (hq : q ∈ N p k) : coord q v = coord p v := by
  by_cases hc : v.val ∈ cylinder (base p) k
  · by_cases he : v.val = base p
    · have e : (⟨base p, he ▸ v.property⟩ : Y) = v := Subtype.ext he.symm
      have := hq.2 (he ▸ v.property)
      rw [e] at this
      exact this
    · obtain ⟨r, hr, hrN⟩ := hv
      have hpY : base p ∈ Y := by
        by_contra hpY
        exact hrN ⟨hr ▸ hc, fun h ↦ absurd h hpY⟩
      have hrc : coord r ⟨_, hpY⟩ ≠ coord p ⟨_, hpY⟩ := fun e ↦ hrN ⟨hr ▸ hc, fun _ ↦ e⟩
      have hrv : base p ≠ base r := fun e ↦ he (hr ▸ e.symm)
      rw [coord_eq hrv, hr] at hrc
      rw [coord_eq he]
      -- `t` is the side of `p`; `v` lies on the other side.
      by_cases hqb : base q = base p
      · have hv' : v.val ≠ base q := hqb ▸ he
        rw [coord_eq hv', hqb]
      · have hqc := hq.2 hpY
        rw [coord_eq (Ne.symm hqb)] at hqc
        have hv' : v.val ≠ base q := by
          intro e
          rw [← e] at hqc
          exact hrc hqc
        rw [coord_eq hv']
        rcases lexLt_trichotomy v.val (base p) with h1 | h1 | h1
        · exact absurd h1 he
        · -- `v` below `base p`, so `p` is a right copy, and so is `q`
          have hb : lexB (base p) v.val = false := lexB_eq_false.2 (lexLt_asymm h1)
          have : coord p ⟨_, hpY⟩ = true := by
            rw [hb] at hrc
            simpa only [ne_eq, Bool.not_eq_false] using hrc.symm
          rw [this] at hqc
          have hq1 : LexLt (base p) (base q) := lexB_eq_true.1 hqc
          rw [lexB_eq_true.2 h1, lexB_eq_true.2 (lexLt_trans h1 hq1)]
        · have hb : lexB (base p) v.val = true := lexB_eq_true.2 h1
          have : coord p ⟨_, hpY⟩ = false := by
            rw [hb] at hrc
            simpa only [ne_eq, Bool.not_eq_true] using hrc.symm
          rw [this] at hqc
          have hq1 : ¬ LexLt (base p) (base q) := lexB_eq_false.1 hqc
          rcases lexLt_trichotomy (base q) (base p) with h2 | h2 | h2
          · exact absurd h2 hqb
          · rw [lexB_eq_false.2 (lexLt_asymm h1),
              lexB_eq_false.2 (lexLt_asymm (lexLt_trans h2 h1))]
          · exact absurd h2 hq1
  · exact coord_eq_of_not_mem_cylinder hc hq.1

/-- The coordinate lemma for two points. -/
theorem coord_const₂ {p : Space Y} {k : ℕ} {v : Y} (hv : ∃ r, base r = v.val ∧ r ∉ N p k)
    {q q' : Space Y} (hq : q ∈ N p k) (hq' : q' ∈ N p k) : coord q v = coord q' v :=
  (coord_const hv hq).trans (coord_const hv hq').symm

/-! ### Separability and non-metrizability -/

/-- The sequences that are eventually `false`. -/
def evZero : Set Cantor := {x | TailEq x fun _ ↦ false}

theorem evZero_meets_cone (x : Cantor) (j : ℕ) : (evZero ∩ cone x j).Nonempty := by
  refine ⟨fun i ↦ if i ≤ j then flip x j i else false, ⟨j + 1, j + 1, fun k ↦ ?_⟩, ?_⟩
  · simp only [show ¬ (j + 1 + k ≤ j) by omega, ite_false]
  · rw [cone_eq_cylinder]
    intro i hi
    simp only [Nat.le_of_lt_succ hi, ↓reduceIte]

theorem separableSpace (hY : NoEventuallyConst Y) : SeparableSpace (Space Y) :=
  ⟨⟨_, ((countable_tailClass _).image _), dense_image_mk hY evZero_meets_cone true⟩⟩

/-- A compact second countable space has only countably many clopen sets. -/
theorem countable_clopens (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [SecondCountableTopology X] : {U : Set X | IsClopen U}.Countable := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X
  have hsub : {U : Set X | IsClopen U} ⊆ (fun F : Set (Set X) ↦ ⋃₀ F) ''
      {F | F.Finite ∧ F ⊆ B} := by
    intro U hU
    have hcov : U ⊆ ⋃₀ {b ∈ B | b ⊆ U} := fun x hx ↦ by
      obtain ⟨b, hb, hxb, hbU⟩ := hB.exists_subset_of_mem_open hx hU.isOpen
      exact ⟨b, ⟨hb, hbU⟩, hxb⟩
    obtain ⟨F, hF, hFfin, hUF⟩ := hU.isClosed.isCompact.elim_finite_subcover_image
      (b := {b ∈ B | b ⊆ U}) (c := id) (fun b hb ↦ hB.isOpen hb.1) (by
        intro x hx
        obtain ⟨b, hb, hxb⟩ := hcov hx
        exact mem_iUnion₂.2 ⟨b, hb, hxb⟩)
    refine ⟨F, ⟨hFfin, fun b hb ↦ (hF hb).1⟩, subset_antisymm ?_ ?_⟩
    · exact sUnion_subset fun b hb ↦ (hF hb).2
    · intro x hx
      obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 (hUF hx)
      exact ⟨b, hb, hxb⟩
  exact ((countable_ofPred_finite_subset hBc).image _).mono (by
    intro U hU
    obtain ⟨F, ⟨h1, h2⟩, h3⟩ := hsub hU
    exact ⟨F, ⟨h1, h2⟩, h3⟩)

theorem not_metrizableSpace (hY : ¬ Y.Countable) : ¬ MetrizableSpace (Space Y) := by
  intro hm
  let _ := metrizableSpaceMetric (Space Y)
  have hc := countable_clopens (Space Y)
  let S : Y → Set (Space Y) := fun v ↦ {q | coord q v = true}
  have hS : ∀ v, IsClopen (S v) := fun v ↦
    ⟨(isClosed_discrete ({true} : Set Bool)).preimage (continuous_coord v),
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_coord v)⟩
  have hinj : Function.Injective S := by
    intro v w hvw
    by_contra hne
    have hne' : v.val ≠ w.val := fun e ↦ hne (Subtype.ext e)
    rcases lexLt_trichotomy v.val w.val with h | h | h
    · exact hne' h
    · have h1 : mk (Y := Y) w.val false ∈ S v := by
        change coord _ v = true
        rw [coord_eq (by simpa using hne')]
        exact lexB_eq_true.2 h
      rw [hvw] at h1
      have : coord (mk (Y := Y) w.val false) w = false := coord_mk_self false w.property
      simp only [mem_ofPred_eq, this, Bool.false_eq_true, S] at h1
    · have h1 : mk (Y := Y) v.val false ∈ S w := by
        change coord _ w = true
        rw [coord_eq (by simpa using hne'.symm)]
        exact lexB_eq_true.2 h
      rw [← hvw] at h1
      have : coord (mk (Y := Y) v.val false) v = false := coord_mk_self false v.property
      simp only [mem_ofPred_eq, this, Bool.false_eq_true, S] at h1
  have : (range S).Countable := hc.mono (by rintro _ ⟨v, rfl⟩; exact hS v)
  have := this.to_subtype
  exact hY (countable_coe_iff.1 (Function.Injective.countable (f := rangeFactorization S)
    fun a b h ↦ hinj (congrArg Subtype.val h)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_003

-- Source: TbeOp0149/Fans.lean
section _Consolidated_004

/-!
# Local homeomorphisms of the double arrow space: fans and swaps

Throughout, `Y` is closed under tail equivalence. Replacing a prefix of the base of a point
(keeping its side) maps the part of the space over one cylinder homeomorphically onto the part
over another one. A *fan* is a basic neighbourhood `N p k`: the point `p` together with the
countably many cones indexed by `J p k`, which shrink to `p`. Matching the cones of two fans by
any bijection of their index sets, and the corners with each other, gives a homeomorphism
between the fans. Swapping two disjoint fans in this way is an involutive homeomorphism of the
whole space supported on the two fans; it carries one corner to the other and moves every other
point to a point whose base is tail equivalent to the original base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

/-! ### Prefix replacement on the space -/

/-- Replace a prefix of the base, keeping the side. -/
def R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) : Space Y := mk (repl m t n (base q)) (side q)

@[simp] theorem base_R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) :
    base (R m t n q) = repl m t n (base q) := rfl

theorem repl_mem_iff (hs : TailSaturated Y) (m : ℕ) (t : Cantor) (n : ℕ) (x : Cantor) :
    repl m t n x ∈ Y ↔ x ∈ Y :=
  ⟨fun h ↦ hs (tailEq_repl m t n x) h, fun h ↦ hs (tailEq_repl m t n x).symm h⟩

theorem side_R (hs : TailSaturated Y) {m : ℕ} {t : Cantor} {n : ℕ} {q : Space Y}
    (h : base q ∈ Y) : side (R m t n q) = side q :=
  side_mk _ ((repl_mem_iff hs m t n _).2 h)

theorem R_R (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ) {q : Space Y}
    (hq : base q ∈ cylinder s m) : R n s m (R m t n q) = q := by
  refine ext_of (repl_repl t n hq) fun h ↦ ?_
  have hq' : base q ∈ Y := by
    have : base (R n s m (R m t n q)) = base q := repl_repl t n hq
    exact this ▸ h
  rw [coord_self_eq_side rfl, coord_self_eq_side (repl_repl t n hq),
    side_R hs (q := R m t n q) ((repl_mem_iff hs m t n _).2 hq'), side_R hs hq']

/-- Prefix replacement maps basic neighbourhoods inside the source cylinder to basic
neighbourhoods. -/
theorem R_mem_N (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ)
    {q q' : Space Y} {k : ℕ} (hk : m ≤ k) (hq : base q ∈ cylinder s m)
    (hq' : q' ∈ N q k) : R m t n q' ∈ N (R m t n q) (k - m + n) := by
  refine ⟨repl_mem_cylinder_of t n hk hq'.1, fun h ↦ ?_⟩
  have hqY : base q ∈ Y := (repl_mem_iff hs m t n _).1 h
  have hq'c : base q' ∈ cylinder s m := fun i hi ↦ (hq'.1 i (hi.trans_le hk)).trans (hq i hi)
  have hN := hq'.2 hqY
  rw [coord_self_eq_side (p := R m t n q) (v := ⟨_, h⟩) rfl, side_R hs hqY]
  rw [coord_self_eq_side (p := q) (v := ⟨_, hqY⟩) rfl] at hN
  by_cases he : base q' = base q
  · have hq'Y : base q' ∈ Y := he ▸ hqY
    rw [coord_self_eq_side (show repl m t n (base q) = base (R m t n q') by
      change repl m t n (base q) = repl m t n (base q'); rw [he]), side_R hs hq'Y,
      ← coord_self_eq_side (v := ⟨base q, hqY⟩) he.symm]
    exact hN
  · have hne : repl m t n (base q) ≠ base (R m t n q') := by
      intro e
      exact he ((repl_injOn t n (s := s) hq hq'c e).symm)
    rw [coord_eq hne]
    change lexB (repl m t n (base q)) (repl m t n (base q')) = side q
    rw [lexB_congr (lexLt_repl t n hq hq'c), ← hN, coord_eq (Ne.symm he)]

/-- Prefix replacement is continuous at points over the source cylinder. -/
theorem continuousAt_R (hs : TailSaturated Y) {s : Cantor} {m : ℕ} (t : Cantor) (n : ℕ)
    {q : Space Y} (hq : base q ∈ cylinder s m) : ContinuousAt (R m t n) q := by
  refine continuousAt_of_N fun k ↦ ⟨k + m, fun q' hq' ↦ ?_⟩
  exact N_anti _ (by omega) (R_mem_N hs t n (by omega) hq hq')

theorem tailEq_base_R (m : ℕ) (t : Cantor) (n : ℕ) (q : Space Y) :
    TailEq (base (R m t n q)) (base q) := tailEq_repl m t n _

/-! ### Fan maps -/

open Classical in
/-- The fan map: corner to corner, and the cone of index `j` to the cone of index `e j`. -/
def fanMap (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k') (q : Space Y) : Space Y :=
  if base q = base a then b else
    if hj : firstDiff (base q) (base a) ∈ J a k then
      R (firstDiff (base q) (base a) + 1) (flip (base b) (e ⟨_, hj⟩))
        ((e ⟨_, hj⟩ : ℕ) + 1) q
    else q

variable {a b : Space Y} {k k' : ℕ} {e : J a k ≃ J b k'}

theorem fanMap_corner : fanMap a b k k' e a = b := by simp only [fanMap, ↓reduceIte]

theorem fanMap_cone {q : Space Y} {j : ℕ} (hq : q ∈ coneSet a j) (hj : j ∈ J a k) :
    fanMap a b k k' e q = R (j + 1) (flip (base b) (e ⟨j, hj⟩)) ((e ⟨j, hj⟩ : ℕ) + 1) q := by
  have hne : base q ≠ base a := by
    intro h
    have h' : base q ∈ cone (base a) j := hq
    rw [h] at h'
    exact not_mem_cone_self _ _ h'
  have hd : firstDiff (base q) (base a) = j := firstDiff_of_mem_cone hq
  subst hd
  simp only [fanMap, hne, ↓reduceIte, hj, ↓reduceDIte]

theorem R_mem_coneSet (q : Space Y) (j : ℕ) (b : Space Y) (j' : ℕ) :
    R (j + 1) (flip (base b) j') (j' + 1) q ∈ coneSet b j' := by
  change repl (j + 1) (flip (base b) j') (j' + 1) (base q) ∈ cone (base b) j'
  rw [cone_eq_cylinder]
  exact repl_mem_cylinder _ _ _ _

theorem fanMap_mem_coneSet {q : Space Y} {j : ℕ} (hq : q ∈ coneSet a j) (hj : j ∈ J a k) :
    fanMap a b k k' e q ∈ coneSet b (e ⟨j, hj⟩) := by
  rw [fanMap_cone hq hj]
  exact R_mem_coneSet q j b _

theorem fanMap_mem_N {q : Space Y} (hq : q ∈ N a k) : fanMap a b k k' e q ∈ N b k' := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · rw [fanMap_corner]
    exact mem_N_self _ _
  · exact coneSet_subset_N (e ⟨j, hj⟩).property (fanMap_mem_coneSet hqj hj)

theorem fanMap_symm_fanMap (hs : TailSaturated Y) {q : Space Y} (hq : q ∈ N a k) :
    fanMap b a k' k e.symm (fanMap a b k k' e q) = q := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · rw [fanMap_corner, fanMap_corner]
  · have h1 := fanMap_mem_coneSet (e := e) hqj hj
    rw [fanMap_cone h1 (e ⟨j, hj⟩).property]
    simp only [Subtype.coe_eta, Equiv.symm_apply_apply]
    rw [fanMap_cone hqj hj]
    have hc : base q ∈ cylinder (flip (base a) j) (j + 1) := by
      rw [← cone_eq_cylinder]
      exact hqj
    exact R_R hs _ _ hc

theorem tailEq_fanMap {q : Space Y} (hq : q ∈ N a k) (hqa : q ≠ a) :
    TailEq (base (fanMap a b k k' e q)) (base q) := by
  rcases mem_N_iff.1 hq with rfl | ⟨j, hj, hqj⟩
  · exact absurd rfl hqa
  · rw [fanMap_cone hqj hj]
    exact tailEq_base_R _ _ _ _

theorem J_mono {p : Space Y} {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : J p k₂ ⊆ J p k₁ :=
  fun _ hj ↦ ⟨h.trans hj.1, hj.2⟩

theorem continuousAt_fanMap (hs : TailSaturated Y) {q : Space Y} (hq : q ∈ N a k) :
    ContinuousAt (fanMap a b k k' e) q := by
  rcases mem_N_iff.1 hq with hqa | ⟨j, hj, hqj⟩
  · rw [hqa]
    refine continuousAt_of_N fun n ↦ ?_
    have hfin : {i : J a k | ((e i : ℕ)) < n}.Finite :=
      (Set.finite_Iio n).preimage
        ((Subtype.val_injective.comp e.injective).injOn)
    obtain ⟨K, hK⟩ := (hfin.image Subtype.val).bddAbove
    refine ⟨max k (K + 1), fun r hr ↦ ?_⟩
    rw [fanMap_corner]
    rcases mem_N_iff.1 hr with rfl | ⟨i, hi, hri⟩
    · rw [fanMap_corner]
      exact mem_N_self _ _
    · have hik : i ∈ J a k := J_mono (le_max_left _ _) hi
      have hin : n ≤ (e ⟨i, hik⟩ : ℕ) := by
        by_contra! hlt
        have := hK (mem_image_of_mem _ (show ⟨i, hik⟩ ∈ {i : J a k | ((e i : ℕ)) < n} from hlt))
        have := hi.1
        simp only at *
        omega
      refine coneSet_subset_N ⟨hin, (e ⟨i, hik⟩).property.2⟩ (fanMap_mem_coneSet hri hik)
  · have hc : base q ∈ cylinder (flip (base a) j) (j + 1) := by
      rw [← cone_eq_cylinder]
      exact hqj
    have hev : fanMap a b k k' e =ᶠ[𝓝 q]
        R (j + 1) (flip (base b) (e ⟨j, hj⟩)) ((e ⟨j, hj⟩ : ℕ) + 1) := by
      filter_upwards [(isOpen_coneSet a j).mem_nhds hqj] with r hr
      exact fanMap_cone hr hj
    exact (continuousAt_R hs _ _ hc).congr_of_eventuallyEq hev

/-! ### Swaps of two disjoint fans -/

open Classical in
/-- Exchange two disjoint fans by fan maps; the identity elsewhere. -/
def swapFun (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k') (q : Space Y) : Space Y :=
  if q ∈ N a k then fanMap a b k k' e q else
    if q ∈ N b k' then fanMap b a k' k e.symm q else q

theorem swapFun_involutive (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) :
    Function.Involutive (swapFun a b k k' e) := by
  intro q
  by_cases h1 : q ∈ N a k
  · have h2 : fanMap a b k k' e q ∈ N b k' := fanMap_mem_N h1
    have h3 : fanMap a b k k' e q ∉ N a k := fun h ↦ disjoint_left.1 hd h h2
    simp only [swapFun, h1, h2, h3, ite_true, ite_false]
    exact fanMap_symm_fanMap hs h1
  · by_cases h2 : q ∈ N b k'
    · have h4 : fanMap b a k' k e.symm q ∈ N a k := fanMap_mem_N h2
      simp only [swapFun, h1, h2, h4, ite_true, ite_false]
      have := fanMap_symm_fanMap (e := e.symm) hs h2
      simpa only [Equiv.symm_symm] using this
    · simp only [swapFun, h1, ↓reduceIte, h2]

theorem continuous_swapFun (hs : TailSaturated Y) :
    Continuous (swapFun a b k k' e) := by
  refine continuous_iff_continuousAt.2 fun q ↦ ?_
  by_cases h1 : q ∈ N a k
  · have hev : swapFun a b k k' e =ᶠ[𝓝 q] fanMap a b k k' e := by
      filter_upwards [(isOpen_N a k).mem_nhds h1] with r hr
      simp only [swapFun, hr, ↓reduceIte]
    exact (continuousAt_fanMap hs h1).congr_of_eventuallyEq hev
  · by_cases h2 : q ∈ N b k'
    · have hev : swapFun a b k k' e =ᶠ[𝓝 q] fanMap b a k' k e.symm := by
        filter_upwards [(isOpen_N b k').mem_nhds h2, (isClosed_N a k).isOpen_compl.mem_nhds h1]
          with r hr hr'
        simp only [swapFun, show r ∉ N a k from hr', ↓reduceIte, hr]
      exact (continuousAt_fanMap hs h2).congr_of_eventuallyEq hev
    · have hev : swapFun a b k k' e =ᶠ[𝓝 q] id := by
        filter_upwards [(isClosed_N a k).isOpen_compl.mem_nhds h1,
          (isClosed_N b k').isOpen_compl.mem_nhds h2] with r hr hr'
        simp only [swapFun, show r ∉ N a k from hr, ↓reduceIte, show r ∉ N b k' from hr', id_eq]
      exact continuousAt_id.congr_of_eventuallyEq hev

/-- The swap of two disjoint fans as a homeomorphism. -/
def swap (hs : TailSaturated Y) (a b : Space Y) (k k' : ℕ) (e : J a k ≃ J b k')
    (hd : Disjoint (N a k) (N b k')) : Space Y ≃ₜ Space Y where
  toFun := swapFun a b k k' e
  invFun := swapFun a b k k' e
  left_inv := swapFun_involutive hs hd
  right_inv := swapFun_involutive hs hd
  continuous_toFun := continuous_swapFun hs
  continuous_invFun := continuous_swapFun hs

theorem swap_corner (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) :
    swap hs a b k k' e hd a = b := by
  change swapFun a b k k' e a = b
  simp only [swapFun, mem_N_self, ↓reduceIte, fanMap_corner]

theorem swap_eq_self (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (h1 : q ∉ N a k) (h2 : q ∉ N b k') : swap hs a b k k' e hd q = q := by
  change swapFun a b k k' e q = q
  simp only [swapFun, h1, ↓reduceIte, h2]

theorem swap_mem (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (h : q ∈ N a k ∪ N b k') : swap hs a b k k' e hd q ∈ N a k ∪ N b k' := by
  change swapFun a b k k' e q ∈ _
  rcases h with h | h
  · simp only [swapFun, h, ite_true]
    exact Or.inr (fanMap_mem_N h)
  · have h1 : q ∉ N a k := fun h' ↦ disjoint_left.1 hd h' h
    simp only [swapFun, h1, h, ite_true, ite_false]
    exact Or.inl (fanMap_mem_N h)

/-- Away from the two corners, the swap moves bases within their tail-equivalence class. -/
theorem tailEq_swap (hs : TailSaturated Y) (hd : Disjoint (N a k) (N b k')) {q : Space Y}
    (ha : q ≠ a) (hb : q ≠ b) : TailEq (base (swap hs a b k k' e hd q)) (base q) := by
  change TailEq (base (swapFun a b k k' e q)) (base q)
  by_cases h1 : q ∈ N a k
  · simp only [swapFun, h1, ite_true]
    exact tailEq_fanMap h1 ha
  · by_cases h2 : q ∈ N b k'
    · simp only [swapFun, h1, h2, ite_true, ite_false]
      exact tailEq_fanMap h2 hb
    · simp only [swapFun, h1, h2, ite_false]
      exact TailEq.refl _

/-- Any two fans can be matched: their index sets are countably infinite. -/
theorem nonempty_equiv_J (hY : NoEventuallyConst Y) (a b : Space Y) (k k' : ℕ) :
    Nonempty (J a k ≃ J b k') := by
  have := (J_infinite hY a k).to_subtype
  have := (J_infinite hY b k').to_subtype
  obtain ⟨da⟩ := nonempty_denumerable (J a k)
  obtain ⟨db⟩ := nonempty_denumerable (J b k')
  exact ⟨da.eqv.trans db.eqv.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_004

-- Source: TbeOp0149/Fusion.lean
section _Consolidated_005

/-!
# Matching two countable dense subsets of the double arrow space

Let `Y` be closed under tail equivalence, with no eventually constant member, and with the
following covering property: for every countable `C`, the points of `Y` outside `C` are covered by
countably many closed sets disjoint from `C`. Then any two countable dense subsets of `Space Y`
are carried onto one another by a homeomorphism.

The homeomorphism is built by a back-and-forth argument. At each finite stage we have a
homeomorphism together with closed sets on both sides that later stages leave unchanged. The
next change is a swap of two small fans inside a basic neighbourhood that avoids the frozen sets.
The homeomorphisms converge coordinatewise: a digit of the base settles once the windows become
small, and the coordinate at `v ∈ Y` settles once some point over `v` is frozen. The coordinate
limits of the homeomorphisms and of their inverses are continuous and inverse to each other.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable {Y : Set Cantor}

/-! ### Coordinatewise limits -/

/-- Homeomorphisms whose coordinates settle have a continuous coordinatewise limit. -/
theorem exists_limit (e : ℕ → Space Y → Space Y) (hc : ∀ n, Continuous (e n))
    (N : Coord Y → ℕ) (hst : ∀ c m z, N c ≤ m → (e m z).val c = (e (N c) z).val c) :
    ∃ F : Space Y → Space Y, Continuous F ∧ (∀ z c, (F z).val c = (e (N c) z).val c) ∧
      ∀ z, Tendsto (fun m ↦ e m z) atTop (𝓝 (F z)) := by
  let F0 (z : Space Y) : Coord Y → Bool := fun c ↦ (e (N c) z).val c
  have ht (z : Space Y) : Tendsto (fun m ↦ (e m z).val) atTop (𝓝 (F0 z)) :=
    tendsto_pi_nhds.2 fun c ↦ tendsto_atTop_of_eventually_const (i₀ := N c)
      fun m hm ↦ hst c m z hm
  have hmem (z : Space Y) : IsPt Y (F0 z) :=
    (isClosed_isPt Y).mem_of_tendsto (ht z) (Eventually.of_forall fun m ↦ (e m z).property)
  refine ⟨fun z ↦ ⟨F0 z, hmem z⟩, ?_, fun _ _ ↦ rfl, fun z ↦ tendsto_subtype_rng.2 (ht z)⟩
  exact Continuous.subtype_mk (continuous_pi fun c ↦
    (continuous_apply (A := fun _ : Coord Y ↦ Bool) c).comp
      (continuous_subtypeVal.comp (hc (N c)))) _

/-- The coordinatewise limits of homeomorphisms and of their inverses are inverse. -/
theorem limit_left_inv (e : ℕ → Space Y ≃ₜ Space Y) (N : Coord Y → ℕ)
    (hst : ∀ c m z, N c ≤ m → (e m z).val c = (e (N c) z).val c)
    {F G : Space Y → Space Y} (hF : ∀ z c, (F z).val c = (e (N c) z).val c)
    (hG : ∀ z, Tendsto (fun m ↦ (e m).symm z) atTop (𝓝 (G z))) (y : Space Y) :
    F (G y) = y := by
  apply Subtype.ext
  funext c
  rw [hF]
  let O := {z : Space Y | (e (N c) z).val c = (e (N c) (G y)).val c}
  have hO : IsOpen O := (isOpen_discrete {(e (N c) (G y)).val c}).preimage
    ((continuous_apply (A := fun _ : Coord Y ↦ Bool) c).comp
      (continuous_subtypeVal.comp (e (N c)).continuous))
  obtain ⟨m, hm1, hm2⟩ := ((hG y).eventually (hO.mem_nhds rfl)).and
    (eventually_ge_atTop (N c)) |>.exists
  have h1 : (e (N c) (G y)).val c = (e (N c) ((e m).symm y)).val c := hm1.symm
  rw [h1, ← hst c m _ hm2, Homeomorph.apply_symm_apply]

/-! ### Stages -/

/-- A finite stage of the back-and-forth construction. -/
structure Stage (H D E : Set (Space Y)) where
  /-- The current homeomorphism. -/
  e : Space Y ≃ₜ Space Y
  /-- The frozen part of the domain. -/
  left : Set (Space Y)
  /-- The frozen part of the range. -/
  right : Set (Space Y)
  closedL : IsClosed left
  closedR : IsClosed right
  paired (x) : e x ∈ right ↔ x ∈ left
  orbit_ok (x) : e x ∈ H ↔ x ∈ H
  color (x) : x ∈ left → x ∈ H → (x ∈ D ↔ e x ∈ E)

/-- A later stage, close to the earlier one up to precision `n`. -/
structure Extends {H D E : Set (Space Y)} (n : ℕ) (s t : Stage H D E) : Prop where
  left : s.left ⊆ t.left
  right : s.right ⊆ t.right
  fixed : EqOn t.e s.e s.left
  invFixed : EqOn t.e.symm s.e.symm s.right
  close (x : Space Y) (i : ℕ) : i < n → base (t.e x) i = base (s.e x) i
  invClose (x : Space Y) (i : ℕ) : i < n → base (t.e.symm x) i = base (s.e.symm x) i
  coordFix (v : Y) : (∃ r ∈ s.right, base r = v.val) → ∀ x, coord (t.e x) v = coord (s.e x) v
  invCoordFix (v : Y) : (∃ r ∈ s.left, base r = v.val) →
    ∀ x, coord (t.e.symm x) v = coord (s.e.symm x) v

variable {H D E : Set (Space Y)}

theorem Extends.refl (n : ℕ) (s : Stage H D E) : Extends n s s :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

theorem Extends.trans {n : ℕ} {s t u : Stage H D E}
    (a : Extends n s t) (b : Extends n t u) : Extends n s u where
  left := a.left.trans b.left
  right := a.right.trans b.right
  fixed _ hx := (b.fixed (a.left hx)).trans (a.fixed hx)
  invFixed _ hx := (b.invFixed (a.right hx)).trans (a.invFixed hx)
  close x i hi := (b.close x i hi).trans (a.close x i hi)
  invClose x i hi := (b.invClose x i hi).trans (a.invClose x i hi)
  coordFix v hv x := by
    obtain ⟨r, hr, hb⟩ := hv
    exact (b.coordFix v ⟨r, a.right hr, hb⟩ x).trans (a.coordFix v ⟨r, hr, hb⟩ x)
  invCoordFix v hv x := by
    obtain ⟨r, hr, hb⟩ := hv
    exact (b.invCoordFix v ⟨r, a.left hr, hb⟩ x).trans (a.invCoordFix v ⟨r, hr, hb⟩ x)

/-- Exchanging the roles of domain and range. -/
def Stage.flip (s : Stage H D E) : Stage H E D where
  e := s.e.symm
  left := s.right
  right := s.left
  closedL := s.closedR
  closedR := s.closedL
  paired y := by simpa only [Homeomorph.apply_symm_apply] using (s.paired (s.e.symm y)).symm
  orbit_ok y := by simpa only [Homeomorph.apply_symm_apply] using (s.orbit_ok (s.e.symm y)).symm
  color y hy hh := by
    have h := s.color (s.e.symm y) ((s.paired _).mp (by simpa using hy))
      ((s.orbit_ok _).mp (by simpa using hh))
    simpa only [Homeomorph.apply_symm_apply] using h.symm

theorem Extends.flip {n : ℕ} {s t : Stage H D E} (a : Extends n s t) :
    Extends n s.flip t.flip :=
  ⟨a.right, a.left, a.invFixed, a.fixed, a.invClose, a.close, a.invCoordFix, a.coordFix⟩

theorem moves_inside {f : Space Y ≃ₜ Space Y} {W : Set (Space Y)}
    (hf : EqOn f id Wᶜ) {x : Space Y} (hx : x ∈ W) : f x ∈ W := by
  by_contra hn
  have he : f (f x) = f x := hf hn
  exact hn ((f.injective he).symm ▸ hx)

/-- Sets of points closed under tail equivalence of bases. -/
def BaseSat (H : Set (Space Y)) : Prop :=
  ∀ ⦃q r : Space Y⦄, TailEq (base q) (base r) → q ∈ H → r ∈ H

theorem nonempty_N_diff (hY : NoEventuallyConst Y) (a : Space Y) (k : ℕ) :
    (N a k \ {a}).Nonempty := by
  obtain ⟨j, hj⟩ := (J_infinite hY a k).nonempty
  refine ⟨mk (flip (base a) j) true, coneSet_subset_N hj ?_, fun h ↦ ?_⟩
  · change flip (base a) j ∈ cone (base a) j
    rw [cone_eq_cylinder]
    exact self_mem_cylinder _ _
  · have : flip (base a) j j = base a j := by
      have := congrArg base h
      simp only [base_mk] at this
      rw [this]
    simp only [flip, Function.update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self] at this

/-- A swap of two small fans inside a basic neighbourhood. -/
theorem exists_swap (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    {a b : Space Y} {k : ℕ} (hb : b ∈ N a k) (hba : b ≠ a) (haH : a ∈ H) (hbH : b ∈ H) :
    ∃ m : Space Y ≃ₜ Space Y, m a = b ∧ EqOn m id (N a k)ᶜ ∧ (∀ q, m q ∈ H ↔ q ∈ H) := by
  obtain ⟨k0, -, hk0⟩ := (nhds_basis_N a).mem_iff.1
    (isOpen_compl_singleton.mem_nhds (Ne.symm hba) : {b}ᶜ ∈ 𝓝 a)
  set k₁ := max k k0
  have hbk : b ∉ N a k₁ := fun h ↦ hk0 (N_anti a (le_max_right _ _) h) rfl
  have hO : IsOpen ((N a k₁)ᶜ ∩ N a k) := (isClosed_N a k₁).isOpen_compl.inter (isOpen_N a k)
  obtain ⟨k₂, -, hk₂⟩ := (nhds_basis_N b).mem_iff.1 (hO.mem_nhds ⟨hbk, hb⟩)
  have hd : Disjoint (N a k₁) (N b k₂) :=
    disjoint_left.2 fun q h1 h2 ↦ (hk₂ h2).1 h1
  obtain ⟨eq⟩ := nonempty_equiv_J hY a b k₁ k₂
  let m := swap hs a b k₁ k₂ eq hd
  have hsupp : EqOn m id (N a k)ᶜ := fun q hq ↦
    swap_eq_self hs hd (fun h ↦ hq (N_anti a (le_max_left _ _) h)) (fun h ↦ hq (hk₂ h).2)
  have hma : m a = b := swap_corner hs hd
  have hmb : m b = a := by
    rw [← hma]
    exact swapFun_involutive hs hd a
  refine ⟨m, hma, hsupp, fun q ↦ ?_⟩
  by_cases h1 : q = a
  · subst h1
    rw [hma]
    exact iff_of_true hbH haH
  · by_cases h2 : q = b
    · subst h2
      rw [hmb]
      exact iff_of_true haH hbH
    · have ht := tailEq_swap (e := eq) hs hd h1 h2
      exact ⟨fun h ↦ hH ht h, fun h ↦ hH ht.symm h⟩

/-- Every point of `H` can be added to the frozen part of the domain. -/
theorem move_step (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    (s : Stage H D E) (hEH : E ⊆ H) (hE : Dense E) (hcE : Dense (H \ E))
    (x : Space Y) (hx : x ∈ H) (n : ℕ) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left := by
  classical
  by_cases hp : x ∈ s.left
  · exact ⟨s, .refl n s, hp⟩
  set a := s.e x
  obtain ⟨k0, -, hk0⟩ := (nhds_basis_N x).mem_iff.1 (s.closedL.isOpen_compl.mem_nhds hp)
  set V := N x (max k0 n)
  have hVL : V ⊆ s.leftᶜ := (N_anti x (le_max_left _ _)).trans hk0
  have hVn : ∀ z ∈ V, ∀ i < n, base z i = base x i := fun z hz i hi ↦
    hz.1 i (lt_of_lt_of_le hi (le_max_right _ _))
  let U := s.rightᶜ ∩ base ⁻¹' cylinder (base a) n ∩ s.e.symm ⁻¹' V
  have hu : IsOpen U :=
    (s.closedR.isOpen_compl.inter ((isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage
      continuous_base)).inter ((isOpen_N _ _).preimage s.e.symm.continuous)
  have hau : a ∈ U := by
    refine ⟨⟨fun h ↦ hp ((s.paired x).1 h), self_mem_cylinder _ _⟩, ?_⟩
    change s.e.symm (s.e x) ∈ V
    simp only [Homeomorph.symm_apply_apply]
    exact mem_N_self _ _
  obtain ⟨k, -, hk⟩ := (nhds_basis_N a).mem_iff.1 (hu.mem_nhds hau)
  set W := N a k
  have hWo : IsOpen (W \ {a}) := (isOpen_N a k).sdiff isClosed_singleton
  obtain ⟨b, ⟨hbW, hba⟩, hbH, hcolor⟩ : ∃ b ∈ W \ {a}, b ∈ H ∧ (x ∈ D ↔ b ∈ E) := by
    by_cases hd : x ∈ D
    · obtain ⟨b, hw, he⟩ := hE.inter_open_nonempty _ hWo (nonempty_N_diff hY a k)
      exact ⟨b, hw, hEH he, iff_of_true hd he⟩
    · obtain ⟨b, hw, hh, he⟩ := hcE.inter_open_nonempty _ hWo (nonempty_N_diff hY a k)
      exact ⟨b, hw, hh, iff_of_false hd he⟩
  have haH : a ∈ H := (s.orbit_ok x).2 hx
  obtain ⟨m, hxb, hm, hmH⟩ := exists_swap hs hY hH hbW hba haH hbH
  have him : EqOn m.symm id Wᶜ := by
    intro z hz
    exact m.symm_apply_eq.mpr (hm hz).symm
  have fixedR {z : Space Y} (hz : z ∈ s.right) : m z = z :=
    hm (fun h ↦ (hk h).1.1 hz)
  have imR {z : Space Y} (hz : z ∈ s.right) : m.symm z = z :=
    him (fun h ↦ (hk h).1.1 hz)
  have pairedR (z : Space Y) : m z ∈ s.right ↔ z ∈ s.right := by
    refine ⟨fun h ↦ ?_, fun h ↦ (fixedR h).symm ▸ h⟩
    rwa [← imR h, Homeomorph.symm_apply_apply] at h
  let g := s.e.trans m
  have hgx : g x = b := hxb
  let t : Stage H D E := {
    e := g
    left := insert x s.left
    right := insert b s.right
    closedL := isClosed_singleton.union s.closedL
    closedR := isClosed_singleton.union s.closedR
    paired := fun z ↦ by
      simp only [mem_insert_iff, ← hgx, EmbeddingLike.apply_eq_iff_eq]
      exact or_congr Iff.rfl ((pairedR _).trans (s.paired z))
    orbit_ok := fun z ↦ (hmH _).trans (s.orbit_ok z)
    color := fun z hz hh ↦ by
      rcases hz with rfl | hz
      · simpa only [hgx] using hcolor
      · change z ∈ D ↔ m (s.e z) ∈ E
        rw [fixedR ((s.paired _).2 hz)]
        exact s.color z hz hh }
  refine ⟨t, ⟨subset_insert _ _, subset_insert _ _, fun z hz ↦ fixedR ((s.paired _).2 hz),
    fun z hz ↦ congrArg s.e.symm (imR hz), ?_, ?_, ?_, ?_⟩, mem_insert _ _⟩
  · intro z i hi
    change base (m (s.e z)) i = base (s.e z) i
    by_cases hz : s.e z ∈ W
    · exact ((hk (moves_inside hm hz)).1.2 i hi).trans ((hk hz).1.2 i hi).symm
    · rw [show m (s.e z) = s.e z from hm hz]
  · intro z i hi
    change base (s.e.symm (m.symm z)) i = base (s.e.symm z) i
    by_cases hz : z ∈ W
    · exact (hVn _ (hk (moves_inside him hz)).2 i hi).trans (hVn _ (hk hz).2 i hi).symm
    · rw [show m.symm z = z from him hz]
  · rintro v ⟨r, hr, hrv⟩ z
    change coord (m (s.e z)) v = coord (s.e z) v
    by_cases hz : s.e z ∈ W
    · exact coord_const₂ ⟨r, hrv, fun h ↦ (hk h).1.1 hr⟩ (moves_inside hm hz) hz
    · rw [show m (s.e z) = s.e z from hm hz]
  · rintro v ⟨r, hr, hrv⟩ z
    change coord (s.e.symm (m.symm z)) v = coord (s.e.symm z) v
    by_cases hz : z ∈ W
    · exact coord_const₂ ⟨r, hrv, fun h ↦ hVL h hr⟩ (hk (moves_inside him hz)).2 (hk hz).2
    · rw [show m.symm z = z from him hz]

/-- Freezing a closed set disjoint from `H` on both sides. -/
theorem freeze (s : Stage H D E) (n : ℕ) (K : Set (Space Y))
    (hc : IsClosed K) (hd : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  let t : Stage H D E := {
    e := s.e
    left := s.left ∪ K ∪ s.e ⁻¹' K
    right := s.right ∪ s.e.symm ⁻¹' K ∪ K
    closedL := (s.closedL.union hc).union (hc.preimage s.e.continuous)
    closedR := (s.closedR.union (hc.preimage s.e.symm.continuous)).union hc
    paired := fun x ↦ by simp only [mem_union, s.paired, mem_preimage, Homeomorph.symm_apply_apply]
    orbit_ok := s.orbit_ok
    color := fun x hx hh ↦ by
      rcases hx with (h | h) | h
      · exact s.color x h hh
      · exact (Set.disjoint_left.mp hd h hh).elim
      · exact (Set.disjoint_left.mp hd h ((s.orbit_ok _).2 hh)).elim }
  exact ⟨t, ⟨fun _ h ↦ Or.inl (Or.inl h), fun _ h ↦ Or.inl (Or.inl h), fun _ _ ↦ rfl,
    fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
    fun _ h ↦ Or.inl (Or.inr h), fun _ h ↦ Or.inr h⟩

theorem advance (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hH : BaseSat H)
    (s : Stage H D E) (hD : Dense D) (hE : Dense E) (hdH : D ⊆ H) (heH : E ⊆ H)
    (hcD : Dense (H \ D)) (hcE : Dense (H \ E)) (x : Space Y) (hx : x ∈ H) (n : ℕ)
    (K : Set (Space Y)) (hc : IsClosed K) (hk : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left ∧ x ∈ t.right ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  obtain ⟨u, hsu, hxu⟩ := move_step hs hY hH s heH hE hcE x hx n
  obtain ⟨v, huv, hxv⟩ := move_step hs hY hH u.flip hdH hD hcD x hx n
  obtain ⟨t, hvt, hkl, hkr⟩ := freeze v.flip n K hc hk
  exact ⟨t, (hsu.trans huv.flip).trans hvt, hvt.left (huv.right hxu), hvt.right hxv, hkl, hkr⟩

/-! ### The matching theorem -/

/-- The covering property of `λ′`-sets. -/
def LambdaPrime (Y : Set Cantor) : Prop :=
  ∀ C : Set Cantor, C.Countable → ∃ K : ℕ → Set Cantor, (∀ j, IsClosed (K j)) ∧
    (∀ j, Disjoint (K j) C) ∧ ∀ y ∈ Y, y ∉ C → ∃ j, y ∈ K j

theorem exists_not_mem_of_countable {s : Set Cantor} (h : s.Countable) : ∃ x, x ∉ s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ false, fun h ↦ h⟩
  obtain ⟨f, hf⟩ := h.exists_eq_range hne
  refine ⟨fun n ↦ !(f n n), ?_⟩
  rw [hf]
  rintro ⟨n, hn⟩
  have := congrFun hn n
  simp only [Bool.eq_not_self] at this

theorem tailClass_meets_cone (x₀ x : Cantor) (j : ℕ) :
    ({y | TailEq y x₀} ∩ cone x j).Nonempty := by
  refine ⟨repl 0 (flip x j) (j + 1) x₀, tailEq_repl _ _ _ _, ?_⟩
  rw [cone_eq_cylinder]
  exact repl_mem_cylinder _ _ _ _

theorem stable_of_succ {α : Type*} (f : ℕ → α) {n : ℕ} (P : ℕ → Prop)
    (hP : ∀ m, n ≤ m → P m → P (m + 1)) (h0 : P n) (hstep : ∀ m, P m → f (m + 1) = f m)
    {m : ℕ} (hm : n ≤ m) : f m = f n ∧ P m := by
  induction m, hm using Nat.le_induction with
  | base => exact ⟨rfl, h0⟩
  | succ m h ih => exact ⟨(hstep m ih.2).trans ih.1, hP m h ih.2⟩

/-- Two countable dense subsets are carried onto one another by a homeomorphism. -/
theorem match_dense (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y)
    (hD : Dense D) (hcD : D.Countable) (hE : Dense E) (hcE : E.Countable) :
    ∃ h : Space Y ≃ₜ Space Y, h '' D = E := by
  classical
  have : Nonempty (Space Y) := ⟨mk (fun _ ↦ false) true⟩
  -- the countable saturated set of bases
  set B := base '' (D ∪ E)
  have hB : B.Countable := (hcD.union hcE).image _
  set S := {y | ∃ x ∈ B, TailEq y x}
  have hS : S.Countable := by
    have : S = ⋃ x ∈ B, {y | TailEq y x} := by ext; simp only [mem_ofPred_eq, mem_iUnion,
        exists_prop, S]
    rw [this]
    exact hB.biUnion fun x _ ↦ countable_tailClass x
  obtain ⟨x₀, hx₀⟩ := exists_not_mem_of_countable hS
  set G := S ∪ {y | TailEq y x₀}
  have hG : G.Countable := hS.union (countable_tailClass x₀)
  set H := base ⁻¹' G with hHdef
  have hH : BaseSat H := by
    intro q r hqr hq
    rcases hq with ⟨x, hx, hqx⟩ | hq
    · exact Or.inl ⟨x, hx, hqr.symm.trans hqx⟩
    · exact Or.inr (hqr.symm.trans hq)
  have hdH : D ⊆ H := fun q hq ↦ Or.inl ⟨base q, ⟨q, Or.inl hq, rfl⟩, TailEq.refl _⟩
  have heH : E ⊆ H := fun q hq ↦ Or.inl ⟨base q, ⟨q, Or.inr hq, rfl⟩, TailEq.refl _⟩
  have hdense := dense_image_mk (Y := Y) hY (tailClass_meets_cone x₀) true
  have hnot : ∀ y, TailEq y x₀ → mk (Y := Y) y true ∉ D ∪ E := by
    intro y hy h
    exact hx₀ ⟨y, ⟨_, h, rfl⟩, hy.symm⟩
  have h0 : Dense (H \ D) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨Or.inr hy, fun h ↦ hnot y hy (Or.inl h)⟩)
  have h1 : Dense (H \ E) := hdense.mono (by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨Or.inr hy, fun h ↦ hnot y hy (Or.inr h)⟩)
  have hHc : H.Countable := by
    refine ((hG.prod (countable_univ (α := Bool))).image
      fun p : Cantor × Bool ↦ mk (Y := Y) p.1 p.2).mono fun q hq ↦ ?_
    exact ⟨(base q, side q), ⟨hq, trivial⟩, mk_base_side q⟩
  have := hHc.to_subtype
  have := (hD.nonempty.mono hdH).to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat H
  obtain ⟨K, hKc, hKd, hKY⟩ := hL G hG
  let KX (j : ℕ) : Set (Space Y) := base ⁻¹' K j
  have hKXc (j : ℕ) : IsClosed (KX j) := (hKc j).preimage continuous_base
  have hdis (j : ℕ) : Disjoint (KX j) H :=
    disjoint_left.2 fun q h1 h2 ↦ disjoint_left.1 (hKd j) h1 h2
  let init : Stage H D E := {
    e := Homeomorph.refl _
    left := ∅
    right := ∅
    closedL := isClosed_empty
    closedR := isClosed_empty
    paired := fun _ ↦ Iff.rfl
    orbit_ok := fun _ ↦ Iff.rfl
    color := fun _ h ↦ h.elim }
  have step (n : ℕ) (s : Stage H D E) :=
    advance hs hY hH s hD hE hdH heH h0 h1 (p n).val (p n).property n (KX n) (hKXc n) (hdis n)
  let s : ℕ → Stage H D E := Nat.rec init fun n t ↦ (step n t).choose
  have hn (n : ℕ) := (step n (s n)).choose_spec
  have ext (n : ℕ) : Extends n (s n) (s (n + 1)) := (hn n).1
  have hmL := monotone_nat_of_le_succ (fun n ↦ (ext n).left)
  have hmR := monotone_nat_of_le_succ (fun n ↦ (ext n).right)
  have coverH (x : Space Y) (hx : x ∈ H) : ∃ n, x ∈ (s n).left ∧ x ∈ (s n).right := by
    obtain ⟨n, he⟩ := hp ⟨x, hx⟩
    have hx : (p n).val = x := congrArg Subtype.val he
    exact ⟨n + 1, hx ▸ (hn n).2.1, hx ▸ (hn n).2.2.1⟩
  have coverY (v : Y) : ∃ n, ∃ r, base r = v.val ∧ r ∈ (s n).left ∧ r ∈ (s n).right := by
    by_cases hv : v.val ∈ G
    · obtain ⟨n, h⟩ := coverH (mk v.val true) hv
      exact ⟨n, _, rfl, h⟩
    · obtain ⟨j, hj⟩ := hKY v.val v.property hv
      exact ⟨j + 1, mk v.val true, rfl, (hn j).2.2.2.1 hj, (hn j).2.2.2.2 hj⟩
  choose nY rY hrY hrYL hrYR using coverY
  let Nc : Coord Y → ℕ := Sum.elim (fun i ↦ i + 1) nY
  have hst (c : Coord Y) (m : ℕ) (z : Space Y) (hm : Nc c ≤ m) :
      ((s m).e z).val c = ((s (Nc c)).e z).val c := by
    rcases c with i | v
    · exact (stable_of_succ (fun m ↦ ((s m).e z).val (Sum.inl i)) (fun m ↦ i < m)
        (fun m _ h ↦ by omega) (by simp [Nc]) (fun m h ↦ (ext m).close z i h) hm).1
    · exact (stable_of_succ (fun m ↦ ((s m).e z).val (Sum.inr v)) (fun m ↦ rY v ∈ (s m).right)
        (fun m _ h ↦ (ext m).right h) (hrYR v)
        (fun m h ↦ (ext m).coordFix v ⟨_, h, hrY v⟩ z) hm).1
  have hst' (c : Coord Y) (m : ℕ) (z : Space Y) (hm : Nc c ≤ m) :
      ((s m).e.symm z).val c = ((s (Nc c)).e.symm z).val c := by
    rcases c with i | v
    · exact (stable_of_succ (fun m ↦ ((s m).e.symm z).val (Sum.inl i)) (fun m ↦ i < m)
        (fun m _ h ↦ by omega) (by simp [Nc]) (fun m h ↦ (ext m).invClose z i h) hm).1
    · exact (stable_of_succ (fun m ↦ ((s m).e.symm z).val (Sum.inr v))
        (fun m ↦ rY v ∈ (s m).left) (fun m _ h ↦ (ext m).left h) (hrYL v)
        (fun m h ↦ (ext m).invCoordFix v ⟨_, h, hrY v⟩ z) hm).1
  obtain ⟨f, hf, hfc, hft⟩ := exists_limit (fun n ↦ (s n).e) (fun n ↦ (s n).e.continuous) Nc hst
  obtain ⟨g, hg, hgc, hgt⟩ := exists_limit (fun n ↦ (s n).e.symm)
    (fun n ↦ (s n).e.symm.continuous) Nc hst'
  have hfg : ∀ y, f (g y) = y :=
    limit_left_inv (fun n ↦ (s n).e) Nc hst hfc hgt
  have hgf : ∀ y, g (f y) = y :=
    limit_left_inv (fun n ↦ (s n).e.symm) Nc hst' hgc (by simpa using hft)
  -- on frozen sets the limits agree with the stages
  have fixL (n : ℕ) {x : Space Y} (hx : x ∈ (s n).left) : f x = (s n).e x := by
    refine tendsto_nhds_unique (hft x) (tendsto_atTop_of_eventually_const (i₀ := n) ?_)
    intro m hm
    exact (stable_of_succ (fun m ↦ (s m).e x) (fun m ↦ x ∈ (s m).left)
      (fun m _ h ↦ (ext m).left h) hx (fun m h ↦ (ext m).fixed h) hm).1
  have fixR (n : ℕ) {y : Space Y} (hy : y ∈ (s n).right) : g y = (s n).e.symm y := by
    refine tendsto_nhds_unique (hgt y) (tendsto_atTop_of_eventually_const (i₀ := n) ?_)
    intro m hm
    exact (stable_of_succ (fun m ↦ (s m).e.symm y) (fun m ↦ y ∈ (s m).right)
      (fun m _ h ↦ (ext m).right h) hy (fun m h ↦ (ext m).invFixed h) hm).1
  let h : Space Y ≃ₜ Space Y := {
    toFun := f
    invFun := g
    left_inv := hgf
    right_inv := hfg
    continuous_toFun := hf
    continuous_invFun := hg }
  refine ⟨h, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hxl, -⟩ := coverH x (hdH hx)
    change f x ∈ E
    rw [fixL n hxl]
    exact ((s n).color x hxl (hdH hx)).1 hx
  · intro hy
    obtain ⟨n, -, hyr⟩ := coverH y (heH hy)
    refine ⟨g y, ?_, hfg y⟩
    rw [fixR n hyr]
    have hl : (s n).e.symm y ∈ (s n).left := ((s n).paired _).1 (by simpa using hyr)
    have hH' : (s n).e.symm y ∈ H := ((s n).orbit_ok _).1 (by simpa using heH hy)
    exact ((s n).color _ hl hH').2 (by simpa using hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_005

-- Source: TbeOp0149/LambdaSet.lean
section _Consolidated_006

/-!
# An uncountable tail-saturated `λ′`-set without eventually constant members

From an uncountable family of binary sequences with the `λ′` covering property, each with
infinitely many zeros and ones, we pass to its saturation under tail equivalence. The covering
property survives: prefix replacements are continuous and change a sequence only within its
tail-equivalence class.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

/-- A set satisfying all hypotheses of the matching theorem, and uncountable. -/
theorem exists_good_set :
    ∃ Y : Set Cantor, TailSaturated Y ∧ NoEventuallyConst Y ∧ LambdaPrime Y ∧ ¬ Y.Countable := by
  classical
  obtain ⟨a, ha, hinf, hlam⟩ := exists_lambdaPrime
  let Y : Set Cantor := {x | ∃ α, TailEq x (a α)}
  refine ⟨Y, fun x y hxy ⟨α, hx⟩ ↦ ⟨α, hxy.symm.trans hx⟩, ?_, ?_, ?_⟩
  · rintro x ⟨α, m, n, hmn⟩ b N
    have hb : {i | a α i = b}.Infinite := by
      cases b
      · exact (hinf α).2
      · exact (hinf α).1
    obtain ⟨j, hj, hjb⟩ := hb.exists_gt (n + N)
    refine ⟨m + (j - n), by omega, ?_⟩
    rw [hmn, show n + (j - n) = j by omega]
    exact hj
  · intro C hC
    -- the saturation of `C`
    let S := {y | ∃ z ∈ C, TailEq y z}
    have hS : S.Countable := by
      have : S = ⋃ z ∈ C, {y | TailEq y z} := by ext; simp only [mem_ofPred_eq, mem_iUnion,
          exists_prop, S]
      rw [this]
      exact hC.biUnion fun z _ ↦ countable_tailClass z
    obtain ⟨K, hKc, hKd, hKa⟩ := hlam S hS
    let F : ℕ × ℕ × ℕ × evZero → Set Cantor := fun q ↦
      repl q.2.1 q.2.2.2.val q.2.2.1 '' K q.1
    let 𝒦 : Set (Set Cantor) := insert ∅ (range F ∪ (fun x ↦ {x}) '' (S \ C))
    have h𝒦c : 𝒦.Countable := by
      have : Countable evZero := (countable_tailClass _).to_subtype
      exact ((countable_range F).union ((hS.mono sdiff_subset).image _)).insert _
    have h𝒦 : ∀ U ∈ 𝒦, IsClosed U ∧ Disjoint U C := by
      rintro U (rfl | ⟨q, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨isClosed_empty, empty_disjoint _⟩
      · refine ⟨((hKc q.1).isCompact.image (continuous_repl _ _ _)).isClosed, ?_⟩
        refine disjoint_left.2 ?_
        rintro _ ⟨y, hy, rfl⟩ hC'
        exact disjoint_left.1 (hKd q.1) hy ⟨_, hC', (tailEq_repl _ _ _ _).symm⟩
      · exact ⟨isClosed_singleton, disjoint_singleton_left.2 hx.2⟩
    obtain ⟨Kn, hKn⟩ := h𝒦c.exists_eq_range (insert_nonempty _ _)
    have hmem (j : ℕ) : Kn j ∈ 𝒦 := hKn ▸ mem_range_self j
    refine ⟨Kn, fun j ↦ (h𝒦 _ (hmem j)).1, fun j ↦ (h𝒦 _ (hmem j)).2, ?_⟩
    rintro x ⟨α, m, n, hmn⟩ hxC
    suffices ∃ U ∈ 𝒦, x ∈ U by
      obtain ⟨U, hU, hxU⟩ := this
      rw [hKn] at hU
      obtain ⟨j, rfl⟩ := hU
      exact ⟨j, hxU⟩
    by_cases hxS : x ∈ S
    · exact ⟨{x}, Or.inr (Or.inr ⟨x, ⟨hxS, hxC⟩, rfl⟩), rfl⟩
    · have haS : a α ∉ S := by
        rintro ⟨z, hz, haz⟩
        exact hxS ⟨z, hz, TailEq.trans (show TailEq x (a α) from ⟨m, n, hmn⟩) haz⟩
      obtain ⟨j, hj⟩ := hKa α haS
      let t : Cantor := fun i ↦ if i < m then x i else false
      have ht : t ∈ evZero := ⟨m, m, fun k ↦ by simp [t]⟩
      refine ⟨F (j, n, m, ⟨t, ht⟩), Or.inr (Or.inl ⟨_, rfl⟩), a α, hj, ?_⟩
      funext i
      change (if i < m then t i else a α (i - m + n)) = x i
      by_cases hi : i < m
      · simp only [hi, ↓reduceIte, Bool.ite_false_right, decide_true, Bool.true_and, t]
      · rw [ite_eq_right_of_eq_false _ _ (eq_false hi),
          show i - m + n = n + (i - m) by omega, ← hmn,
          show m + (i - m) = i by omega]
  · intro hY
    have : (range a).Countable := hY.mono (by rintro _ ⟨α, rfl⟩; exact ⟨α, TailEq.refl _⟩)
    have hc : Countable OmegaOne := by
      have := this.to_subtype
      exact Function.Injective.countable (f := rangeFactorization a)
        fun x y h ↦ ha (congrArg Subtype.val h)
    exact not_countable hc

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_006
