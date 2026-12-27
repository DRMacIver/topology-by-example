/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationSubdivision
public import TopologyByExample.Theorems.OrderRealizationMap

/-!
# Naturality of barycentric subdivision

An order isomorphism acts both on vertices and on faces. The subdivision
homeomorphism intertwines the two resulting maps of order complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

variable {P Q R : Type*} [PartialOrder P] [PartialOrder Q] [PartialOrder R]

namespace Face

/-- Relabel a face by an order isomorphism. -/
def relabel (e : P ≃o Q) (A : Face P) : Face Q where
  vertices := e '' A.vertices
  nonempty := A.nonempty.image e
  comparable _ _ hx hy := by
    obtain ⟨i, hi, rfl⟩ := hx
    obtain ⟨j, hj, rfl⟩ := hy
    exact (A.comparable hi hj).imp (fun h ↦ e.monotone h) (fun h ↦ e.monotone h)

@[simp] theorem mem_relabel (e : P ≃o Q) (A : Face P) (i : P) :
    e i ∈ (relabel e A).vertices ↔ i ∈ A.vertices :=
  e.injective.mem_set_image

@[simp] theorem relabel_refl (A : Face P) : relabel (OrderIso.refl P) A = A :=
  Face.ext (Set.image_id _)

theorem relabel_trans (e : P ≃o Q) (f : Q ≃o R) (A : Face P) :
    relabel (e.trans f) A = relabel f (relabel e A) :=
  Face.ext (Set.image_image f e A.vertices).symm

/-- The induced order isomorphism of face orders. -/
def iso (e : P ≃o Q) : Face P ≃o Face Q where
  toFun := relabel e
  invFun := relabel e.symm
  left_inv A := by rw [← relabel_trans, OrderIso.self_trans_symm, relabel_refl]
  right_inv A := by rw [← relabel_trans, OrderIso.symm_trans_self, relabel_refl]
  map_rel_iff' := Set.image_subset_image_iff e.injective

@[simp] theorem iso_apply (e : P ≃o Q) (A : Face P) : iso e A = relabel e A := rfl

variable [Fintype P] [Fintype Q]

@[simp] theorem size_relabel (e : P ≃o Q) (A : Face P) : (relabel e A).size = A.size := by
  apply Eq.symm
  refine Fintype.sum_equiv e.toEquiv _ _ fun i ↦ ?_
  simp only [OrderIso.coe_toEquiv]
  by_cases hi : i ∈ A.vertices
  · rw [ite_eq_left hi, ite_eq_left ((mem_relabel _ _ _).mpr hi)]
  · rw [ite_eq_right hi, ite_eq_right (mt (mem_relabel _ _ _).mp hi)]

end Face

variable [Fintype P] [Fintype Q]

/-- An order isomorphism transports weights without changing them. -/
@[simp] theorem map_iso_weight (e : P ≃o Q) (w : Realization P) (i : P) :
    (map (e : P →o Q) w).weight (e i) = w.weight i := by
  classical
  rw [map_weight]
  change ∑ j, (if e j = e i then w.weight j else 0) = _
  simp [e.apply_eq_iff_eq]

/-- The barycentric homeomorphism commutes with order isomorphisms. -/
theorem subdivision_natural (e : P ≃o Q) (w : Realization (Face P)) :
    subdivision Q (map (Face.iso e : Face P →o Face Q) w) =
      map (e : P →o Q) (subdivision P w) := by
  apply Subtype.ext
  funext j
  obtain ⟨i, rfl⟩ := e.surjective j
  change (subdivision Q _).weight (e i) = (map (e : P →o Q) _).weight (e i)
  rw [map_iso_weight, subdivision_apply, subdivision_apply, Face.barycentric_weight,
    Face.barycentric_weight]
  symm
  refine Fintype.sum_equiv (Face.iso e).toEquiv _ _ fun A ↦ ?_
  simp only [OrderIso.coe_toEquiv, Face.layers]
  rw [map_iso_weight]
  classical
  change _ = if e i ∈ (Face.relabel e A).vertices then
      w.weight A / (Face.relabel e A).size else 0
  rw [Face.size_relabel]
  by_cases hi : i ∈ A.vertices
  · rw [ite_eq_left hi, ite_eq_left ((Face.mem_relabel e A i).mpr hi)]
  · rw [ite_eq_right hi, ite_eq_right (mt (Face.mem_relabel e A i).mp hi)]

end TopologyByExample.McCord.Realization
