/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDiscCochains
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-!
# The trace calculation on the triangulated disc

A vertex map that preserves faces but carries no face onto itself has
period one around the first circuit. Summing over all edges, the triangle
terms cancel and the vertex terms contribute minus one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FaceDisc

/-- A simplicial map that carries no nonempty face onto itself. -/
structure Moving (g : V → V) : Prop where
  /-- The image of each face is a face. -/
  maps : ∀ s, Face s → Face (s.image g)
  /-- No face lies inside its image. -/
  moves : ∀ s, Face s → ¬s ⊆ s.image g

/-- An edge function changing sign under reversal. -/
def Skew (f : V → V → ℤ) : Prop := ∀ a b, f a b = -f b a

/-- Circulation around a triangle. -/
def circ (f : V → V → ℤ) (a b c : V) : ℤ := f a b + f b c + f c a

private theorem q_skew (t : T) : Skew (q t) := by
  intro a b
  have h (u v : V) : coord u v a b = -coord u v b a := (neg_sub _ _).symm
  simp only [q, h]
  split_ifs <;> omega

private theorem boundary_sum (t : T) (u : E → ℤ) :
    (∑ e, coeff e t * u e) = boundary t u := by
  simp only [coeff, boundary]
  split_ifs <;> simp [add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib]

private theorem boundary_eval (t : T) {f : V → V → ℤ} (h : Skew f) :
    (∑ e, coeff e t * f (edge e).1 (edge e).2) =
      circ f (tri t).1 (tri t).2.1 (tri t).2.2 := by
  have he : ∀ t : T,
      let i : Fin 9 := ⟨t.val % 9, Nat.mod_lt _ (by decide)⟩
      let a := (tri t).1
      let b := (tri t).2.1
      let c := (tri t).2.2
      if t.val < 9 then edge (outer i) = (a, b) ∧ edge (radial 1 i) = (b, c) ∧
          edge (radial 0 i) = (a, c)
      else if t.val < 18 then edge (radial 0 (i + 1)) = (a, b) ∧
          edge (radial 2 i) = (c, b) ∧ edge (radial 1 i) = (a, c)
      else edge (radial 3 i) = (a, b) ∧ edge (radial 2 i) = (b, c) ∧
          edge (radial 3 (i + 1)) = (a, c) := by decide +kernel
  specialize he t
  rw [boundary_sum]
  unfold boundary circ
  have h₁ := h (tri t).1 (tri t).2.2
  have h₂ := h (tri t).2.2 (tri t).2.1
  dsimp only at he ⊢
  split_ifs at he ⊢ <;> rcases he with ⟨h₃, h₄, h₅⟩ <;>
    simp only [h₃, h₄, h₅] <;> omega

private def Listed (a b : V) : Prop := a = b ∨ ∃ e, edge e = (a, b) ∨ edge e = (b, a)

private instance (a b : V) : Decidable (Listed a b) := by unfold Listed; infer_instance

private theorem Listed.symm {a b} : Listed a b → Listed b a := by
  rintro (h | ⟨e, he⟩)
  · exact Or.inl h.symm
  · exact Or.inr ⟨e, he.symm⟩

private theorem listed {a b : V} (h : Face {a, b}) : Listed a b := by
  have he : ∀ t : T, Listed (tri t).1 (tri t).2.1 ∧ Listed (tri t).1 (tri t).2.2 ∧
      Listed (tri t).2.1 (tri t).2.2 := by decide +kernel
  obtain ⟨-, t, ht⟩ := h
  obtain ⟨hu, hv, hw⟩ := he t
  simp only [triangle, Finset.insert_subset_iff, Finset.singleton_subset_iff, Finset.mem_insert,
    Finset.mem_singleton] at ht
  rcases ht with ⟨(rfl | rfl | rfl), (rfl | rfl | rfl)⟩ <;>
    first | exact Or.inl rfl | assumption | exact hu.symm | exact hv.symm | exact hw.symm

private theorem edge_face : ∀ e : E, Face {(edge e).1, (edge e).2} := by decide +kernel

private theorem circ_sub {a b c : V} {f : V → V → ℤ} (hf : Skew f)
    {u v w : V} (hs : ({a, b, c} : Finset V) ⊆ {u, v, w})
    (h : circ f u v w = 0 ∨ ¬ ({u, v, w} : Finset V) ⊆ {a, b, c}) :
    circ f a b c = 0 := by
  have hu := hf u u
  have hv := hf v v
  have hw := hf w w
  have huv := hf u v
  have hvw := hf v w
  have hwu := hf w u
  simp only [Finset.insert_subset_iff, Finset.singleton_subset_iff, Finset.mem_insert,
    Finset.mem_singleton] at hs
  unfold circ at *
  rcases hs with ⟨(rfl | rfl | rfl), (rfl | rfl | rfl), (rfl | rfl | rfl)⟩ <;>
    first
    | omega
    | rcases h with h | h <;> first | omega | exact (h (by simp [Finset.insert_subset_iff])).elim

variable {g : V → V}

private theorem tri_zero (hg : Moving g) (t : T) :
    (∑ e, coeff e t * q t (g (edge e).1) (g (edge e).2)) = 0 := by
  rw [boundary_eval t (f := fun a b ↦ q t (g a) (g b)) (fun _ _ ↦ q_skew _ _ _)]
  have hs := hg.maps _ (triangle_face t)
  have hm := hg.moves _ (triangle_face t)
  simp only [triangle, Finset.image_insert, Finset.image_singleton] at hs hm
  obtain ⟨-, s, h⟩ := hs
  apply circ_sub (q_skew t) h
  by_cases he : t = s
  · subst s
    exact Or.inr hm
  · exact Or.inl ((triangles t s).trans (ite_eq_right he))

private theorem vertex_zero (hg : Moving g) (a : V) :
    (∑ e, endpoint a e * p e (g a)) = -(if a = 0 then 1 else 0) := by
  have hm : a ≠ g a := by simpa using hg.moves _ (singleton_face a)
  rw [paths, ite_eq_right hm, zero_sub]

private def contribution (e : E) (a b : V) : ℤ :=
  p e b - p e a + period e * φ a b + ∑ t, coeff e t * q t a b

private theorem contribution_skew (e : E) : Skew (contribution e) := by
  intro a b
  have hs : (∑ t, coeff e t * q t a b) = - ∑ t, coeff e t * q t b a := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun t _ ↦ by rw [q_skew t a b, mul_neg]
  unfold contribution
  rw [hs, φ_antisymm a b, mul_neg]
  omega

private theorem edge_zero (hg : Moving g) (e : E) :
    contribution e (g (edge e).1) (g (edge e).2) = 0 := by
  have hs := hg.maps _ (edge_face e)
  have hm := hg.moves _ (edge_face e)
  simp only [Finset.image_insert, Finset.image_singleton] at hs hm
  rcases listed hs with he | ⟨k, he | he⟩
  · rw [he]
    have h := contribution_skew e (g (edge e).2) (g (edge e).2)
    omega
  · have hne : e ≠ k := by
      rintro rfl
      exact hm (congrArg (fun u : V × V ↦ ({u.1, u.2} : Finset V)) he).le
    have h : contribution e (edge k).1 (edge k).2 = 0 := (expansion e k).trans (ite_eq_right hne)
    rw [he] at h
    exact h
  · have hne : e ≠ k := by
      rintro rfl
      exact hm ((congrArg (fun u : V × V ↦ ({u.1, u.2} : Finset V)) he).trans
        (Finset.pair_comm _ _)).le
    have h : contribution e (edge k).1 (edge k).2 = 0 := (expansion e k).trans (ite_eq_right hne)
    rw [he] at h
    rw [contribution_skew e, h, neg_zero]

private theorem period_sum (f : E → ℤ) : (∑ e, period e * f e) = f 0 + f 1 + f 2 := by
  have h : ∀ e, period e = (if e = 0 then 1 else 0) + (if e = 1 then 1 else 0) +
      (if e = 2 then 1 else 0) := by decide
  simp [h, add_mul, Finset.sum_add_distrib]

private theorem endpoint_sum (e : E) (f : V → ℤ) :
    (∑ a, endpoint a e * f a) = f (edge e).2 - f (edge e).1 := by
  simp [endpoint, sub_mul, Finset.sum_sub_distrib]

/-- A simplicial map with no invariant simplex has degree one on the first circuit. -/
theorem Moving.first (hg : Moving g) : circ φ (g 0) (g 1) (g 2) = 1 := by
  have h : (∑ e, contribution e (g (edge e).1) (g (edge e).2)) = 0 :=
    Finset.sum_eq_zero (fun e _ ↦ edge_zero hg e)
  have hv : (∑ e, (p e (g (edge e).2) - p e (g (edge e).1))) = -1 := by
    have h' (e) := endpoint_sum e (fun a ↦ p e (g a))
    simp only [← h']
    rw [Finset.sum_comm]
    simp [vertex_zero hg]
  have ht : (∑ e, ∑ t, coeff e t * q t (g (edge e).1) (g (edge e).2)) = 0 := by
    rw [Finset.sum_comm]
    exact Finset.sum_eq_zero (fun t _ ↦ tri_zero hg t)
  simp only [contribution, Finset.sum_add_distrib] at h
  rw [hv, ht, period_sum] at h
  change -1 + circ φ (g 0) (g 1) (g 2) + 0 = 0 at h
  omega

private theorem sum_boundary (f : E → ℤ) :
    (∑ t, ∑ e, coeff e t * f e) =
      (f 0 + f 1 + f 2) + (f 0 + f 1 + f 2) + (f 3 + f 4 + f 5) := by
  have h : ∀ e, (∑ t, coeff e t) = period e + period e + ((if e = 3 then 1 else 0) +
      (if e = 4 then 1 else 0) + (if e = 5 then 1 else 0)) := by decide +kernel
  rw [Finset.sum_comm]
  simp only [← Finset.sum_mul, h, add_mul, Finset.sum_add_distrib, period_sum]
  simp

/-- The disc forces the period of the second circuit to equal twice that of the first. -/
theorem Moving.second (hg : Moving g) : circ φ (g 0) (g 4) (g 3) = 2 := by
  have h (t : T) : (∑ e, coeff e t * φ (g (edge e).1) (g (edge e).2)) = 0 := by
    rw [boundary_eval t (f := fun a b ↦ φ (g a) (g b)) (fun _ _ ↦ φ_antisymm _ _)]
    apply φ_triangle
    simpa [triangle] using hg.maps _ (triangle_face t)
  have he := (sum_boundary (fun e ↦ φ (g (edge e).1) (g (edge e).2))).symm.trans
    (Finset.sum_eq_zero fun t _ ↦ h t)
  change circ φ (g 0) (g 1) (g 2) + circ φ (g 0) (g 1) (g 2) +
    circ φ (g 0) (g 3) (g 4) = 0 at he
  rw [hg.first] at he
  unfold circ at he ⊢
  rw [φ_antisymm (g 0) (g 4), φ_antisymm (g 4) (g 3), φ_antisymm (g 3) (g 0)]
  omega

/- Record the possible neighbours explicitly so that checking the short
circuits does not require searching the list of 42 edges at each step. -/
private def touch (a b : V) : Bool :=
  let i : Fin 9 := ⟨(b.val - 5) % 9, Nat.mod_lt _ (by decide)⟩
  if a = b then true
  else if b.val < 5 then a == 0 || a == 1 && b == 2 || a == 3 && b == 4
  else if b = 14 then decide (5 ≤ a.val)
  else if a.val < 5 then a == x i || a == x (i + 1)
  else a.val + 1 == b.val || a == 5 && b == 13

private def near (a b : V) : Bool :=
  if a ≤ b then touch a b else touch b a

private theorem maps_near (hg : Moving g) (a b : V) (h : Face {a, b}) : near (g a) (g b) := by
  have hl : ∀ v, near v v := by decide
  have he : ∀ e : E, near (edge e).1 (edge e).2 ∧ near (edge e).2 (edge e).1 := by decide
  have hs := hg.maps _ h
  simp only [Finset.image_insert, Finset.image_singleton] at hs
  rcases listed hs with hab | ⟨e, hab | hab⟩
  · rw [hab]; exact hl _
  · exact hab ▸ he e |>.1
  · exact hab ▸ he e |>.2

set_option maxHeartbeats 1000000 in
-- Check the possible closed walks of three steps on the fifteen vertices.
/-- The face poset admits no such simplicial map. The images of the two
circuits have to contain the same common vertex as the original circuits. -/
theorem Moving.false (hg : Moving g) : False := by
  have h : ∀ a b : V, near a b → ∀ c : V, near b c → near c a →
      (circ φ a b c = 1 → a = 0 ∨ a = 1 ∨ a = 2) ∧
      (circ φ a b c = 2 → a = 0 ∨ a = 3 ∨ a = 4) := by decide +kernel
  have h₁ := (h _ _ (maps_near hg 0 1 (by decide)) _ (maps_near hg 1 2 (by decide))
    (maps_near hg 2 0 (by decide))).1 hg.first
  have h₂ := (h _ _ (maps_near hg 0 4 (by decide)) _ (maps_near hg 4 3 (by decide))
    (maps_near hg 3 0 (by decide))).2 hg.second
  have hm : 0 ≠ g 0 := by simpa using hg.moves _ (singleton_face 0)
  rcases h₁ with h | h | h
  · exact hm h.symm
  · rw [h] at h₂
    exact (by decide : ¬ ((1 : V) = 0 ∨ (1 : V) = 3 ∨ (1 : V) = 4)) h₂
  · rw [h] at h₂
    exact (by decide : ¬ ((2 : V) = 0 ∨ (2 : V) = 3 ∨ (2 : V) = 4)) h₂

end TopologyByExample.FaceDisc
