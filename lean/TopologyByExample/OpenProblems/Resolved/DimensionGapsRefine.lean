/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsRelative
import Mathlib.Tactic

/-!
# Refinement by cliques

A vertex remembers a clique containing it. Two refined vertices are
adjacent when each belongs to the other's clique. The middle vertex of
a two-edge walk witnesses adjacency of the projected endpoints.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

namespace Refine

variable (A : Graph)

/-- A vertex together with a clique containing it. -/
abbrev V := {p : A.V × Set A.V // p.1 ∈ p.2 ∧ ∀ x ∈ p.2, ∀ y ∈ p.2, A.adj x y}

/-- Adjacency in the refinement. -/
def edge (x y : V A) : Prop := x.val.1 ∈ y.val.2 ∧ y.val.1 ∈ x.val.2

/-- Lift the ends of an edge to the clique consisting of those ends. -/
def tip (x y : A.V) (e : A.adj x y) : V A := by
  refine ⟨(x, {x, y}), by simp, ?_⟩
  intro u hu v hv
  simp only [mem_insert_iff, mem_singleton_iff] at hu hv
  rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
  all_goals first | exact A.refl _ | exact e | exact A.symm e

/-- Lift an edge to a pair of marked cliques. -/
theorem lift (x y : A.V) (e : A.adj x y) :
    edge A (tip A x y e) (tip A y x (A.symm e)) :=
  ⟨by simp [tip], by simp [tip]⟩

/-- Fibers are complete. -/
theorem same (x y : V A) (h : x.val.1 = y.val.1) : edge A x y :=
  ⟨h.symm ▸ y.property.1, h ▸ x.property.1⟩

/-- A singleton clique above a vertex. -/
def pick (x : A.V) : V A := ⟨(x, {x}), by simp, by simp [A.refl]⟩

/-- Graph of cliques with distinguished vertices. -/
def graph : Graph where
  V := V A
  finite := by unfold V; infer_instance
  nonempty := ⟨pick A (Classical.arbitrary _)⟩
  adj := edge A
  refl x := same A x x rfl
  symm h := h.symm
  conn P h x y := by
    have eq (i : V A) : P i ↔ P (pick A i.val.1) := h _ _ (same A _ _ rfl)
    refine (eq x).trans (Iff.trans ?_ (eq y).symm)
    apply A.conn (P ∘ pick A)
    intro u v e
    exact (eq (tip A u v e)).symm.trans
      ((h _ _ (lift A u v e)).trans (eq (tip A v u (A.symm e))))

/-- Forget the clique. -/
def down : CEpi (graph A) A where
  f x := x.val.1
  onto x := ⟨pick A x, rfl⟩
  hom := by
    intro x y e
    exact x.property.2 _ x.property.1 _ e.2
  lift x y e := ⟨tip A x y e, tip A y x (A.symm e), rfl, rfl, lift A x y e⟩
  fibers _ _ h x y hx hy := h _ _ hx hy (same A _ _ (hx.trans hy.symm))

/-- The two ends of a walk of length two project into the middle clique. -/
theorem two {x y z : (graph A).V} (h : (graph A).adj x y) (k : (graph A).adj y z) :
    A.adj (down A x) (down A z) := y.property.2 _ h.1 _ k.2

/-- Use the values of the labeling in a small ball for the clique. -/
theorem core : Core (down A) := by
  refine ⟨pick A, fun _ ↦ rfl, fun g hg r hr ↦ ?_⟩
  obtain ⟨δ, hδ, e⟩ := hg
  let d := min r (δ / 2)
  have hd : 0 < d := lt_min hr (half_pos hδ)
  let s p := g '' {q | dist p q < d}
  have hit (p : Q) : g p ∈ s p := ⟨p, by simpa using hd, rfl⟩
  have clique (p) : ∀ x ∈ s p, ∀ y ∈ s p, A.adj x y := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    exact e _ _ ((dist_triangle_left a b p).trans_lt
      (by linarith [(lt_min_iff.mp (show dist p a < d from ha)).2,
        (lt_min_iff.mp (show dist p b < d from hb)).2]))
  let l (p : Q) : (graph A).V := ⟨(g p, s p), hit p, clique p⟩
  refine ⟨l, ⟨d, hd, fun p q h ↦ ⟨⟨p, show dist q p < d by rwa [dist_comm], rfl⟩,
    ⟨q, h, rfl⟩⟩⟩, fun _ ↦ rfl, fun p hp ↦ ?_⟩
  refine Subtype.ext (Prod.ext rfl (show s p = {g p} from ?_))
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (hit _))
  rintro _ ⟨q, hq, rfl⟩
  exact hp q (lt_min_iff.mp hq).1

/-- Two successive refinements control walks of length three. -/
theorem three {x y z w : (graph (graph A)).V}
    (e : (graph (graph A)).adj x y) (h : (graph (graph A)).adj y z)
    (k : (graph (graph A)).adj z w) :
    A.adj (((down A).comp (down (graph A))) x) (((down A).comp (down (graph A))) w) :=
  two A (two (graph A) e h) ((down (graph A)).hom k)

end Refine

end TopologyByExample.OpenProblems.Resolved.SquareTower
