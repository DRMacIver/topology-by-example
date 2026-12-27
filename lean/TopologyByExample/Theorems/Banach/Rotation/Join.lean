/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Splitting
public import TopologyByExample.Theorems.Banach.Rotation.Separation

/-!
# Joins of commuting projections that split a power of the norm

For a transitive norm which fails the parallelogram identity, the
splitting projections form a commuting family stable under conjugation,
complements and finite joins.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Splits

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ} {P Q : E →ₗ[ℝ] E}

theorem contract (h : Splits (energy p) P) (hp : 0 < p) (x : E) : ‖P x‖ ≤ ‖x‖ := by
  apply (Real.rpow_le_rpow_iff (norm_nonneg _) (norm_nonneg _) hp).mp
  change energy p (P x) ≤ energy p x
  rw [h.split x]
  exact le_add_of_nonneg_right (Real.rpow_nonneg (norm_nonneg _) _)

theorem residual (h : Splits (energy p) P) (hp : 0 < p) (x : E) : ‖x - P x‖ ≤ ‖x‖ :=
  h.compl.contract hp x

theorem commute_of_transitive (ht : SphereTransitive E) (he : ¬ InnerProductSpaceable E)
    (hp : 0 < p) (h : Splits (energy p) P) (k : Splits (energy p) Q) (x : E) :
    P (Q x) = Q (P x) := h.commute k (ht.separates he hp) x

/-- Join of two commuting projections. -/
def supMap (P Q : E →ₗ[ℝ] E) : E →ₗ[ℝ] E := P + Q.comp (1 - P)

theorem supMap_apply (x : E) : supMap P Q x = P x + Q (x - P x) := rfl

theorem left_supMap (h : Splits (energy p) P) (hc : ∀ z, P (Q z) = Q (P z)) (x : E) :
    P (supMap P Q x) = P x := by
  rw [supMap_apply, map_add, h.idem, hc, map_sub, h.idem, sub_self, map_zero, add_zero]

theorem join_energy (h : Splits (energy p) P) (hc : ∀ z, P (Q z) = Q (P z)) (x : E) :
    energy p (supMap P Q x) = energy p (P x) + energy p (Q (x - P x)) := by
  rw [h.split, h.left_supMap hc, supMap_apply, add_sub_cancel_left]

theorem join (h : Splits (energy p) P) (k : Splits (energy p) Q)
    (hc : ∀ z, P (Q z) = Q (P z)) : Splits (energy p) (supMap P Q) := by
  constructor
  · intro x
    rw [supMap_apply (supMap P Q x), h.left_supMap hc, supMap_apply, add_sub_cancel_left,
      k.idem]
  · intro x
    rw [h.join_energy hc, h.split x, k.split (x - P x), supMap_apply, ← sub_sub,
      add_assoc]

theorem conjugate (h : Splits (energy p) P) (g : E ≃ₗᵢ[ℝ] E) :
    Splits (energy p) (g.symm.toLinearEquiv.toLinearMap.comp
      (P.comp g.toLinearEquiv.toLinearMap)) := by
  constructor
  · intro x
    change g.symm (P (g (g.symm (P (g x))))) = g.symm (P (g x))
    rw [g.apply_symm_apply, h.idem]
  · intro x
    change energy p x = energy p (g.symm (P (g x))) + energy p (x - g.symm (P (g x)))
    have he := h.split (g x)
    rw [← g.symm_apply_apply x, ← map_sub]
    simpa only [energy, g.symm.norm_map, g.norm_map, g.apply_symm_apply] using he

end TopologyByExample.Banach.Rotation.Splits
