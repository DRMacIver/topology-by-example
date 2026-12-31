/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitTrace
public import Mathlib.GroupTheory.Index

/-!
# Finite cell orbits for a finite-index subgroup

Use inverse representatives of the cosets to describe every orbit.
There are two chamber types and three labels on each lower dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

variable {t : Signature} (K : Subgroup t.D) [K.FiniteIndex]

omit [K.FiniteIndex] in
private theorem split (d : t.D) : ∃ q : t.D ⧸ K, ∃ k : K, k.val * q.out⁻¹ = d := by
  let q : t.D ⧸ K := QuotientGroup.mk d⁻¹
  have h : d * q.out ∈ K := by
    have h' : (d⁻¹)⁻¹ * q.out ∈ K := QuotientGroup.eq.mp (QuotientGroup.out_eq' q).symm
    rwa [inv_inv] at h'
  exact ⟨q, ⟨_, h⟩, mul_inv_cancel_right d _⟩

theorem finite₀ : letI := act₀ K; Finite (Orbits K (Vertex t)) := by
  let := act₀ K
  let f (p : (t.D ⧸ K) × Fin 3) := orbitOf K (vertex (p.1.out⁻¹).val p.2)
  apply Finite.of_surjective f
  rintro x
  obtain ⟨v, rfl⟩ := orbitOf_surjective K x
  induction v using vertex_cases with
  | h d i =>
    obtain ⟨q, k, rfl⟩ := split K d
    refine ⟨(q, i), Eq.symm ((orbitOf_eq K _ _).mpr ⟨k, ?_⟩)⟩
    exact tr₀_vertex k.val _ _

theorem finite₁ : letI := act₁ K; Finite (Orbits K (Edge t)) := by
  let := act₁ K
  let f (p : (t.D ⧸ K) × Fin 3) := orbitOf K (edge (p.1.out⁻¹).val p.2)
  apply Finite.of_surjective f
  rintro x
  obtain ⟨v, rfl⟩ := orbitOf_surjective K x
  induction v using edge_cases with
  | h d i =>
    obtain ⟨q, k, rfl⟩ := split K d
    refine ⟨(q, i), Eq.symm ((orbitOf_eq K _ _).mpr ⟨k, ?_⟩)⟩
    exact tr₁_edge k.val _ _

theorem finite₂ : letI := act₂ K; Finite (Orbits K t.W) := by
  let := act₂ K
  let f (p : (t.D ⧸ K) × Bool) :=
    orbitOf K ((p.1.out⁻¹).val * if p.2 then t.s 0 else 1)
  apply Finite.of_surjective f
  intro x
  obtain ⟨w, rfl⟩ := orbitOf_surjective K x
  obtain ⟨q, k, hk⟩ := split K (pos w 0)
  have he (b : Bool) : k • ((q.out⁻¹).val * if b then t.s 0 else 1) =
      (pos w 0).val * if b then t.s 0 else 1 := by
    rw [← hk, Subgroup.coe_mul, mul_assoc]
    rfl
  rcases pos_cases w 0 with h | h
  · refine ⟨(q, false), Eq.symm ((orbitOf_eq K _ _).mpr ⟨k, ?_⟩)⟩
    exact (he false).trans (by simp [h])
  · refine ⟨(q, true), Eq.symm ((orbitOf_eq K _ _).mpr ⟨k, ?_⟩)⟩
    exact (he true).trans (by simp [h])

end TopologyByExample.TriangleGroups.Dual
