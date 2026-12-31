/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Vertices
public import TopologyByExample.Theorems.LineBridges.Tail

/-!
# Nonconstant maps contain a tail of a target row in their image

A bounded walk would confine a dense set to a finite image,
forcing the map to be constant. An unbounded walk must pass
through every vertex beyond its starting point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

theorem dense_vertices {i : I} (hd : D.DenseRow i) (k : ℕ) :
    Dense {x | ∃ n ≥ k, x = D.vertex i n} := by
  apply Dense.mono _ (D.dense.comp (D.tail_dense hd k) D.open_base.continuous)
  rintro _ ⟨n, rfl⟩
  exact ⟨2 * (k + n), by omega, (D.mark_vertex _ _).symm⟩

variable {X J : Type} [TopologicalSpace X] [T2Space X] (E : Rows X J)

private theorem finite_image {i : I} (hd : D.DenseRow i) {f : D.Space → E.Space}
    (hf : Continuous f) {B : Set E.Space} (hb : B.Finite) (h : ∀ n, f (D.vertex i n) ∈ B) :
    ∀ x y, f x = f y := by
  have := E.t1
  have hs (x : D.Space) : f x ∈ B := by
    apply closure_minimal (t := f ⁻¹' B) _ (hb.isClosed.preimage hf) (D.dense_vertices hd 0 x)
    rintro _ ⟨n, -, rfl⟩
    exact h n
  have : Finite B := hb
  exact fun x y ↦ congrArg Subtype.val (D.constant hd (hf.subtype_mk hs) x y)

private theorem crossed {p : ℕ → ℕ} (h : ∀ n, p (n + 1) ≤ p n + 1)
    (hu : ¬ ∃ k, ∀ n, p n < k) (m : ℕ) (hm : p 0 ≤ m) : ∃ n, p n = m := by
  by_contra! he
  apply hu
  refine ⟨m, fun n ↦ ?_⟩
  induction n with
  | zero => exact lt_of_le_of_ne hm (he 0)
  | succ n ih => exact lt_of_le_of_ne ((h n).trans ih) (he _)

/-- A nonconstant map induces an unbounded walk along a single target row. -/
theorem image_walk {i : I} (hd : D.DenseRow i) {f : D.Space → E.Space} (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ ∃ (j : J) (p : ℕ → ℕ),
      (∀ n, f (D.vertex i n) = E.vertex j (p n)) ∧ (∀ n, p (n + 1) ≤ p n + 1) ∧
      ¬ ∃ k, ∀ n, p n < k := by
  rcases E.follow _ (D.image_chain E i hf) with ha | ⟨j, p, hp, hs, -⟩
  · exact .inl (D.finite_image E hd hf (finite_singleton _) ha)
  by_cases hu : ∃ k, ∀ n, p n < k
  · obtain ⟨k, hk⟩ := hu
    exact .inl (D.finite_image E hd hf ((finite_Iio k).image (E.vertex j))
      (fun n ↦ ⟨p n, hk n, (hp n).symm⟩))
  exact .inr ⟨j, p, hp, hs, hu⟩

/-- A nonconstant map induces an unbounded walk along a single target row, and its
image contains all marks and bridges of that row from the start of the walk on. -/
theorem image_tail {i : I} (hd : D.DenseRow i) {f : D.Space → E.Space} (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ ∃ (j : J) (p : ℕ → ℕ),
      (∀ n, f (D.vertex i n) = E.vertex j (p n)) ∧ (∀ n, p (n + 1) ≤ p n + 1) ∧
      (¬ ∃ k, ∀ n, p n < k) ∧ ∀ m ≥ p 0, E.vertex j m ∈ range f := by
  rcases D.image_walk E hd hf with h | ⟨j, p, hp, hs, hu⟩
  · exact .inl h
  right
  refine ⟨j, p, hp, hs, hu, fun m hm ↦ ?_⟩
  obtain ⟨n, rfl⟩ := crossed hs hu m hm
  exact ⟨D.vertex i n, hp n⟩

theorem constant_or_dense {i : I} (hd : D.DenseRow i) (he : ∀ j, E.DenseRow j)
    {f : D.Space → E.Space} (hf : Continuous f) : (∀ x y, f x = f y) ∨ DenseRange f := by
  rcases D.image_tail E hd hf with h | ⟨j, p, -, -, -, h⟩
  · exact .inl h
  right
  apply Dense.mono _ (E.dense_vertices (he j) (p 0))
  rintro _ ⟨n, hn, rfl⟩
  exact h n hn

end Rows

end TopologyByExample.LineBridges
