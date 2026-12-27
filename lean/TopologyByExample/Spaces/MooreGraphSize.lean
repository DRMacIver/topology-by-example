/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCuts
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Cardinalities of induced graph subspaces

Encode a vertex on the diagonal where there are no edges. The same
encoding controls every induced subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} (A : Data V)

theorem vertex_injective : Function.Injective (vertex : V → A.Space) :=
  fun _ _ ↦ vertex.inj

theorem mk_vertices : #A.vertices = #V :=
  mk_range_eq _ A.vertex_injective

theorem mk_labels_le (Y : Set A.Space) : #(A.labels Y) ≤ #Y :=
  mk_preimage_of_injective _ Y A.vertex_injective

theorem mk_labels_eq {Y : Set A.Space} (hy : Y ⊆ A.vertices) : #(A.labels Y) = #Y :=
  mk_preimage_of_injective_of_subset_range _ Y A.vertex_injective hy

/-- A point is recorded by two labels and two levels. -/
def code : A.Space → V × V × ℕ × ℕ
  | vertex x => (x, x, 0, 0)
  | edge e => (e.left, e.right, e.l, e.r)

theorem code_injective : Function.Injective A.code := by
  rintro (x | e) (y | d) h
  · exact congrArg vertex (congrArg Prod.fst h)
  · exact (d.ne ((congrArg Prod.fst h).symm.trans (congrArg (fun a ↦ a.2.1) h))).elim
  · exact (e.ne ((congrArg Prod.fst h).trans (congrArg (fun a ↦ a.2.1) h).symm)).elim
  cases e
  cases d
  simp only [code, Prod.mk.injEq] at h
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h
  rfl

/-- All the specified vertices and the edges joining them. -/
def induced (S : Set V) : Set A.Space :=
  A.code ⁻¹' (S ×ˢ (S ×ˢ (univ : Set (ℕ × ℕ))))

@[simp] theorem vertex_mem_induced {x : V} {S : Set V} : vertex x ∈ A.induced S ↔ x ∈ S :=
  ⟨fun h ↦ h.1, fun h ↦ ⟨h, h, mem_univ _⟩⟩

@[simp] theorem edge_mem_induced {e : A.Edge} {S : Set V} :
    edge e ∈ A.induced S ↔ e.left ∈ S ∧ e.right ∈ S :=
  ⟨fun h ↦ ⟨h.1, h.2.1⟩, fun h ↦ ⟨h.1, h.2, mem_univ _⟩⟩

theorem labels_induced (S : Set V) : A.labels (A.induced S) = S :=
  Set.ext fun _ ↦ A.vertex_mem_induced

theorem induced_univ : A.induced Set.univ = Set.univ :=
  eq_univ_of_forall fun _ ↦ ⟨mem_univ _, mem_univ _, mem_univ _⟩

theorem mk_induced_le {κ : Cardinal} (hk : ℵ₀ ≤ κ) {S : Set V} (hs : #S ≤ κ) :
    #(A.induced S) ≤ κ := by
  refine (mk_preimage_of_injective A.code _ A.code_injective).trans ?_
  simp only [mk_setProd, mk_univ, mk_prod, mk_nat, lift_id, mul_eq_self le_rfl]
  have hm := (mul_le_mul' hs hk).trans_eq (mul_eq_self hk)
  exact (mul_le_mul' hs hm).trans_eq (mul_eq_self hk)

/-- Over an infinite vertex set the edges do not increase cardinality. -/
theorem mk_space [Infinite V] : #A.Space = #V := by
  refine le_antisymm ?_ (mk_le_of_injective A.vertex_injective)
  simpa only [A.induced_univ, mk_univ] using
    A.mk_induced_le (aleph0_le_mk V) (S := Set.univ) mk_univ.le

end TopologyByExample.MooreGraphs.Data
