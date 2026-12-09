/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.InducedMap
public import TopologyByExample.OpenProblems.Solutions.TreeLike.Realization

/-!
# Coincidence points of simplicial maps

Let `φ ψ : V → W` be maps of vertices of finite graphs `G` and `H`, each sending every edge of `G`
to a vertex or an edge of `H`. The induced simplicial maps of the geometric realizations have a
coincidence point if and only if `φ` and `ψ` agree at some vertex, or some edge `a b` of `G` is
mapped by `φ` and `ψ` with its endpoints exchanged: `φ a = ψ b` and `φ b = ψ a`
(`exists_simplicialMap_eq_iff`). In the second case the midpoint of the edge is a coincidence
point. Conversely, a point of the realization is a vertex point or a point
`(1 - t) a + t b` of an edge, which both maps send to the corresponding combinations of the images
of the endpoints, and comparing coefficients gives one of the two alternatives.

For a sequence of vertex maps `h n : V (n + 1) → V n`, the composite vertex maps
`vIter h k n : V (n + k) → V n` induce the composites `iter` of the simplicial maps
(`iter_simplicialMap`). Together these reduce the absence of coincidence points of composite
simplicial maps, the hypothesis of `not_periodic_inducedMap`, to a finite combinatorial check.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.TreeLike

section Coincidence

variable {V W : Type*} [Fintype V] [Fintype W] [DecidableEq W]
variable {G : SimpleGraph V} {H : SimpleGraph W} {φ ψ : V → W}

/-- Two simplicial maps between realizations of finite graphs have a coincidence point if and only
if the vertex maps agree at a vertex or exchange the endpoints of an edge. -/
theorem exists_simplicialMap_eq_iff (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b))
    (hψ : ∀ a b, G.Adj a b → ψ a = ψ b ∨ H.Adj (ψ a) (ψ b)) :
    (∃ x : Realization G, simplicialMap φ hφ x = simplicialMap ψ hψ x) ↔
      (∃ v, φ v = ψ v) ∨ ∃ a b, G.Adj a b ∧ φ a = ψ b ∧ φ b = ψ a := by
  classical
  constructor
  · rintro ⟨⟨x, hx⟩, hxe⟩
    have h : pushforward φ x = pushforward ψ x := congrArg Subtype.val hxe
    rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨a, b, hab, h0, h1, hxe⟩
    · refine Or.inl ⟨v, ?_⟩
      rw [pushforward_single, pushforward_single] at h
      have h' := congrFun h (φ v)
      by_contra hv
      simp [hv] at h'
    · set t := x b
      clear_value t
      subst hxe
      rw [pushforward_segPoint, pushforward_segPoint] at h
      by_cases ha : φ a = ψ a
      · exact Or.inl ⟨a, ha⟩
      by_cases hb : φ b = ψ b
      · exact Or.inl ⟨b, hb⟩
      refine Or.inr ⟨a, b, hab, ?_⟩
      have e1 := congrFun h (φ a)
      have e2 := congrFun h (φ b)
      simp only [segPoint_apply, Pi.single_apply, ha, hb] at e1 e2
      by_contra hs
      by_cases h3 : φ a = ψ b <;> by_cases h4 : φ b = ψ a <;>
        by_cases h5 : φ a = φ b <;> simp_all
  · rintro (⟨v, hv⟩ | ⟨a, b, hab, h1, h2⟩)
    · refine ⟨vertex G v, ?_⟩
      rw [simplicialMap_vertex, simplicialMap_vertex, hv]
    · refine ⟨⟨segPoint a b (1 / 2), segPoint_mem_realization hab (by norm_num) (by norm_num)⟩,
        Subtype.ext ?_⟩
      change pushforward φ (segPoint a b (1 / 2)) = pushforward ψ (segPoint a b (1 / 2))
      rw [pushforward_segPoint, pushforward_segPoint, h1, h2, segPoint_comm]
      norm_num

end Coincidence

section Composite

variable {V : ℕ → Type*}

/-- The composite `V (n + k) → V n` of `k` consecutive vertex maps `h (n + k - 1), …, h n`. -/
def vIter (h : ∀ n, V (n + 1) → V n) : ∀ k n, V (n + k) → V n
  | 0, _ => id
  | k + 1, n => vIter h k n ∘ h (n + k)

/-- The empty composite of vertex maps is the identity. -/
@[simp] theorem vIter_zero (h : ∀ n, V (n + 1) → V n) (n : ℕ) (v : V (n + 0)) :
    vIter h 0 n v = v := rfl

/-- A composite of `k + 1` vertex maps first applies the bottom map `h (n + k)`. -/
theorem vIter_succ (h : ∀ n, V (n + 1) → V n) (k n : ℕ) (v : V (n + (k + 1))) :
    vIter h (k + 1) n v = vIter h k n (h (n + k) v) := rfl

variable {G : ∀ n, SimpleGraph (V n)} {h : ∀ n, V (n + 1) → V n}

/-- Composites of vertex maps sending edges to vertices or edges again do so. -/
theorem vIter_adj (hh : ∀ n a b, (G (n + 1)).Adj a b → h n a = h n b ∨ (G n).Adj (h n a) (h n b)) :
    ∀ k n a b, (G (n + k)).Adj a b →
      vIter h k n a = vIter h k n b ∨ (G n).Adj (vIter h k n a) (vIter h k n b)
  | 0, _, _, _, hab => Or.inr hab
  | k + 1, n, a, b, hab => comp_adj (vIter_adj hh k n) (hh (n + k)) a b hab

variable [∀ n, Fintype (V n)] [∀ n, DecidableEq (V n)]

/-- The pushforward along the identity is the identity. -/
theorem pushforward_id {U : Type*} [Fintype U] [DecidableEq U] (x : U → ℝ) :
    pushforward id x = x := by
  funext w
  rw [pushforward_apply]
  simp [Finset.filter_eq']

/-- The composites of the simplicial maps induced by a sequence of vertex maps are the simplicial
maps induced by the composite vertex maps. -/
theorem iter_simplicialMap
    (hh : ∀ n a b, (G (n + 1)).Adj a b → h n a = h n b ∨ (G n).Adj (h n a) (h n b)) (k n : ℕ) :
    iter (X := fun n ↦ Realization (G n)) (fun n ↦ simplicialMap (h n) (hh n)) k n =
      simplicialMap (vIter h k n) (vIter_adj hh k n) := by
  induction k with
  | zero =>
    ext x : 1
    exact Subtype.ext (pushforward_id (x : V n → ℝ)).symm
  | succ k ih =>
    ext x : 1
    change iter (X := fun n ↦ Realization (G n)) (fun n ↦ simplicialMap (h n) (hh n)) k n
      (simplicialMap (h (n + k)) (hh (n + k)) x) = _
    rw [ih]
    exact Subtype.ext (pushforward_pushforward _ _ _)

end Composite

end TopologyByExample.TreeLike
