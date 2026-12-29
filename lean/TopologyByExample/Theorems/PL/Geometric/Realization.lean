/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Geometric.Coordinates
public import TopologyByExample.Theorems.PL.Realization.Basic

/-!
# Comparing abstract realizations with geometric complexes

Send a probability vector on a face to its barycentre. If the same point arises
on two faces, it has coordinates supported on the intersection. Uniqueness on
each of the original faces shows that both representations coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Geometry

namespace TopologyByExample.PL.Geometric

variable {E V : Type*} [AddCommGroup E] [Module ℝ E]

/-- The abstract complex labelled by an injection into the ambient space.
Labels which are not vertices are allowed. -/
def labelled (K : SimplicialComplex ℝ E) (e : V ↪ E) : PreAbstractSimplicialComplex V where
  faces := {s | s.map e ∈ K.faces}
  isRelLowerSet_faces := fun {_} h ↦
    ⟨Finset.map_nonempty.mp (K.nonempty_of_mem_faces h), fun _ hst hs ↦
      K.down_closed h (Finset.map_subset_map.mpr hst) (Finset.map_nonempty.mpr hs)⟩

@[simp] theorem mem_labelled {K : SimplicialComplex ℝ E} {e : V ↪ E} {s : Finset V} :
    s ∈ labelled K e ↔ s.map e ∈ K.faces := Iff.rfl

theorem independent {K : SimplicialComplex ℝ E} {e : V ↪ E} {s : Finset V}
    (hs : s ∈ labelled K e) : AffineIndependent ℝ (fun i : s ↦ e i) := by
  let f : s ↪ s.map e :=
    ⟨fun i ↦ ⟨e i, Finset.mem_map_of_mem _ i.property⟩, fun i j he ↦
      Subtype.ext (e.injective (congrArg Subtype.val he))⟩
  exact (K.indep (mem_labelled.mp hs)).comp_embedding f

variable [Fintype V] {K : SimplicialComplex ℝ E} {e : V ↪ E}

theorem weights (x : Realization (labelled K e)) : WeightsOn x.support x.val :=
  ⟨x.nonneg, x.sum_eq_one, fun i ↦ (x.notMem_support_iff i).mp⟩

/-- Barycentric evaluation in the union of the geometric simplices. -/
def evaluate (K : SimplicialComplex ℝ E) (e : V ↪ E) (x : Realization (labelled K e)) :
    K.space :=
  ⟨∑ i, x.val i • e i, K.convexHull_subset_space (mem_labelled.mp x.support_mem)
    ((weights x).mem_convexHull e)⟩

theorem injective (K : SimplicialComplex ℝ E) (e : V ↪ E) : Injective (evaluate K e) := by
  classical
  intro x y h
  have he : ∑ i, x.val i • e i = ∑ i, y.val i • e i := congrArg Subtype.val h
  have him : (∑ i, x.val i • e i) ∈
      convexHull ℝ ((x.support ∩ y.support).map e : Set E) := by
    rw [Finset.map_inter, Finset.coe_inter]
    apply K.inter_subset_convexHull (mem_labelled.mp x.support_mem)
      (mem_labelled.mp y.support_mem)
    exact ⟨(weights x).mem_convexHull e, he.symm ▸ (weights y).mem_convexHull e⟩
  obtain ⟨w, hw, hv⟩ := WeightsOn.exists_of_mem_convexHull him
  have hx := (hw.mono Finset.inter_subset_left).unique (weights x)
    (independent x.support_mem) hv
  have hy := (hw.mono Finset.inter_subset_right).unique (weights y)
    (independent y.support_mem) (hv.trans he)
  exact Subtype.ext (hx.symm.trans hy)

theorem surjective (he : K.vertices ⊆ range e) : Surjective (evaluate K e) := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  let t := Finset.univ.filter fun i ↦ e i ∈ s
  have ht : t.map e = s := by
    ext a
    constructor
    · intro ha
      obtain ⟨i, hi, rfl⟩ := Finset.mem_map.mp ha
      exact (Finset.mem_filter.mp hi).2
    intro ha
    obtain ⟨i, rfl⟩ := he (K.mem_vertices.mpr
      (K.down_closed hs (Finset.singleton_subset_iff.mpr ha) (Finset.singleton_nonempty _)))
    exact Finset.mem_map_of_mem e (Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩)
  rw [← ht] at hxs hs
  obtain ⟨w, hw, hval⟩ := WeightsOn.exists_of_mem_convexHull hxs
  exact ⟨⟨w, hw.nonneg, hw.sum, t, mem_labelled.mpr hs, fun i hi ↦
    Classical.byContradiction fun h ↦ hi.ne' (hw.outside i h)⟩, Subtype.ext hval⟩

end TopologyByExample.PL.Geometric
