/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTupleChains
public import Mathlib.Order.Fin.Tuple
public import Mathlib.LinearAlgebra.Finsupp.Supported

/-!
# Ordered labels on singular simplices

Coning the boundary at the least vertex label, discarding repetitions, gives a
chain map supported on strictly increasing tuples. A simplex labelled with fewer
labels than vertices therefore maps to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Lefschetz

variable {A : Type*} [LinearOrder A]

/-- Extend a function on basis elements by linearity. -/
def extend {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V) :
    (I →₀ ℚ) →ₗ[ℚ] V :=
  Finsupp.lsum ℚ fun i ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ).smulRight (f i)

@[simp]
theorem extend_single {I V : Type*} [AddCommGroup V] [Module ℚ V] (f : I → V)
    (i : I) (c : ℚ) : extend f (Finsupp.single i c) = c • f i := by
  simp only [extend, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

theorem lift_support {I J : Type*} {s : Set J} (f : (I →₀ ℚ) →ₗ[ℚ] (J →₀ ℚ))
    (c : I →₀ ℚ) (h : ∀ i ∈ c.support, f (Finsupp.single i 1) ∈ Finsupp.supported ℚ ℚ s) :
    f c ∈ Finsupp.supported ℚ ℚ s := by
  have he : f c = ∑ i ∈ c.support, c i • f (Finsupp.single i 1) := by
    simp_rw [← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one, ← map_sum]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he]
  exact Submodule.sum_mem _ fun i hi ↦ Submodule.smul_mem _ _ (h i hi)

/-- Cone with a repeated or out-of-order initial vertex suppressed. -/
def cone (a : A) (n : ℕ) : K A n →ₗ[ℚ] K A (n + 1) :=
  extend fun w ↦ if ∀ i, a < w i then Finsupp.single (Fin.cons a w) 1 else 0

private theorem cone_eq (a : A) {n : ℕ} (w : Fin n → A) (r : ℚ) (h : ∀ i, a < w i) :
    cone a n (Finsupp.single w r) = prepend a n (Finsupp.single w r) := by
  simp [cone, h, prepend_single, Finsupp.smul_single]

private theorem cone_prepend (a : A) (n : ℕ) (c : K A n) :
    cone a (n + 1) (prepend a n c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single w r =>
    have h : ¬∀ i, a < (Fin.cons a w : Fin (n + 1) → A) i := fun he ↦ by simpa using he 0
    simp [prepend_single, cone, h]

private theorem cone_boundary (a : A) {n : ℕ} (w : Fin (n + 1) → A) (r : ℚ)
    (h : StrictMono w) (ha : ∀ i, a ≤ w i) :
    del (n + 1) (cone a (n + 1) (Finsupp.single w r)) =
      Finsupp.single w r - cone a n (del n (Finsupp.single w r)) := by
  by_cases he : a = w 0
  · have ht : ∀ i, a < Fin.tail w i := fun i ↦ he ▸ h (Fin.succ_pos i)
    have hw : w = Fin.cons a (Fin.tail w) := by rw [he, Fin.cons_self_tail]
    conv => lhs; rw [hw, ← prepend_single, cone_prepend, map_zero]
    symm
    apply sub_eq_zero.mpr
    conv_rhs => rw [hw, ← prepend_single]
    cases n with
    | zero =>
      rw [del_prepend_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
    | succ m =>
      rw [del_prepend, map_sub, cone_prepend, sub_zero, cone_eq _ _ _ ht, prepend_single, ← hw]
  have ht : ∀ i, a < w i := fun i ↦ (lt_of_le_of_ne (ha 0) he).trans_le
    (h.monotone (Fin.zero_le i))
  rw [cone_eq a w r ht, del_prepend, del_single, map_sum, map_sum]
  simp only [map_smul]
  congr 1
  exact Finset.sum_congr rfl fun i _ ↦ congrArg (_ • ·)
    (cone_eq a (w ∘ i.succAbove) r (fun j ↦ ht _)).symm

private def Sorted (A : Type*) [LinearOrder A] (n : ℕ) (S : Set A) :=
  Finsupp.supported ℚ ℚ {w : Fin n → A | StrictMono w ∧ ∀ i, w i ∈ S}

private theorem cone_sorted {a : A} {n : ℕ} {S : Set A} (ha : a ∈ S)
    (c : K A n) (hc : c ∈ Sorted A n S) :
    cone a n c ∈ Sorted A (n + 1) S := by
  apply lift_support
  intro w hw
  obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
  rw [cone, extend_single, one_smul]
  split_ifs with hlt
  · apply Finsupp.single_mem_supported
    exact ⟨Fin.strictMono_cons.mpr ⟨hlt, h⟩, fun i ↦ by cases i using Fin.cases <;> simp [ha, hs]⟩
  · exact Submodule.zero_mem _

private theorem cone_fill {a : A} {n : ℕ} {S : Set A} (ha : ∀ b ∈ S, a ≤ b)
    (c : K A (n + 1)) (hc : c ∈ Sorted A (n + 1) S) (hz : del n c = 0) :
    del (n + 1) (cone a (n + 1) c) = c := by
  suffices he : del (n + 1) (cone a (n + 1) c) = c - cone a n (del n c) by
    simpa [hz] using he
  have hsum : ∑ w ∈ c.support, Finsupp.single w (c w) = c := Finsupp.sum_single c
  conv_lhs => rw [← hsum, map_sum, map_sum]
  have hf : ∀ w ∈ c.support, del (n + 1) (cone a (n + 1) (Finsupp.single w (c w))) =
      Finsupp.single w (c w) - cone a n (del n (Finsupp.single w (c w))) := by
    intro w hw
    obtain ⟨h, hs⟩ := (Finsupp.mem_supported ℚ c).mp hc (show w ∈ c.support from hw)
    exact cone_boundary a w _ h fun i ↦ ha _ (hs i)
  rw [Finset.sum_congr rfl hf]
  rw [Finset.sum_sub_distrib, ← map_sum, ← map_sum, hsum]

variable {X : Type*} [TopologicalSpace X] (v : X → A)

/-- Singular simplex of degree `n`. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- Labels on the image of a singular simplex. -/
def labels {n : ℕ} (s : Simplex X n) : Set A := Set.range (v ∘ s)

/-- The least label occurring on the simplex exists. -/
theorem least [Finite A] {n : ℕ} (s : Simplex X n) :
    ∃ a ∈ labels v s, ∀ b ∈ labels v s, a ≤ b  := by
    classical
    let t := (Set.toFinite (labels v s)).toFinset
    have hm (a : A) : a ∈ t ↔ a ∈ labels v s := by simp [t]
    have ht : t.Nonempty := ⟨v (s (.single 0)), (hm _).mpr ⟨_, rfl⟩⟩
    exact ⟨t.min' ht, (hm _).mp (t.min'_mem ht),
      fun b hb ↦ t.min'_le b ((hm _).mpr hb)⟩

variable [Finite A]

/-- Label a singular simplex by coning the labelled boundary at the least label. -/
def label : ∀ n, ConcreteChain ℚ X n →ₗ[ℚ] K A (n + 1)
  | 0 => extend fun s ↦ Finsupp.single (fun _ ↦ v (s (.single 0))) 1
  | n + 1 => extend fun s ↦ cone (least v s).choose (n + 1)
      (label n (concreteBoundary ℚ X n (Finsupp.single s 1)))

/-- Labelling respects augmentation. -/
theorem label_zero (s : Simplex X 0) (r : ℚ) :
    del 0 (label v 0 (Finsupp.single s r)) = Finsupp.single Fin.elim0 r := by
  rw [label, extend_single, map_smul, del_single, Fin.sum_univ_one]
  simp only [Fin.val_zero, pow_zero, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  congr 1
  exact Subsingleton.elim _ _

private theorem faces_sorted {n : ℕ} (s : Simplex X (n + 1))
    (ih : ∀ t : Simplex X n,
      label v n (Finsupp.single t 1) ∈ Sorted A (n + 1) (labels v t)) :
    label v n (concreteBoundary ℚ X n (Finsupp.single s 1)) ∈ Sorted A (n + 1) (labels v s) := by
    rw [concreteBoundary_single, map_sum]
    refine Submodule.sum_mem _ fun i _ ↦ ?_
    rw [map_smul]
    refine Submodule.smul_mem _ _ ?_
    have hi := ih (s.comp (stdFaceMap i))
    refine Finsupp.supported_mono (M := ℚ) (R := ℚ) ?_ hi
    rintro w ⟨h, hw⟩
    refine ⟨h, fun j ↦ ?_⟩
    obtain ⟨x, hx⟩ := hw j
    exact ⟨stdFaceMap i x, hx⟩

private theorem label_sorted (n : ℕ) (s : Simplex X n) :
    label v n (Finsupp.single s 1) ∈ Sorted A (n + 1) (labels v s) := by
  induction n with
  | zero =>
    rw [label, extend_single, one_smul]
    exact Finsupp.single_mem_supported _ _ ⟨fun i j hij ↦ by omega, fun _ ↦ ⟨.single 0, rfl⟩⟩
  | succ n ih =>
    rw [label, extend_single, one_smul]
    exact cone_sorted (least v s).choose_spec.1 _ (faces_sorted v s ih)

/-- The labelling map takes faces to the alternating boundary. -/
theorem del_label (n : ℕ) (c : ConcreteChain ℚ X (n + 1)) :
    del (n + 1) (label v (n + 1) c) = label v n (concreteBoundary ℚ X n c) := by
  induction n with
  | _ =>
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
    | single s r =>
      have he : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by
        rw [Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [he, map_smul, map_smul, map_smul, map_smul]
      conv_lhs => rw [label, extend_single, one_smul]
      congr 1
      apply cone_fill (least v s).choose_spec.2 _ (faces_sorted v s (label_sorted v _))
      first
      | rw [concreteBoundary_single, Fin.sum_univ_two, map_add, map_add, map_smul, map_smul,
          map_smul, map_smul, label_zero, label_zero]; simp
      | rename_i m ih
        rw [ih, ← LinearMap.comp_apply (concreteBoundary ℚ X m),
          concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]


/-- Each output tuple is strictly increasing and draws its labels from the simplex. -/
theorem label_support {n : ℕ} (s : Simplex X n) {w : Fin (n + 1) → A}
    (h : w ∈ (label v n (Finsupp.single s 1)).support) :
    StrictMono w ∧ ∀ i, w i ∈ labels v s :=
  (Finsupp.mem_supported ℚ _).mp (label_sorted v n s) h

end TopologyByExample.CWComplexes.Lefschetz
