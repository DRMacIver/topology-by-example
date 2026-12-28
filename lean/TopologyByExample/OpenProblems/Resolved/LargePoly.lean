/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeChoice
public import Mathlib.Algebra.MvPolynomial.Variables
public import Mathlib.Algebra.MvPolynomial.Supported

/-!
# Polynomials in the members of a ladder family

Polynomials in the members of a family of functions on the cube are uniformly continuous with
respect to these members, and they do not change if the family is changed at other indices.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type} {g g' : Ω → (Ω → I) → ℝ} {B : Set Ω}

/-- The value of a polynomial in the members of the family. -/
noncomputable def val (g : Ω → (Ω → I) → ℝ) (p : MvPolynomial (Ω × Bool) ℝ) (x : Ω → I) : ℝ :=
  MvPolynomial.eval (fun i => Fam g i x) p

/-- The truncation of a number to the interval [0, 1]. -/
def cut (t : ℝ) : ℝ := max 0 (min 1 t)

theorem cut_nonneg (t : ℝ) : 0 ≤ cut t := le_max_left _ _

theorem cut_le_one (t : ℝ) : cut t ≤ 1 := max_le zero_le_one (min_le_left _ _)

theorem abs_cut_sub_le (s t : ℝ) : |cut s - cut t| ≤ |s - t| := by
  refine (abs_max_sub_max_le_max _ _ _ _).trans ?_
  rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)]
  refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
  rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)]

theorem val_congr {p : MvPolynomial (Ω × Bool) ℝ} {x y : Ω → I}
    (h : ∀ i ∈ p.vars, Fam g i x = Fam g' i y) : val g p x = val g' p y :=
  MvPolynomial.eval₂Hom_congr' rfl (fun i hi _ => h i hi) rfl

theorem fam_congr {i : Ω × Bool} (h : g i.1 = g' i.1) : Fam g i = Fam g' i := by
  obtain ⟨b, t⟩ := i
  cases t
  · exact h
  · rfl

theorem UCont.congr {f : (Ω → I) → ℝ} (h : UCont g B f) (hg : ∀ b ∈ B, g b = g' b) :
    UCont g' B f := by
  intro ε hε
  obtain ⟨H, h1, δ, hδ, h2⟩ := h ε hε
  refine ⟨H, h1, δ, hδ, fun x y hxy => h2 x y fun i hi => ?_⟩
  rw [fam_congr (hg i.1 (h1 i hi))]
  exact hxy i hi

theorem UCont.mul_of_bound {f f' : (Ω → I) → ℝ} (h : UCont g B f) (h' : UCont g B f') {c c' : ℝ}
    (hf : ∀ x, |f x| ≤ c) (hf' : ∀ x, |f' x| ≤ c') : UCont g B fun x => f x * f' x := by
  classical
  intro ε hε
  let C := max 1 (max c c')
  have hC : 0 < C := one_pos.trans_le (le_max_left _ _)
  have hcC : c ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have hcC' : c' ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  obtain ⟨H, h1, δ, hδ, h2⟩ := h (ε / (2 * C)) (by positivity)
  obtain ⟨H', h1', δ', hδ', h2'⟩ := h' (ε / (2 * C)) (by positivity)
  refine ⟨H ∪ H', h1.union h1', min δ δ', lt_min hδ hδ', fun x y hxy => ?_⟩
  have h3 := h2 x y (hxy.mono Finset.subset_union_left (min_le_left _ _))
  have h4 := h2' x y (hxy.mono Finset.subset_union_right (min_le_right _ _))
  have h5 : f x * f' x - f y * f' y = f x * (f' x - f' y) + (f x - f y) * f' y := by ring
  rw [h5]
  refine (abs_add_le _ _).trans_lt ?_
  rw [abs_mul, abs_mul]
  have h6 := mul_le_mul_of_nonneg_right ((hf x).trans hcC) (abs_nonneg (f' x - f' y))
  have h7 := mul_le_mul_of_nonneg_left ((hf' y).trans hcC') (abs_nonneg (f x - f y))
  rw [lt_div_iff₀ (by positivity)] at h3 h4
  linarith

theorem uCont_val (hg : ∀ i x, Fam g i x ∈ Icc (0 : ℝ) 1) {p : MvPolynomial (Ω × Bool) ℝ}
    (hp : Within B p.vars) : UCont g B (val g p) := by
  have h1 : p ∈ MvPolynomial.supported ℝ {i : Ω × Bool | i.1 ∈ B} :=
    MvPolynomial.mem_supported.mpr fun i hi => hp i hi
  rw [MvPolynomial.supported_eq_adjoin_X] at h1
  suffices h : UCont g B (val g p) ∧ ∃ c, ∀ x, |val g p x| ≤ c from h.1
  clear hp
  induction h1 using Algebra.adjoin_induction with
  | mem p hp =>
    obtain ⟨i, hi, rfl⟩ := hp
    have h2 : val g (MvPolynomial.X i) = Fam g i := funext fun x => MvPolynomial.eval_X i
    rw [h2]
    refine ⟨uCont_fam hi, 1, fun x => ?_⟩
    rw [abs_of_nonneg (hg i x).1]
    exact (hg i x).2
  | algebraMap r =>
    have h2 : val g (algebraMap ℝ _ r) = fun _ => r := funext fun x => MvPolynomial.eval_C r
    rw [h2]
    exact ⟨uCont_const r, |r|, fun _ => le_rfl⟩
  | add p q _ _ hp hq =>
    have h2 : val g (p + q) = fun x => val g p x + val g q x := funext fun x => map_add _ _ _
    rw [h2]
    obtain ⟨h3, c, hc⟩ := hp
    obtain ⟨h4, c', hc'⟩ := hq
    exact ⟨h3.add h4, c + c', fun x => (abs_add_le _ _).trans (add_le_add (hc x) (hc' x))⟩
  | mul p q _ _ hp hq =>
    have h2 : val g (p * q) = fun x => val g p x * val g q x := funext fun x => map_mul _ _ _
    rw [h2]
    obtain ⟨h3, c, hc⟩ := hp
    obtain ⟨h4, c', hc'⟩ := hq
    refine ⟨h3.mul_of_bound h4 hc hc', c * c', fun x => ?_⟩
    rw [abs_mul]
    exact mul_le_mul (hc x) (hc' x) (abs_nonneg _) ((abs_nonneg _).trans (hc x))

theorem UCont.cut {f : (Ω → I) → ℝ} (h : UCont g B f) : UCont g B fun x => cut (f x) := by
  intro ε hε
  obtain ⟨H, h1, δ, hδ, h2⟩ := h ε hε
  exact ⟨H, h1, δ, hδ, fun x y hxy => (abs_cut_sub_le _ _).trans_lt (h2 x y hxy)⟩

theorem dependsOn_val (hB : Dep g B) {p : MvPolynomial (Ω × Bool) ℝ} (hp : Within B p.vars) :
    DependsOn (val g p) B := fun _ _ hxy => val_congr fun i hi => hB i (hp i hi) hxy

/-- The set of the points at which a polynomial in the members of the family is positive. -/
def Pos (g : Ω → (Ω → I) → ℝ) (p : MvPolynomial (Ω × Bool) ℝ) : Set (Ω → I) := {x | 0 < val g p x}

theorem setDep_pos (hB : Dep g B) {p : MvPolynomial (Ω × Bool) ℝ} (hp : Within B p.vars) :
    SetDep B (Pos g p) := fun x y hxy hx => by
  have h : val g p x = val g p y := dependsOn_val hB hp hxy
  change 0 < val g p y
  rw [← h]
  exact hx

theorem setDep_biUnion {ι : Type} {M : Set ι} {U : ι → Set (Ω → I)} (h : ∀ i ∈ M, SetDep B (U i)) :
    SetDep B (⋃ i ∈ M, U i) := by
  intro x y hxy hx
  simp only [mem_iUnion] at hx ⊢
  obtain ⟨i, hi, hx⟩ := hx
  exact ⟨i, hi, h i hi x y hxy hx⟩

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
