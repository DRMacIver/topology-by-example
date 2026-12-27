/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationLayers
public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Barycentric subdivision of a finite order complex

The vertex for a nonempty face goes to its barycentre. Extending over
flags gives the homeomorphism from the realization of the face order to
the original realization. The nested-layer decomposition proves both
surjectivity and injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

variable {P : Type*} [PartialOrder P] [Fintype P]

namespace Face

open Classical in
/-- The number of vertices of a face, considered as a real number. -/
def size (A : Face P) : ℝ := ∑ i, if i ∈ A.vertices then 1 else 0

theorem size_pos (A : Face P) : 0 < A.size := by
  obtain ⟨i, hi⟩ := A.nonempty
  exact Finset.sum_pos' (fun j _ ↦ by split <;> simp)
    ⟨i, Finset.mem_univ _, by simp only [hi, ↓reduceIte, zero_lt_one]⟩

/-- A face's thickness contributes once per vertex of the face. -/
theorem sum_height (u : Face P → ℝ) : ∑ i, height u i = ∑ A, u A * A.size := by
  classical
  unfold height size
  rw [Finset.sum_comm]
  simp only [Finset.mul_sum, mul_ite, mul_one, mul_zero]

/-- Divide each mass by the number of vertices sharing it. -/
def layers (w : Realization (Face P)) (A : Face P) : ℝ := w.weight A / A.size

theorem layers_pos (w : Realization (Face P)) (A : Face P) :
    0 < layers w A ↔ 0 < w.weight A := div_pos_iff_of_pos_right A.size_pos

theorem nested_layers (w : Realization (Face P)) : Layers (layers w) where
  nonneg A := div_nonneg (w.weight_nonneg _) A.size_pos.le
  nested _ _ ha hb := w.weight_comparable ((layers_pos _ _).mp ha) ((layers_pos _ _).mp hb)

theorem Layers.comparable {u : Face P → ℝ} (hu : Layers u) {i j : P}
    (hi : 0 < height u i) (hj : 0 < height u j) : i ≤ j ∨ j ≤ i := by
  obtain ⟨A, ha, hi⟩ := (hu.height_pos _).mp hi
  obtain ⟨B, hb, hj⟩ := (hu.height_pos _).mp hj
  rcases hu.nested ha hb with h | h
  · exact B.comparable (le_iff.mp h hi) hj
  · exact A.comparable hi (le_iff.mp h hj)

/-- The geometric barycentric subdivision map. -/
def barycentric : C(Realization (Face P), Realization P) where
  toFun w := ⟨height (layers w), by
    refine ⟨fun i ↦ Finset.sum_nonneg fun A _ ↦ ?_, ?_,
      fun _ _ ↦ (nested_layers w).comparable⟩
    · split <;> first | exact (nested_layers w).nonneg _ | exact le_rfl
    · rw [sum_height]
      simp only [layers, div_mul_cancel₀ _ (size_pos _).ne', sum_weight]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ continuous_finsetSum _ fun A _ ↦ ?_) _
    by_cases h : i ∈ A.vertices
    · simp only [h, ↓reduceIte]
      exact (continuous_weight A).div_const _
    · simp only [h, ↓reduceIte]
      exact continuous_const

theorem barycentric_weight (w : Realization (Face P)) (i : P) :
    (barycentric w).weight i = height (layers w) i := rfl

theorem barycentric_injective : Function.Injective (barycentric (P := P)) := by
  intro w z h
  have he := (nested_layers w).unique (nested_layers z) (congrArg Subtype.val h)
  refine Subtype.ext (funext fun A ↦ ?_)
  exact (div_left_inj₀ (size_pos A).ne').mp (congrFun he A)

theorem barycentric_surjective : Function.Surjective (barycentric (P := P)) := by
  intro x
  obtain ⟨u, hu, hx⟩ := exists_layers x.weight x.weight_nonneg (fun _ _ ↦ x.weight_comparable)
  let w : Realization (Face P) :=
    ⟨fun A ↦ u A * A.size, fun A ↦ mul_nonneg (hu.nonneg _) A.size_pos.le,
      by rw [← sum_height, hx, sum_weight],
      fun A B ha hb ↦ hu.nested ((mul_pos_iff_of_pos_right A.size_pos).mp ha)
        ((mul_pos_iff_of_pos_right B.size_pos).mp hb)⟩
  have e : layers w = u := funext fun A ↦ mul_div_cancel_right₀ _ A.size_pos.ne'
  exact ⟨w, Subtype.ext (congrArg height e |>.trans hx)⟩

end Face

/-- Barycentric subdivision leaves the geometric realization unchanged. -/
def subdivision (P : Type*) [PartialOrder P] [Fintype P] :
    Realization (Face P) ≃ₜ Realization P := by
  have : CompactSpace (Realization (Face P)) := compactSpace_realization
  have : T2Space (Realization P) := t2Space
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨Face.barycentric_injective, Face.barycentric_surjective⟩)
    Face.barycentric.continuous

theorem subdivision_apply (w : Realization (Face P)) : subdivision P w = Face.barycentric w :=
  rfl

end TopologyByExample.McCord.Realization
