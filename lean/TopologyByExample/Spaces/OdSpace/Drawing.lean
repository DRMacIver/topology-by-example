/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Obstruction
public import TopologyByExample.Spaces.OdSpace.Segments

/-!
# Diagrams on repeated images of the coordinate star

For each edge choose a parametrisation by real numbers such that the
given map sends the relevant interval radially onto a marked arm.
Subdivide the parametrisation by pulling back the traversals. This
realises the expanded diagram under postcomposition by the bond.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

open Set Topology TopologyByExample.OdSpace

open Function

variable {n : ℕ} {Y : Type} [TopologicalSpace Y]

/-- A drawing of a diagram on Y as seen through a map to the coordinate star.
The edge parametrisations need only have the specified behaviour between
radius zero and their own terminal radius. -/
structure Drawing (G : Diagram n) (p : Y → OdSpace.Star (n + 1)) where
  /-- Vertex positions in Y. -/
  point : G.V → Y
  /-- Parametrisations by radius. -/
  path : G.E → C(ℝ, Y)
  /-- The positions at zero. -/
  start : ∀ e, path e 0 = point (G.lo e)
  /-- The terminal positions. -/
  finish : ∀ e, path e (1 + G.radius e) = point (G.hi e)
  /-- The specified radial behaviour of each edge. -/
  along : ∀ e r, r ∈ Icc 0 (1 + G.radius e) → p (path e r) = leg (G.arm e) r

namespace Drawing

variable {G : Diagram n} {p : Y → OdSpace.Star (n + 1)} (D : Drawing G p)

/-- The old parametrisations specify positions for all inserted vertices. -/
def vertex : G.Nodes → Y
  | Sum.inl x => D.point x
  | Sum.inr (e, k) => D.path e (cut n k.val)

theorem node_eq (e : G.E) (k : ℕ) (hk : k ≤ 2 * n + 2) :
    D.vertex (G.node e k) = D.path e (position n (G.radius e) k) := by
  by_cases h : k = 0
  · subst k
    simp [vertex, D.start]
  rcases hk.eq_or_lt with rfl | h'
  · simp [vertex, D.finish]
  rw [G.node_inside e ⟨by omega, h'⟩, vertex, position, ite_eq_right h'.ne]

include D in
/-- A drawing yields one of the expanded diagram for the composite with the bond. -/
theorem expand : Nonempty (Drawing G.subdivide (bond ∘ p)) := by
  choose f hs ht hm hf using fun e s ↦ traversal (G.arm e) (v := G.radius e) (G.bounds e) s
  refine ⟨⟨D.vertex, fun z ↦ (D.path z.1).comp (f z.1 z.2), ?_, ?_, ?_⟩⟩
  · rintro ⟨e, s⟩
    change D.path e (f e s 0) = D.vertex (G.node e s.start)
    have h : s.start ≤ 2 * n + 2 := by cases s <;> simp only [Segment.start] <;> omega
    rw [hs, D.node_eq _ _ h]
  · rintro ⟨e, s⟩
    change D.path e (f e s (1 + s.radius (G.arm e) (G.radius e))) =
      D.vertex (G.node e s.finish)
    have h : s.finish ≤ 2 * n + 2 := by cases s <;> simp only [Segment.finish] <;> omega
    rw [ht, D.node_eq _ _ h]
  rintro ⟨e, s⟩ r hr
  change bond (p (D.path e (f e s r))) = leg s.arm r
  rw [D.along _ _ (hm e s r)]
  exact hf e s r hr

/-- The identity sees the initial diagram as the coordinate arms themselves. -/
def initial (n : ℕ) : Drawing (Diagram.initial n) id where
  point x := Option.elim x (origin _) (fun i ↦ leg i 2)
  path i := ⟨leg i, continuous_leg i⟩
  start i := leg_zero i
  finish i := by
    change leg i (1 + 1) = leg i 2
    norm_num
  along _ _ _ := rfl

/-- Every level has a drawing that reads the corresponding iterate of the bond. -/
theorem iter (n k : ℕ) :
    Nonempty (Drawing (Diagram.iter n k) ((bond (n := n))^[k])) := by
  induction k with
  | zero => exact ⟨initial n⟩
  | succ k ih =>
    rw [Function.iterate_succ']
    exact ih.some.expand

end Drawing

end TopologyByExample.OdExpansion
