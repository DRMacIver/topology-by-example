/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Theorems.OrderRealizationFaceIso
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The order complex of signed coordinates

At each position in a finite linear order place two incomparable signs.
The realization is the boundary of the cross-polytope. Subtracting the
negative weight from the positive one gives the signed coordinates, with
sum of absolute values one. Interchanging the signs negates every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord

/-- A signed coordinate axis. -/
structure Signed (ι : Type*) where
  /-- The underlying coordinate. -/
  axis : ι
  /-- Which of the two rays on this axis to take. -/
  sign : Bool

namespace Signed

variable {ι : Type*}

/-- The axes together with their signs index the vertices. -/
def pairs : ι × Bool ≃ Signed ι where
  toFun x := ⟨x.1, x.2⟩
  invFun x := (x.axis, x.sign)
  left_inv _ := rfl
  right_inv _ := rfl

instance [Fintype ι] : Fintype (Signed ι) := Fintype.ofEquiv _ pairs

variable [LinearOrder ι]

instance : PartialOrder (Signed ι) where
  le x y := x.axis < y.axis ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans x y z h k := by
    rcases h with h | rfl
    · rcases k with k | rfl
      · exact Or.inl (h.trans k)
      · exact Or.inl h
    · exact k
  le_antisymm x y h k :=
    h.elim (fun a ↦ k.elim (fun b ↦ False.elim (a.not_ge b.le)) Eq.symm) id

/-- Reverse every sign. -/
def flip : Signed ι ≃o Signed ι where
  toFun x := ⟨x.axis, !x.sign⟩
  invFun x := ⟨x.axis, !x.sign⟩
  left_inv x := by simp
  right_inv x := by simp
  map_rel_iff' := by
    rintro ⟨i, a⟩ ⟨j, b⟩
    change i < j ∨ Signed.mk i (!a) = Signed.mk j (!b) ↔ i < j ∨ Signed.mk i a = Signed.mk j b
    simp

theorem flip_flip : Function.Involutive (flip (ι := ι)) := flip.left_inv

variable [Fintype ι]

omit [LinearOrder ι] in
/-- The total weight is the sum of the two signs on each axis. -/
theorem sum_pairs (f : Signed ι → ℝ) :
    ∑ v, f v = ∑ i, (f ⟨i, true⟩ + f ⟨i, false⟩) := by
  rw [← Equiv.sum_comp pairs f, Fintype.sum_prod_type]
  simp [pairs]

/-- The signed vector represented by a realization point. -/
def vector (w : Realization (Signed ι)) : EuclideanSpace ℝ ι :=
  WithLp.toLp 2 fun i ↦ w.weight ⟨i, true⟩ - w.weight ⟨i, false⟩

theorem vector_apply (w : Realization (Signed ι)) (i : ι) :
    vector w i = w.weight ⟨i, true⟩ - w.weight ⟨i, false⟩ := rfl

theorem continuous_vector : Continuous (vector (ι := ι)) :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun _ ↦
    (Realization.continuous_weight _).sub (Realization.continuous_weight _))

theorem abs_vector (w : Realization (Signed ι)) (i : ι) :
    |vector w i| = w.weight ⟨i, true⟩ + w.weight ⟨i, false⟩ := by
  rw [vector_apply]
  rcases (w.weight_nonneg ⟨i, true⟩).eq_or_lt with h | h
  · rw [← h, zero_sub, abs_neg, abs_of_nonneg (w.weight_nonneg _), zero_add]
  rcases (w.weight_nonneg ⟨i, false⟩).eq_or_lt with k | k
  · rw [← k, sub_zero, abs_of_nonneg h.le, add_zero]
  have c := w.weight_comparable h k
  change (i < i ∨ Signed.mk i true = Signed.mk i false) ∨
    i < i ∨ Signed.mk i false = Signed.mk i true at c
  simp at c

theorem sum_abs_vector (w : Realization (Signed ι)) : ∑ i, |vector w i| = 1 := by
  simp only [abs_vector, ← sum_pairs w.weight, Realization.sum_weight]

theorem vector_injective : Function.Injective (vector (ι := ι)) := by
  intro w z h
  apply Subtype.ext
  funext v
  obtain ⟨i, b⟩ := v
  have e := congrArg (fun x : EuclideanSpace ℝ ι ↦ x i) h
  have a := abs_vector w i
  rw [h, abs_vector] at a
  change vector w i = vector z i at e
  rw [vector_apply, vector_apply] at e
  change w.weight ⟨i, b⟩ = z.weight ⟨i, b⟩
  cases b <;> linarith

theorem vector_flip (w : Realization (Signed ι)) :
    vector (Realization.map (flip (ι := ι)) w) = -vector w := by
  ext i
  change vector _ i = -(vector w i)
  rw [vector_apply, vector_apply, neg_sub]
  exact congrArg₂ (· - ·) (Realization.map_iso_weight flip w ⟨i, false⟩)
    (Realization.map_iso_weight flip w ⟨i, true⟩)

/-- A vector of unit absolute sum gives a point by recording its positive and negative parts. -/
theorem of_vector (x : EuclideanSpace ℝ ι) (hx : ∑ i, |x i| = 1) :
    ∃ w : Realization (Signed ι), vector w = x := by
  let f (v : Signed ι) := max (if v.sign then x v.axis else -x v.axis) 0
  have ha (i) : f ⟨i, true⟩ + f ⟨i, false⟩ = |x i| := by
    change max (x i) 0 + max (-x i) 0 = _
    rcases le_total 0 (x i) with hi | hi
    · rw [max_eq_left hi, max_eq_right (neg_nonpos.mpr hi), add_zero, abs_of_nonneg hi]
    · rw [max_eq_right hi, max_eq_left (neg_nonneg.mpr hi), zero_add, abs_of_nonpos hi]
  have hc (u v) (hu : 0 < f u) (hv : 0 < f v) : u ≤ v ∨ v ≤ u := by
    obtain ⟨i, a⟩ := u
    obtain ⟨j, b⟩ := v
    rcases lt_trichotomy i j with h | rfl | h
    · exact Or.inl (Or.inl h)
    · cases a <;> cases b
      · exact Or.inl le_rfl
      · simp [f] at hu hv
        linarith
      · simp [f] at hu hv
        linarith
      · exact Or.inl le_rfl
    · exact Or.inr (Or.inl h)
  let w : Realization (Signed ι) :=
    ⟨f, fun _ ↦ le_max_right _ _, by rw [sum_pairs]; simp only [ha, hx], fun _ _ ↦ hc _ _⟩
  refine ⟨w, ?_⟩
  ext i
  change max (x i) 0 - max (-x i) 0 = x i
  rcases le_total 0 (x i) with hi | hi
  · rw [max_eq_left hi, max_eq_right (neg_nonpos.mpr hi), sub_zero]
  · rw [max_eq_right hi, max_eq_left (neg_nonneg.mpr hi), zero_sub, neg_neg]

end Signed

end TopologyByExample.McCord
