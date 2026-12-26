/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.LeafSum
public import TopologyByExample.Theorems.Banach.Unitary.KernelAction

/-!
# A positive kernel from any family of contractions

Induct on the sum of word lengths, removing a leaf at each step.
This gives a scalar positive kernel on pairs consisting of a free
group element and a vector. Left translation acts unitarily on the
Hilbert realization of this kernel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach

universe u v w z

open FreeGroup
open scoped ComplexOrder

variable {ι : Type u} {E : Type v} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable [DecidableEq ι] (A : FreeContractions ι E) {α : Type w}

namespace FreeContractions

/-- Nonnegativity after arbitrarily many contractions of the tree. -/
theorem energy_nonneg (s : Finset α) (g : α → FreeGroup ι) (x : α → E) :
    0 ≤ A.energy s g x := by
  classical
  by_cases he : ∀ i ∈ s, g i = 1
  · have eq : A.energy s g x = ⟪∑ i ∈ s, x i, ∑ i ∈ s, x i⟫_ℂ := by
      unfold energy
      rw [sum_inner]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      rw [inner_sum]
      exact Finset.sum_congr rfl fun j hj ↦ by rw [he i hi, he j hj, pairing_self]
    rw [eq]
    rw [inner_self_eq_norm_sq_to_K, ← RCLike.ofReal_pow]
    exact RCLike.ofReal_nonneg.mpr (sq_nonneg _)
  push Not at he
  obtain ⟨i, hi, hne⟩ := he
  obtain ⟨k, hk, hmax⟩ := s.exists_max_image (fun j ↦ (g j).toWord.length) ⟨i, hi⟩
  have hn : (g k).toWord ≠ [] := by
    intro h
    exact hne (toWord_eq_nil_iff.mp (List.length_eq_zero_iff.mp
      (Nat.eq_zero_of_le_zero (by simpa [h] using hmax i hi))))
  obtain ⟨p, a, hpa⟩ : ∃ p a, (g k).toWord = p ++ [a] :=
    ⟨_, _, (List.dropLast_append_getLast hn).symm⟩
  refine le_trans ?_ (A.energy_prune hpa s g x hmax)
  exact energy_nonneg s _ _
termination_by ∑ i ∈ s, (g i).toWord.length
decreasing_by
  have hp : IsReduced p :=
    List.IsChain.left_of_append (show IsReduced (p ++ [a]) from hpa ▸ isReduced_toWord)
  have hlt : (FreeGroup.mk p).toWord.length < (g k).toWord.length := by
    simp [toWord_mk, hp.reduce_eq, hpa]
  apply Finset.sum_lt_sum
  · intro j _
    split
    next h => rw [h]; exact hlt.le
    exact le_rfl
  · exact ⟨k, hk, by simpa using hlt⟩

/-- Positive kernel of the reduced products of the edge contractions. -/
def kernel : PositiveKernel (FreeGroup ι × E) where
  gram := Matrix.of fun p q ↦ A.pairing p.1 q.1 p.2 q.2
  positive := by
    constructor
    · exact Matrix.ext fun p q ↦ A.pairing_reverse _ _ _ _
    intro c
    have h := A.energy_nonneg c.support Prod.fst (fun i ↦ c i • i.2)
    simpa only [energy, pairing, Finsupp.sum, Matrix.of_apply, map_smul, inner_smul_left,
      inner_smul_right, starRingEnd_apply, mul_assoc, mul_comm, mul_left_comm] using h

theorem kernel_apply (g h : FreeGroup ι) (x y : E) :
    A.kernel.gram (g, x) (h, y) = A.pairing g h x y := rfl

/-- The unitary action dilating the given contractions. -/
def dilation : FreeGroup ι →* A.kernel.Space ≃ₗᵢ[ℂ] A.kernel.Space :=
  A.kernel.representation (fun g p ↦ (g * p.1, p.2))
    (by rintro ⟨h, x⟩; simp) (by intros; simp [mul_assoc])
    (by rintro g ⟨h, x⟩ ⟨k, y⟩; simp [kernel_apply, pairing, mul_assoc])

theorem dilation_vector (g h : FreeGroup ι) (x : E) :
    A.dilation g (A.kernel.vector (h, x)) = A.kernel.vector (g * h, x) :=
  PositiveKernel.representation_vector _ _ _ _ _ _ _

end FreeContractions

end TopologyByExample.Banach
