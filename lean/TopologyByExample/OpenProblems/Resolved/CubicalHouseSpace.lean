/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubicalHouseData
public import TopologyByExample.OpenProblems.Resolved.CubeCollapse
import TopologyByExample.OpenProblems.Resolved.CubicalHouseChecks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation

/-!
# A collapsed box without free edges: the space

The points of three-space whose codes belong to the complex of `CubicalHouseData` form a
compact set `house`, which is a retract of three-space, because it is obtained from a box by
elementary collapses (`exists_retraction`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- The code of a point of three-space. -/
@[expose] public noncomputable def code3 (x : Fin 3 → ℝ) : Z3 :=
  (code (x 0), code (x 1), code (x 2))

/-- The complex. -/
@[expose] public def house : Set (Fin 3 → ℝ) := {x | mem (code3 x) = true}

theorem code_nonneg {x : ℝ} : 0 ≤ code x ↔ 0 ≤ x := by
  have := code_lt_two_mul (n := 0) (x := x)
  rw [mul_zero, Int.cast_zero] at this
  rw [← not_lt, this, not_lt]

theorem code_le {x : ℝ} {n : ℤ} : code x ≤ 2 * n ↔ x ≤ n := by
  rw [← not_lt, two_mul_lt_code, not_lt]

theorem inBox_iff (x : Fin 3 → ℝ) : inBox (code3 x) = true ↔
    (0 ≤ x 0 ∧ x 0 ≤ 4) ∧ (0 ≤ x 1 ∧ x 1 ≤ 3) ∧ 0 ≤ x 2 ∧ x 2 ≤ 2 := by
  have h1 := code_le (x := x 0) (n := 4)
  have h2 := code_le (x := x 1) (n := 3)
  have h3 := code_le (x := x 2) (n := 2)
  norm_num at h1 h2 h3
  simp only [inBox, code3, Bool.and_eq_true, decide_eq_true_eq, code_nonneg, h1, h2, h3]

/-- The condition that the coordinate `y` lies in the open unit interval with lower end `c`. -/
theorem code_eq_odd {y : ℝ} {c : ℤ} : code y = 2 * c + 1 ↔ |y - (c + 1 / 2)| < 1 / 2 := by
  have h1 := two_mul_lt_code (n := c) (x := y)
  have h2 := code_lt_two_mul (n := c + 1) (x := y)
  push_cast at h2
  rw [abs_lt]
  constructor
  · intro h
    have h3 := h1.1 (by omega)
    have h4 := h2.1 (by omega)
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨h3, h4⟩
    have h5 := h1.2 (by linarith)
    have h6 := h2.2 (by linarith)
    omega

theorem code_near {y : ℝ} {c : ℤ} (h : |y - (c + 1 / 2)| ≤ 1 / 2) :
    code y = 2 * c ∨ code y = 2 * c + 1 ∨ code y = 2 * c + 2 := by
  obtain ⟨h3, h4⟩ := abs_le.1 h
  have h1 := two_mul_lt_code (n := c + 1) (x := y)
  have h2 := code_lt_two_mul (n := c) (x := y)
  push_cast at h1
  have h5 : ¬ 2 * (c + 1) < code y := by rw [h1]; linarith
  have h6 : ¬ code y < 2 * c := by rw [h2]; linarith
  omega

/-- The point `x` belongs to an open cube or to one of its open faces. -/
def Removed (C : Fin 3 → ℤ) (up : Bool) (a b c : Fin 3) (x : Fin 3 → ℝ) : Prop :=
  code (x b) = 2 * C b + 1 ∧ code (x c) = 2 * C c + 1 ∧
    (2 * C a - if up then 0 else 2) < code (x a) ∧ code (x a) < 2 * C a + if up then 4 else 2

/-- The collapse of a cube in terms of codes. -/
theorem collapse_code {K : Set (Fin 3 → ℝ)} {a b c : Fin 3} (hab : b ≠ a) (hac : c ≠ a)
    (hcov : ∀ i, i = a ∨ i = b ∨ i = c) (C : Fin 3 → ℤ) (up : Bool)
    (hC : ∀ x : Fin 3 → ℝ, (∀ i, code (x i) = 2 * C i ∨ code (x i) = 2 * C i + 1 ∨
      code (x i) = 2 * C i + 2) → x ∈ K)
    (hK : ∀ x ∈ K, code (x b) = 2 * C b + 1 → code (x c) = 2 * C c + 1 →
      code (x a) ≠ 2 * C a + 1 + if up then 2 else -2)
    {r : (Fin 3 → ℝ) → Fin 3 → ℝ} (hr : Continuous r) (hrK : ∀ x, r x ∈ K)
    (hrid : ∀ x ∈ K, r x = x) :
    ∃ r' : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r' ∧
      (∀ x, r' x ∈ K ∧ ¬ Removed C up a b c (r' x)) ∧
      ∀ x ∈ K, ¬ Removed C up a b c x → r' x = x := by
  have hV : ∀ y : ℝ, ((2 * C a - if up then 0 else 2) < code y ∧
      code y < 2 * C a + if up then 4 else 2) ↔
      -(1 / 2) < (if up then 1 else -1 : ℝ) * (y - (C a + 1 / 2)) ∧
        (if up then 1 else -1 : ℝ) * (y - (C a + 1 / 2)) < 3 / 2 := by
    intro y
    cases up
    · have h1 := two_mul_lt_code (n := C a - 1) (x := y)
      have h2 := code_lt_two_mul (n := C a + 1) (x := y)
      push_cast at h1 h2
      simp only [Bool.false_eq_true, ↓reduceIte]
      rw [show 2 * C a - 2 = 2 * (C a - 1) by ring, show 2 * C a + 2 = 2 * (C a + 1) by ring, h1,
        h2]
      constructor <;> rintro ⟨h3, h4⟩ <;> constructor <;> linarith
    · have h1 := two_mul_lt_code (n := C a) (x := y)
      have h2 := code_lt_two_mul (n := C a + 2) (x := y)
      push_cast at h1 h2
      simp only [↓reduceIte, sub_zero]
      rw [show 2 * C a + 4 = 2 * (C a + 2) by ring, h1, h2]
      constructor <;> rintro ⟨h3, h4⟩ <;> constructor <;> linarith
  obtain ⟨r', h1, h2, h3⟩ := collapse_step (K := K) hab hac hcov (fun i ↦ (C i + 1 / 2 : ℝ))
    (σ := if up then 1 else -1) (by cases up <;> simp) (fun x hx ↦ hC x fun i ↦ code_near (hx i))
    (fun x hx hb hc ha ↦ by
      by_contra! h
      refine hK x hx (code_eq_odd.2 hb) (code_eq_odd.2 hc) ?_
      cases up
      · simp only [Bool.false_eq_true, ↓reduceIte] at h ha ⊢
        rw [show 2 * C a + 1 + -2 = 2 * (C a - 1) + 1 by ring, code_eq_odd, abs_lt]
        push_cast
        constructor <;> linarith
      · simp only [↓reduceIte] at h ha ⊢
        rw [show 2 * C a + 1 + 2 = 2 * (C a + 1) + 1 by ring, code_eq_odd, abs_lt]
        push_cast
        constructor <;> linarith) hr hrK hrid
  refine ⟨r', h1, fun x ↦ ⟨(h2 x).1, ?_⟩, fun x hx h ↦ h3 x hx ?_⟩
  · rw [Removed, code_eq_odd, code_eq_odd, hV]
    exact (h2 x).2
  · rwa [Removed, code_eq_odd, code_eq_odd, hV] at h

/-- The points left after some steps. -/
def left (l : List (Z3 × ℕ × Bool)) : Set (Fin 3 → ℝ) := {x | memAfter l (code3 x) = true}

theorem mem_left_append {l : List (Z3 × ℕ × Bool)} {s : Z3 × ℕ × Bool} {x : Fin 3 → ℝ} :
    x ∈ left (l ++ [s]) ↔ x ∈ left l ∧ between (low s) (upp s) (code3 x) = false := by
  simp [left, memAfter, and_assoc]

/-- One step of the collapse. -/
theorem exists_step {l : List (Z3 × ℕ × Bool)} {s : Z3 × ℕ × Bool} (hs : checkStep l s = true)
    (h : ∃ r : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r ∧ (∀ x, r x ∈ left l) ∧
      ∀ x ∈ left l, r x = x) :
    ∃ r : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r ∧ (∀ x, r x ∈ left (l ++ [s])) ∧
      ∀ x ∈ left (l ++ [s]), r x = x := by
  obtain ⟨r, hr, hrK, hrid⟩ := h
  obtain ⟨⟨c0, c1, c2⟩, ax, up⟩ := s
  simp only [checkStep, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true',
    signs, List.mem_cons, List.not_mem_nil, or_false] at hs
  obtain ⟨hax, hC, hK⟩ := hs
  have hC' : ∀ x : Fin 3 → ℝ, (∀ i, code (x i) = 2 * (![c0, c1, c2] i) ∨
      code (x i) = 2 * (![c0, c1, c2] i) + 1 ∨ code (x i) = 2 * (![c0, c1, c2] i) + 2) →
      x ∈ left l := by
    intro x hx
    have h0 := hx 0
    have h1 := hx 1
    have h2 := hx 2
    simp only [Matrix.cons_val] at h0 h1 h2
    have := hC (code (x 0) - (2 * c0 + 1)) (by omega) (code (x 1) - (2 * c1 + 1)) (by omega)
      (code (x 2) - (2 * c2 + 1)) (by omega)
    simp only [add_sub_cancel] at this
    exact this
  have key : ∀ (P : (Fin 3 → ℝ) → Prop),
      (∀ x, between (low ((c0, c1, c2), ax, up)) (upp ((c0, c1, c2), ax, up)) (code3 x) = false ↔
        ¬ P x) →
      (∃ r' : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r' ∧ (∀ x, r' x ∈ left l ∧ ¬ P (r' x)) ∧
        ∀ x ∈ left l, ¬ P x → r' x = x) →
      ∃ r : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r ∧
        (∀ x, r x ∈ left (l ++ [((c0, c1, c2), ax, up)])) ∧
        ∀ x ∈ left (l ++ [((c0, c1, c2), ax, up)]), r x = x := by
    rintro P hP ⟨r', h1, h2, h3⟩
    refine ⟨r', h1, fun x ↦ mem_left_append.2 ⟨(h2 x).1, (hP _).2 (h2 x).2⟩, fun x hx ↦ ?_⟩
    obtain ⟨h4, h5⟩ := mem_left_append.1 hx
    exact h3 x h4 ((hP x).1 h5)
  have hK' : ∀ x ∈ left l, code3 x ≠
      (2 * c0 + 1 + (if ax = 0 then if up then 2 else -2 else 0),
        2 * c1 + 1 + (if ax = 1 then if up then 2 else -2 else 0),
        2 * c2 + 1 + (if ax = 2 then if up then 2 else -2 else 0)) := by
    intro x hx h
    rw [← h] at hK
    exact Bool.false_ne_true (hK.symm.trans hx)
  interval_cases ax
  · refine key _ (fun x ↦ ?_) (collapse_code (a := 0) (b := 1) (c := 2) (by decide) (by decide)
      (by decide) ![c0, c1, c2] up hC' (fun x hx h1 h2 h3 ↦ hK' x hx ?_) hr hrK hrid)
    · rw [← Bool.not_eq_true, not_iff_not]
      cases up <;> simp [between, low, upp, code3, Removed] <;> omega
    · simp only [Matrix.cons_val] at h1 h2 h3
      simp [code3, h1, h2, h3]
  · refine key _ (fun x ↦ ?_) (collapse_code (a := 1) (b := 0) (c := 2) (by decide) (by decide)
      (by decide) ![c0, c1, c2] up hC' (fun x hx h1 h2 h3 ↦ hK' x hx ?_) hr hrK hrid)
    · rw [← Bool.not_eq_true, not_iff_not]
      cases up <;> simp [between, low, upp, code3, Removed] <;> omega
    · simp only [Matrix.cons_val] at h1 h2 h3
      simp [code3, h1, h2, h3]
  · refine key _ (fun x ↦ ?_) (collapse_code (a := 2) (b := 0) (c := 1) (by decide) (by decide)
      (by decide) ![c0, c1, c2] up hC' (fun x hx h1 h2 h3 ↦ hK' x hx ?_) hr hrK hrid)
    · rw [← Bool.not_eq_true, not_iff_not]
      cases up <;> simp [between, low, upp, code3, Removed] <;> omega
    · simp only [Matrix.cons_val] at h1 h2 h3
      simp [code3, h1, h2, h3]

theorem mem_left_nil (x : Fin 3 → ℝ) : x ∈ left [] ↔ inBox (code3 x) = true := by
  simp [left, memAfter]

theorem exists_retraction_take (n : ℕ) (hn : n ≤ 24) :
    ∃ r : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r ∧ (∀ x, r x ∈ left (steps.take n)) ∧
      ∀ x ∈ left (steps.take n), r x = x := by
  induction n with
  | zero =>
    refine ⟨fun x ↦ ![max 0 (min (x 0) 4), max 0 (min (x 1) 3), max 0 (min (x 2) 2)], ?_, ?_, ?_⟩
    · refine continuous_pi fun i ↦ ?_
      have hc : ∀ (j : Fin 3) (t : ℝ), Continuous fun x : Fin 3 → ℝ ↦ max 0 (min (x j) t) :=
        fun j t ↦ by fun_prop
      fin_cases i
      exacts [hc 0 4, hc 1 3, hc 2 2]
    · intro x
      rw [List.take_zero, mem_left_nil, inBox_iff]
      simp
    · intro x hx
      rw [List.take_zero, mem_left_nil, inBox_iff] at hx
      obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5, h6⟩ := hx
      funext i
      fin_cases i <;> simp [*]
  | succ n ih =>
    have h1 : n < steps.length := hn
    have h2 := checkSteps_eq
    rw [checkSteps, List.all_eq_true] at h2
    have h3 := h2 n (List.mem_range.2 hn)
    rw [← List.getElem_eq_getD (h := h1)] at h3
    rw [← List.take_append_getElem h1]
    exact exists_step h3 (ih (by omega))

/-- The complex is a retract of three-space. -/
public theorem exists_retraction : ∃ r : (Fin 3 → ℝ) → Fin 3 → ℝ, Continuous r ∧
    (∀ x, r x ∈ house) ∧ ∀ x ∈ house, r x = x := exists_retraction_take 24 le_rfl

/-- Points of the complex lie in the box. -/
public theorem inBox_of_mem {x : Fin 3 → ℝ} (hx : x ∈ house) :
    (0 ≤ x 0 ∧ x 0 ≤ 4) ∧ (0 ≤ x 1 ∧ x 1 ≤ 3) ∧ 0 ≤ x 2 ∧ x 2 ≤ 2 := by
  have h : memAfter steps (code3 x) = true := hx
  rw [memAfter, Bool.and_eq_true] at h
  exact (inBox_iff x).1 h.1

/-- The complex is compact. -/
public theorem isCompact_house : IsCompact house := by
  obtain ⟨r, hr, hrK, hrid⟩ := exists_retraction
  have hcl : IsClosed house := by
    have : house = {x | r x = x} := by
      ext x
      exact ⟨hrid x, fun h ↦ h ▸ hrK x⟩
    rw [this]
    exact isClosed_eq hr continuous_id
  refine (isCompact_Icc (a := (fun _ ↦ 0 : Fin 3 → ℝ)) (b := fun _ ↦ 4)).of_isClosed_subset hcl ?_
  intro x hx
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4⟩, h5, h6⟩ := inBox_of_mem hx
  constructor <;> intro i <;> fin_cases i <;> simp <;> linarith

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
