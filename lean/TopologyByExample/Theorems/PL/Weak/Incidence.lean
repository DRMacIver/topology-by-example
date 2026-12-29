/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Compact
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.TypeStar

/-!
# Neighborhoods meet incident simplices

Join two points in an ordinary simplex by a straight segment. Every positive parameter
gives a point carrying all labels of the second point. In particular, a finite set of
labels supporting a neighborhood of a vertex must contain each incident face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Filter Topology unitInterval

namespace WeakRealization

variable {V : Type*} {K : PreAbstractSimplicialComplex V}
  {x y : WeakRealization K} {s S : Finset V} {U : Set (WeakRealization K)}

/-- Every neighborhood of a point in a simplex contains a point carrying all the labels
of any prescribed second point in the same simplex. -/
theorem exists_mem_nhds_support (hs : s ∈ K) (hx : x.support ⊆ s) (hy : y.support ⊆ s)
    (hU : U ∈ 𝓝 x) : ∃ z ∈ U, y.support ⊆ z.support := by
  let w (t : I) (i : V) := (1 - t.val) * x.weight i + t.val * y.weight i
  have hw (t : I) (i : V) : 0 ≤ w t i :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (x.nonneg _))
      (mul_nonneg t.property.1 (y.nonneg _))
  have hmem (t : I) (i : V) (hi : w t i ≠ 0) : i ∈ s := by
    by_contra hn
    have hz (z : WeakRealization K) (h : z.support ⊆ s) : z.weight i = 0 :=
      not_not.mp (mt (fun h' ↦ h (mem_support.mpr h')) hn)
    exact hi (by simp [w, hz x hx, hz y hy])
  have hsum (t : I) : ∑ i ∈ s, w t i = 1 := by
    simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, x.sum_of_subset hx, y.sum_of_subset hy,
      mul_one, sub_add_cancel]
  let f : I → WeakRealization K := fun t ↦ ⟨w t, hw t, s, hs, hmem t, hsum t⟩
  have hf : Continuous f := by
    refine continuous_of_simplex hs (fun t _ hi ↦ hmem t _ (mem_support.mp hi)) fun i ↦ ?_
    exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)
  have hzero : f 0 = x := by
    refine ext fun i ↦ ?_
    change w 0 i = _
    simp [w]
  have hn : f ⁻¹' U ∈ 𝓝 (0 : I) := hf.continuousAt.preimage_mem_nhds (hzero.symm ▸ hU)
  have : NeBot (𝓝[>] (0 : I)) := nhdsGT_neBot_of_exists_gt ⟨1, zero_lt_one⟩
  have hn' : f ⁻¹' U ∈ 𝓝[>] (0 : I) := mem_nhdsWithin_of_mem_nhds hn
  obtain ⟨t, ht, hp⟩ := Filter.nonempty_of_mem (inter_mem hn' self_mem_nhdsWithin)
  refine ⟨f t, ht, fun i hi ↦ mem_support_iff_pos.mpr ?_⟩
  exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr t.property.2) (x.nonneg i))
    (mul_pos (show 0 < t.val from hp) (mem_support_iff_pos.mp hi))

/-- A set of labels supporting a neighborhood of a vertex contains every incident face. -/
theorem incident_subset_of_nhds (v : vertices K) (hU : U ∈ 𝓝 (vertex v)) (hS : U ⊆ simplex K S)
    (hs : s ∈ K) (hv : v.val ∈ s) : s ⊆ S := by
  intro i hi
  let u : vertices K := ⟨i, mem_vertices_of_mem_face hs hi⟩
  have hx : (vertex v).support ⊆ s := by rw [support_vertex, Finset.singleton_subset_iff]; exact hv
  have hy : (vertex u).support ⊆ s := by rw [support_vertex, Finset.singleton_subset_iff]; exact hi
  obtain ⟨z, hz, huz⟩ := exists_mem_nhds_support hs hx hy hU
  have h : (vertex u).support ⊆ S := huz.trans (hS hz)
  rw [support_vertex, Finset.singleton_subset_iff] at h
  exact h

end WeakRealization

end TopologyByExample.PL
