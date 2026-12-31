/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Permutation

/-!
# Individual factors in the permuted power

The coordinate embeddings generate the fibre group, and the action
permutes them by the common label. Each factor and the acting group
are perfect, giving perfectness of the entire semidirect product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open SemidirectProduct Subgroup

namespace TopologyByExample.TriangleGroups

namespace PermutedPower

open Letters (Gamma)

/-- The fibre group. -/
abbrev N := Fin 17 → Gamma

/-- The embedding into a single fibre factor. -/
@[expose] def slot (i : Fin 17) : Gamma →* N where
  toFun x j := if j = i then x else 1
  map_one' := funext fun j ↦ by simp
  map_mul' x y := by funext j; by_cases h : j = i <;> simp [h]

theorem slot_apply (i x j) : slot i x j = if j = i then x else 1 := rfl

theorem permute_slot (g i x) : φ g (slot i x) = slot (ρ g i) x := by
  funext j
  simp only [φ_apply, slot_apply, Equiv.Perm.inv_eq_iff_eq]

theorem commute_slot {i j} (h : i ≠ j) (x y) : Commute (slot i x) (slot j y) := by
  change slot i x * slot j y = slot j y * slot i x
  funext k
  rw [Pi.mul_apply, Pi.mul_apply, slot_apply, slot_apply]
  by_cases hk : k = i
  · rw [hk, ite_eq_right h, mul_one, one_mul]
  · rw [ite_eq_right hk, one_mul, mul_one]

theorem slots {P : N → Prop} (h₀ : P 1) (hs : ∀ i x, P (slot i x))
    (hm : ∀ x y, P x → P y → P (x * y)) (x : N) : P x := by
  have hp (s : Finset (Fin 17)) : P (fun i ↦ if i ∈ s then x i else 1) := by
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, ↓reduceIte]
      exact h₀
    | @insert i s hi ih =>
      have he : (fun j ↦ if j ∈ insert i s then x j else 1) =
          slot i (x i) * (fun j ↦ if j ∈ s then x j else 1 : N) := by
        funext j
        by_cases hj : j = i <;> simp [Pi.mul_apply, slot_apply, hj, hi]
      rw [he]
      exact hm _ _ (hs i _) ih
  simpa using hp Finset.univ

theorem embedded_commutator (f : Gamma →* G) (x) : f x ∈ commutator G := by
  have he : f x ∈ (commutator Gamma).map f :=
    ⟨x, Group.IsPerfect.mem_commutator, rfl⟩
  rw [map_commutator_eq] at he
  exact commutator_mono le_top le_top he

theorem perfect : Group.IsPerfect G := by
  rw [Group.isPerfect_def, eq_top_iff]
  intro x _
  rw [← inl_left_mul_inr_right x]
  apply (commutator G).mul_mem _ (embedded_commutator inr _)
  refine slots (P := fun y ↦ (inl y : G) ∈ commutator G) (by simp) ?_ ?_ x.left
  · exact fun i ↦ embedded_commutator (inl.comp (slot i))
  · intro a b ha hb
    rw [map_mul]
    exact (commutator G).mul_mem ha hb

end PermutedPower

end TopologyByExample.TriangleGroups
