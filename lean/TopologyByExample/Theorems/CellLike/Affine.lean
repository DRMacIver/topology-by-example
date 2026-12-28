/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Weights

/-!
# Realizing an arbitrary list of vertices

Push the coordinates of a geometric simplex forward along
its vertex labels. Repetitions are allowed. For a monotone
labelling this agrees with the order realization.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Weights

variable {P : Type*} {n : ℕ}

open Classical in
/-- Sum the coordinates with a specified label. -/
def affine (a : Fin n → P) (x : Geo n) : Weights P :=
  fun j ↦ ∑ i, if a i = j then x.weight i else 0

@[fun_prop]
theorem continuous_affine (a : Fin n → P) : Continuous (affine a) := by
  classical
  refine continuous_pi fun j ↦ continuous_finsetSum _ fun i _ ↦ ?_
  by_cases h : a i = j
  · simp only [h, ↓reduceIte]
    exact continuous_weight _
  · simp only [h, ↓reduceIte]
    exact continuous_const

theorem affine_face (a : Fin (n + 1) → P) (i : Fin (n + 1)) (x : Geo n) :
    affine a (Geo.face i x) = affine (fun j ↦ a (i.succAbove j)) x := by
  classical
  funext j
  unfold affine
  rw [Fin.sum_univ_succAbove _ i]
  simp only [Geo.face_zero, Geo.face_old, ite_self, zero_add]

variable [Fintype P] {s : Finset P}

theorem affine_order [PartialOrder P] (a : Fin n →o P) (x : Geo n) :
    affine a x = (map a x).weight := rfl

theorem affine_on {a : Fin n → P} {x : Geo n}
    (ha : ∀ i, x.weight i ≠ 0 → a i ∈ s) : On s (affine a x) := by
  classical
  refine ⟨fun _ ↦ Finset.sum_nonneg fun i _ ↦ ?_, ?_, ?_⟩
  · split <;> first | exact x.weight_nonneg i | exact le_rfl
  · unfold affine
    rw [Finset.sum_comm]
    simp [sum_weight]
  · intro j hj
    by_contra h
    apply hj
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    split
    · rename_i e
      exact by_contra fun hi ↦ h (e ▸ ha i hi)
    · rfl

theorem affine_support {k : ℕ} {a : Fin n → P} {x : Geo n}
    (ha : ∀ i, a i ∈ s) (u : Finset (Fin n)) (hk : u.card ≤ k)
    (hu : ∀ i, x.weight i ≠ 0 → i ∈ u) : affine a x ∈ Skel k s := by
  classical
  refine ⟨u.image a, Finset.image_subset_iff.mpr fun i _ ↦ ha i,
    Finset.card_image_le.trans hk, affine_on fun i hi ↦ ?_⟩
  exact Finset.mem_image_of_mem a (hu i hi)

theorem affine_skel {a : Fin n → P} (ha : ∀ i, a i ∈ s) (x : Geo n) :
    affine a x ∈ Skel n s :=
  affine_support ha Finset.univ (by simp) fun _ _ ↦ Finset.mem_univ _

theorem affine_boundary {a : Fin (n + 1) → P} (ha : ∀ i, a i ∈ s)
    {x : Geo (n + 1)} (hx : Geo.Boundary x) : affine a x ∈ Skel n s := by
  obtain ⟨i, hi⟩ := hx
  apply affine_support ha (Finset.univ.erase i)
  · simp [Finset.card_erase_of_mem]
  · intro j hj
    exact Finset.mem_erase.mpr ⟨fun e ↦ hj (e.symm ▸ hi), Finset.mem_univ _⟩

end Weights

end TopologyByExample.CellLike
