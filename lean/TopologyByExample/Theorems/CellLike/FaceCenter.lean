/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FaceRank

/-!
# The barycentric homeomorphism in coordinates

The image of a face vertex distributes unit mass equally
among its vertices. For an arbitrary point the support after
subdivision is the union of the faces with positive mass.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

open McCord.Realization (subdivision)

/-- The barycentre of a nonempty face. -/
def center (A : Faces P) : Poly P := subdivision P (pt A)

open Classical in
theorem subdiv_weight (x : Poly (Faces P)) (i : P) :
    (subdivision P x).weight i = ∑ A : Faces P, if i ∈ A.vertices then x.weight A / A.size else 0 :=
  rfl

theorem mem_subdiv {x : Poly (Faces P)} {i : P} :
    i ∈ support (subdivision P x) ↔ ∃ A ∈ support x, i ∈ vset A := by
  rw [mem_support, Realization.subdivision_apply, Realization.Face.barycentric_weight,
    (Realization.Face.nested_layers x).height_pos]
  simp only [mem_support, Realization.Face.layers_pos, mem_vset]

theorem center_weight (A : Faces P) (i : P) [Decidable (i ∈ A.vertices)] :
    (center A).weight i = if i ∈ A.vertices then 1 / A.size else 0 := by
  classical
  rw [center, subdiv_weight, Finset.sum_eq_single A]
  · simp [pt]
  · intro B _ h
    simp [pt, h]
  · simp

theorem support_center (A : Faces P) : support (center A) = vset A := by
  ext i
  rw [center, mem_subdiv, pt_support]
  simp

theorem center_pos {A : Faces P} {i : P} : 0 < (center A).weight i ↔ i ∈ vset A := by
  rw [← mem_support, support_center]

theorem common_center {A B : Faces P} (h : A ≤ B) : Common (center A) (center B) :=
  fun _ hi _ hj ↦ vset_face B _ (vset_le.mpr h (center_pos.mp hi)) _ (center_pos.mp hj)

theorem bary_subdivision (P : Type) [PartialOrder P] [Fintype P] :
    Bary (subdivision P) := by
  classical
  intro x i
  rw [subdiv_weight]
  refine Finset.sum_congr rfl fun A _ ↦ ?_
  change _ = x.weight A * (center A).weight i
  rw [center_weight, mul_ite, mul_zero, ← mul_div_assoc, mul_one]

theorem center_lower {n : ℕ} (h : Rank P n) {A : Faces P} {i : P}
    (hi : i ∈ vset A) : 1 / (n : ℝ) ≤ (center A).weight i := by
  classical
  rw [center_weight, ite_eq_left (mem_vset.mp hi)]
  apply one_div_le_one_div_of_le A.size_pos
  rw [vset_size]
  exact_mod_cast h A

end Poly

end TopologyByExample.CellLike
