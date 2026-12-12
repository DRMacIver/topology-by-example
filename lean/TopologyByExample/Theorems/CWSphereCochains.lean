/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Rational singular cochains

In positive degrees the cochain complex dual to rational singular chains is
exact precisely when rational homology vanishes. We work with functions on
singular simplices and record the low-dimensional coboundaries explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity Set

namespace TopologyByExample.CWComplexes.Cochain

/-- A singular simplex. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

variable {X : Type*} [TopologicalSpace X] {n m : ℕ}

/-- Rational cochains as functions on simplices. -/
abbrev Co (X : Type*) [TopologicalSpace X] (n : ℕ) := Simplex X n → ℚ

/-- The linear functional corresponding to a cochain. -/
def eval (c : Co X n) : ConcreteChain ℚ X n →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id (c s)

/-- A single simplex contributes its coefficient times its cochain value. -/
@[simp]
lemma eval_single (c : Co X n) (s : Simplex X n) (r : ℚ) :
    eval c (Finsupp.single s r) = r * c s := by
  simp [eval]

/-- Every linear functional is determined by its values on individual simplices. -/
lemma eval_coord (f : ConcreteChain ℚ X n →ₗ[ℚ] ℚ) :
    eval (fun s ↦ f (Finsupp.single s 1)) = f := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, eval_single]
  rw [← smul_eq_mul, ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- The singular coboundary operator. -/
def δ (c : Co X n) : Co X (n + 1) :=
  fun s ↦ eval c (concreteBoundary ℚ X n (Finsupp.single s 1))

/-- The coboundary is dual to the boundary. -/
lemma eval_δ (c : Co X n) : eval (δ c) = (eval c).comp (concreteBoundary ℚ X n) :=
  eval_coord ((eval c).comp (concreteBoundary ℚ X n))

/-- Cocycles annihilate boundaries. -/
lemma δ_eq_zero_iff (c : Co X n) :
    δ c = 0 ↔ LinearMap.range (concreteBoundary ℚ X n) ≤ LinearMap.ker (eval c) := by
  constructor
  · rintro h _ ⟨z, rfl⟩
    change (eval c).comp (concreteBoundary ℚ X n) z = 0
    rw [← eval_δ, h]
    exact LinearMap.congr_fun (eval_coord (0 : ConcreteChain ℚ X (n + 1) →ₗ[ℚ] ℚ)) z
  · exact fun h ↦ funext fun _ ↦ h ⟨_, rfl⟩

private lemma factor {V W : Type*} [AddCommGroup V] [Module ℚ V]
    [AddCommGroup W] [Module ℚ W] (f : V →ₗ[ℚ] W) (g : V →ₗ[ℚ] ℚ)
    (h : LinearMap.ker f ≤ LinearMap.ker g) : ∃ k : W →ₗ[ℚ] ℚ, k.comp f = g := by
  obtain ⟨i, hi⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨k, hk⟩ := (g.comp i).exists_extend
  refine ⟨k, LinearMap.ext fun x ↦ ?_⟩
  have ha : f (i (f.rangeRestrict x)) = f x :=
    congrArg Subtype.val (LinearMap.congr_fun hi (f.rangeRestrict x))
  have hb : g (i (f.rangeRestrict x) - x) = 0 :=
    h (by rw [LinearMap.mem_ker, map_sub, ha, sub_self])
  rw [map_sub, sub_eq_zero] at hb
  exact (LinearMap.congr_fun hk (f.rangeRestrict x)).trans hb

/-- Over the rationals, vanishing in positive degree makes every cocycle exact. -/
theorem primitive (h : Subsingleton (SingularHomology ℚ X (n + 1)))
    (c : Co X (n + 1)) (hc : δ c = 0) : ∃ b : Co X n, δ b = c := by
  have hs := (singularHomologySuccEquivConcrete ℚ X n).symm.toEquiv.subsingleton
  have hker : LinearMap.ker (concreteBoundary ℚ X n) ≤ LinearMap.ker (eval c) := by
    intro z hz
    apply (δ_eq_zero_iff c).mp hc
    have hm := (concreteHSucc_mk_eq_iff ℚ n (⟨z, hz⟩ : concreteZSucc ℚ X n) 0).mp
      (Subsingleton.elim _ _)
    simpa using hm
  obtain ⟨k, hk⟩ := factor _ _ hker
  refine ⟨fun s ↦ k (Finsupp.single s 1), funext fun s ↦ ?_⟩
  rw [δ, eval_coord]
  exact (LinearMap.congr_fun hk (Finsupp.single s 1)).trans (by simp)

/-- A nonzero positive-degree homology group is detected by a cocycle on a cycle. -/
theorem detect (h : Nontrivial (SingularHomology ℚ X (n + 1))) :
    ∃ (c : Co X (n + 1)) (z : concreteZSucc ℚ X n), δ c = 0 ∧ eval c z.val ≠ 0 := by
  have := (singularHomologySuccEquivConcrete ℚ X n).symm.toEquiv.nontrivial
  obtain ⟨x, hx⟩ := exists_ne (0 : ConcreteHSucc ℚ X n)
  obtain ⟨z, rfl⟩ := (concreteBSucc ℚ X n).mkQ_surjective x
  have hn : z.val ∉ LinearMap.range (concreteBoundary ℚ X (n + 1)) := by
    intro hz
    apply hx
    apply (concreteHSucc_mk_eq_iff ℚ n z 0).mpr
    simpa using hz
  obtain ⟨f, hf, hk⟩ := Submodule.exists_le_ker_of_notMem hn
  refine ⟨fun s ↦ f (Finsupp.single s 1), z, ?_, ?_⟩
  · rw [δ_eq_zero_iff, eval_coord]
    exact hk
  · rw [eval_coord]
    exact hf

/-- Evaluation on a cycle annihilates coboundaries. -/
lemma eval_cycle (z : concreteZSucc ℚ X n) (b : Co X n) : eval (δ b) z.val = 0 := by
  rw [eval_δ, LinearMap.comp_apply, LinearMap.mem_ker.mp z.property, map_zero]

/-- Evaluation on a fixed cycle as a linear functional on cochains. -/
def pair (z : concreteZSucc ℚ X n) : Co X (n + 1) →ₗ[ℚ] ℚ where
  toFun c := eval c z.val
  map_add' f g := by
    have h : eval (f + g) = eval f + eval g := by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
      simp [mul_add]
    rw [h]
    rfl
  map_smul' r f := by
    have h : eval (r • f) = r • eval f := by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun t ↦ ?_
      simp [mul_left_comm]
    rw [h]
    rfl

/-- The relation satisfied by a functional arising from a cycle. -/
theorem pair_δ (z : concreteZSucc ℚ X n) (b : Co X n) : pair z (δ b) = 0 :=
  eval_cycle z b

/-- Restriction to an ordered list of vertices, allowing repetitions. -/
def sub (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1)) : Simplex X m :=
  s.comp ⟨StdSimplex.map i, StdSimplex.continuous_map ℝ i⟩

/-- Successive restrictions compose. -/
lemma sub_sub {k : ℕ} (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (j : Fin (k + 1) → Fin (m + 1)) : sub (sub s i) j = sub s (i ∘ j) := by
  ext x
  simp [sub, StdSimplex.map_comp]

/-- Restriction along the identity does nothing. -/
lemma sub_id (s : Simplex X n) : sub s id = s := by
  ext x
  simp [sub]

/-- The coboundary is the alternating sum of the face values. -/
lemma δ_apply (c : Co X n) (s : Simplex X (n + 1)) :
    δ c s = ∑ i : Fin (n + 2), (-1 : ℚ) ^ i.val * c (sub s i.succAbove) := by
  simp [δ, stdFaceMap, sub]

/-- Coboundary in degree 0. -/
lemma delta0 (c : Co X 0) (s : Simplex X 1) :
    δ c s = c (sub s ![1]) - c (sub s ![0]) := by
  have h0 : (Fin.succAbove (0 : Fin 2)) = ![1] := by decide
  have h1 : (Fin.succAbove (1 : Fin 2)) = ![0] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1]
  ring

/-- Coboundary in degree 1. -/
lemma delta1 (c : Co X 1) (s : Simplex X 2) :
    δ c s = c (sub s ![1, 2]) - c (sub s ![0, 2]) +
      c (sub s ![0, 1]) := by
  have h0 : (Fin.succAbove (0 : Fin 3)) = ![1, 2] := by decide
  have h1 : (Fin.succAbove (1 : Fin 3)) = ![0, 2] := by decide
  have h2 : (Fin.succAbove (2 : Fin 3)) = ![0, 1] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2]
  ring

/-- Coboundary in degree 2. -/
lemma delta2 (c : Co X 2) (s : Simplex X 3) :
    δ c s = c (sub s ![1, 2, 3]) - c (sub s ![0, 2, 3]) +
      c (sub s ![0, 1, 3]) - c (sub s ![0, 1, 2]) := by
  have h0 : (Fin.succAbove (0 : Fin 4)) = ![1, 2, 3] := by decide
  have h1 : (Fin.succAbove (1 : Fin 4)) = ![0, 2, 3] := by decide
  have h2 : (Fin.succAbove (2 : Fin 4)) = ![0, 1, 3] := by decide
  have h3 : (Fin.succAbove (3 : Fin 4)) = ![0, 1, 2] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3]
  ring

/-- Coboundary in degree 3. -/
lemma delta3 (c : Co X 3) (s : Simplex X 4) :
    δ c s = c (sub s ![1, 2, 3, 4]) - c (sub s ![0, 2, 3, 4]) +
      c (sub s ![0, 1, 3, 4]) - c (sub s ![0, 1, 2, 4]) +
      c (sub s ![0, 1, 2, 3]) := by
  have h0 : (Fin.succAbove (0 : Fin 5)) = ![1, 2, 3, 4] := by decide
  have h1 : (Fin.succAbove (1 : Fin 5)) = ![0, 2, 3, 4] := by decide
  have h2 : (Fin.succAbove (2 : Fin 5)) = ![0, 1, 3, 4] := by decide
  have h3 : (Fin.succAbove (3 : Fin 5)) = ![0, 1, 2, 4] := by decide
  have h4 : (Fin.succAbove (4 : Fin 5)) = ![0, 1, 2, 3] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3, h4]
  ring

/-- Coboundary in degree 4. -/
lemma delta4 (c : Co X 4) (s : Simplex X 5) :
    δ c s = c (sub s ![1, 2, 3, 4, 5]) - c (sub s ![0, 2, 3, 4, 5]) +
      c (sub s ![0, 1, 3, 4, 5]) - c (sub s ![0, 1, 2, 4, 5]) +
      c (sub s ![0, 1, 2, 3, 5]) - c (sub s ![0, 1, 2, 3, 4]) := by
  have h0 : (Fin.succAbove (0 : Fin 6)) = ![1, 2, 3, 4, 5] := by decide
  have h1 : (Fin.succAbove (1 : Fin 6)) = ![0, 2, 3, 4, 5] := by decide
  have h2 : (Fin.succAbove (2 : Fin 6)) = ![0, 1, 3, 4, 5] := by decide
  have h3 : (Fin.succAbove (3 : Fin 6)) = ![0, 1, 2, 4, 5] := by decide
  have h4 : (Fin.succAbove (4 : Fin 6)) = ![0, 1, 2, 3, 5] := by decide
  have h5 : (Fin.succAbove (5 : Fin 6)) = ![0, 1, 2, 3, 4] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3, h4, h5]
  ring

/-- Composition with a vector of length 1. -/
lemma comp1 {α β : Type*} (f : α → β) (a : α) :
    f ∘ ![a] = ![f a] := by
  funext i
  fin_cases i
  rfl

/-- Composition with a vector of length 2. -/
lemma comp2 {α β : Type*} (f : α → β) (a b : α) :
    f ∘ ![a, b] = ![f a, f b] := by
  funext i
  fin_cases i <;> rfl

/-- Composition with a vector of length 3. -/
lemma comp3 {α β : Type*} (f : α → β) (a b c : α) :
    f ∘ ![a, b, c] = ![f a, f b, f c] := by
  funext i
  fin_cases i <;> rfl

/-- Composition with a vector of length 4. -/
lemma comp4 {α β : Type*} (f : α → β) (a b c d : α) :
    f ∘ ![a, b, c, d] = ![f a, f b, f c, f d] := by
  funext i
  fin_cases i <;> rfl

end TopologyByExample.CWComplexes.Cochain
