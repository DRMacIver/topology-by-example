/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Basic
public import Mathlib.Topology.Path

/-!
# Straight paths on the edges of a realization

A closed geometric edge is exactly the set of points whose support is contained in
its pair of endpoints. Either endpoint coordinate gives an affine parameter on this edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open scoped unitInterval

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}
  {a b : V}

/-- Summing on any set containing the support already gives the total mass. -/
theorem Realization.sum_of_support_subset (x : Realization K) {s : Finset V}
    (h : x.support ⊆ s) : ∑ i ∈ s, x.val i = 1 := by
  refine Eq.trans ?_ x.sum_eq_one
  exact sum_subset (subset_univ _) fun i _ hi ↦
    (x.notMem_support_iff i).mp (fun hs ↦ hi (h hs))

variable [DecidableEq V]

/-- The point with unit weight at a given vertex. -/
def vertexPoint (ha : {a} ∈ K) : Realization K :=
  ⟨fun i ↦ if i = a then 1 else 0, by
    refine ⟨fun i ↦ ?_, ?_, {a}, ha, fun i hi ↦ ?_⟩
    · change 0 ≤ if i = a then (1 : ℝ) else 0
      split
      · exact zero_le_one
      · exact le_rfl
    · rw [sum_ite_eq', ite_eq_left (mem_univ _)]
    · apply mem_singleton.mpr
      by_contra hn
      simp only [ite_eq_right hn] at hi
      exact lt_irrefl _ hi⟩

/-- Coordinates of a vertex. -/
theorem vertexPoint_val (ha : {a} ∈ K) (i : V) :
    (vertexPoint ha).val i = if i = a then 1 else 0 := rfl

/-- The support of a vertex is its singleton. -/
@[simp] theorem support_vertexPoint (ha : {a} ∈ K) :
    (vertexPoint ha).support = {a} := by
  ext i
  rw [Realization.mem_support, vertexPoint_val, mem_singleton]
  split
  · exact iff_of_true zero_lt_one ‹i = a›
  · exact iff_of_false (lt_irrefl _) ‹i ≠ a›

/-- A point supported on one vertex equals that vertex. -/
theorem eq_vertexPoint (ha : {a} ∈ K) (x : Realization K) (hx : x.support ⊆ {a}) :
    x = vertexPoint ha := by
  have hm := x.sum_of_support_subset hx
  rw [sum_singleton] at hm
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [vertexPoint_val]
  by_cases hi : i = a
  · rw [ite_eq_left hi, hi, hm]
  rw [ite_eq_right hi]
  exact (x.notMem_support_iff i).mp fun hs ↦ hi (mem_singleton.mp (hx hs))

omit [Fintype V] in
/-- Both endpoints of an edge are vertices. -/
theorem edge_endpoints (he : ({a, b} : Finset V) ∈ K) : {a} ∈ K ∧ {b} ∈ K :=
  ⟨face_of_subset he (singleton_subset_iff.mpr (mem_insert_self _ _)) (singleton_nonempty _),
    face_of_subset he (subset_insert _ _) (singleton_nonempty _)⟩

/-- The point with weights one minus the parameter and the parameter at the
two vertices of an edge. -/
def edgePoint (he : ({a, b} : Finset V) ∈ K) (t : I) : Realization K :=
  ⟨fun i ↦ (if i = a then 1 - t.val else 0) + (if i = b then t.val else 0), by
    refine ⟨fun i ↦ ?_, ?_, _, he, fun i hi ↦ ?_⟩
    · refine add_nonneg ?_ ?_
      · split
        · exact sub_nonneg.mpr t.property.2
        · exact le_rfl
      · split
        · exact t.property.1
        · exact le_rfl
    · rw [sum_add_distrib, sum_ite_eq', sum_ite_eq', ite_eq_left (mem_univ a),
        ite_eq_left (mem_univ b), sub_add_cancel]
    · rw [mem_insert, mem_singleton]
      by_contra! hn
      simp only [ite_eq_right hn.1, ite_eq_right hn.2, add_zero, lt_self_iff_false] at hi⟩

/-- Coordinates along an edge. -/
theorem edgePoint_val (he : ({a, b} : Finset V) ∈ K) (t : I) (i : V) :
    (edgePoint he t).val i =
      (if i = a then 1 - t.val else 0) + (if i = b then t.val else 0) := rfl

/-- Moving along the edge varies continuously with the parameter. -/
theorem continuous_edgePoint (he : ({a, b} : Finset V) ∈ K) : Continuous (edgePoint he) := by
  apply Continuous.subtype_mk
  refine continuous_pi fun i ↦ Continuous.add ?_ ?_
  · by_cases hi : i = a
    · simp only [ite_eq_left hi]
      exact continuous_const.sub continuous_subtypeVal
    · simp only [ite_eq_right hi]
      exact continuous_const
  · by_cases hi : i = b
    · simp only [ite_eq_left hi]
      exact continuous_subtypeVal
    · simp only [ite_eq_right hi]
      exact continuous_const

/-- The linear traversal of an edge. -/
def edgeSegment (he : ({a, b} : Finset V) ∈ K) :
    Path (vertexPoint (edge_endpoints he).1) (vertexPoint (edge_endpoints he).2) where
  toFun := edgePoint he
  continuous_toFun := continuous_edgePoint he
  source' := by
    refine Subtype.ext (funext fun i ↦ ?_)
    rw [edgePoint_val, vertexPoint_val]
    change (if i = a then (1 : ℝ) - 0 else 0) + (if i = b then (0 : ℝ) else 0) = _
    rw [sub_zero, ite_self, add_zero]
  target' := by
    refine Subtype.ext (funext fun i ↦ ?_)
    rw [edgePoint_val, vertexPoint_val]
    change (if i = a then (1 : ℝ) - 1 else 0) + (if i = b then (1 : ℝ) else 0) = _
    rw [sub_self, ite_self, zero_add]

/-- The first coordinate decreases linearly from one to zero. -/
theorem edgeSegment_left (he : ({a, b} : Finset V) ∈ K) (hab : a ≠ b) (t : I) :
    (edgeSegment he t).val a = 1 - t.val := by
  change (edgePoint he t).val a = _
  rw [edgePoint_val, ite_eq_left rfl, ite_eq_right hab, add_zero]

/-- The second coordinate is the path parameter. -/
theorem edgeSegment_right (he : ({a, b} : Finset V) ∈ K) (hab : a ≠ b) (t : I) :
    (edgeSegment he t).val b = t.val := by
  change (edgePoint he t).val b = _
  rw [edgePoint_val, ite_eq_left rfl, ite_eq_right hab.symm, zero_add]

/-- The traversal of a nondegenerate edge is injective. -/
theorem edgeSegment_injective (he : ({a, b} : Finset V) ∈ K) (hab : a ≠ b) :
    Function.Injective (edgeSegment he) := by
  intro s t h
  refine Subtype.ext ?_
  rw [← edgeSegment_right he hab s, ← edgeSegment_right he hab t, h]

/-- Every point supported on an edge is attained by its linear traversal. -/
theorem mem_range_edgeSegment (he : ({a, b} : Finset V) ∈ K) (hab : a ≠ b)
    (x : Realization K) (hx : x.support ⊆ {a, b}) : x ∈ Set.range (edgeSegment he) := by
  let t : I := ⟨x.val b, x.nonneg b, x.le_one b⟩
  have hm := x.sum_of_support_subset hx
  rw [sum_pair hab] at hm
  refine ⟨t, Subtype.ext (funext fun i ↦ ?_)⟩
  by_cases hi : i = a
  · subst i
    rw [edgeSegment_left he hab]
    exact sub_eq_of_eq_add hm.symm
  by_cases hj : i = b
  · subst i
    exact edgeSegment_right he hab t
  have hn : i ∉ x.support := by
    intro hs
    have := hx hs
    rw [mem_insert, mem_singleton] at this
    exact this.elim hi hj
  change (edgePoint he t).val i = _
  rw [edgePoint_val, ite_eq_right hi, ite_eq_right hj, zero_add, (x.notMem_support_iff _).mp hn]

end TopologyByExample.PL
