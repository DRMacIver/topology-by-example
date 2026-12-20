/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParallelSquaresAction

/-!
# Fixed points and commutativity in parallel networks

With one direction the vertices are fixed, and with two parallel
edges of each label the point orbits have size at most two.
Allowing both directions gives a fixed-point-free reversal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.ParallelSquares

open Cayley (Plan)

variable (n : ℕ) [NeZero n] (weak : Bool)

theorem fixed : HomeomorphismFixedPointProperty (Space oneWay n weak) := by
  constructor
  intro h
  obtain ⟨_, -, he, -, -⟩ := (diagram oneWay n weak).preserves h (0, (), 0)
  exact ⟨_, he⟩

theorem free : ¬HomeomorphismFixedPointProperty (Space twoWay n weak) := by
  let P := diagram twoWay n weak
  let a := symmetry twoWay n weak false true (fun _ ↦ 1)
  have hv (b : Bool) : a.nodes b ≠ b := by
    change swap false true b ≠ b
    cases b <;> decide
  intro h
  obtain ⟨z, hz⟩ := h.out a.act
  by_cases hm : z ∈ range P.vertex
  · obtain ⟨b, rfl⟩ := hm
    rw [Plan.Symmetry.act_vertex] at hz
    exact hv b (P.vertex_injective hz)
  obtain ⟨e, he⟩ := P.cover hm
  rw [P.strip_eq] at he
  obtain ⟨x, hx, rfl⟩ := he
  rw [Plan.Symmetry.act_put] at hz
  have hn : e ≠ a.edges e := by
    intro hh
    apply hv (P.src e)
    exact (a.src e).trans (congrArg P.src hh.symm)
  exact (P.signal_ne e x).mpr hx
    ((congrArg (P.signal e) hz.symm).trans (P.signal_other _ _ hn x))

private theorem two_images (x : Space oneWay 2 weak) :
    ∃ y, ∀ h : Space oneWay 2 weak ≃ₜ Space oneWay 2 weak, h x = x ∨ h x = y := by
  let P := diagram oneWay 2 weak
  obtain ⟨⟨k, _, j⟩, t, rfl⟩ := P.edge_cases x
  refine ⟨P.put (k, (), 1 - j) t, fun h ↦ ?_⟩
  obtain ⟨_, i, hi⟩ := label_preserved oneWay 2 weak h k () j
  have alt : ∀ i j : Fin 2, i = j ∨ i = 1 - j := by decide
  rcases alt i j with rfl | rfl
  · exact Or.inl (hi t)
  exact Or.inr (hi t)

theorem abelian : AbelianHomeomorphismGroup (Space oneWay 2 weak) := by
  constructor
  intro f g
  apply Homeomorph.ext
  intro x
  obtain ⟨y, hy⟩ := two_images weak x
  have hf := hy f
  have hg := hy g
  have hfg := hy (f.trans g)
  have hgf := hy (g.trans f)
  have hu : f (g x) = f x ↔ g x = x := f.injective.eq_iff
  have hv : g (f x) = g x ↔ f x = x := g.injective.eq_iff
  simp only [Homeomorph.trans_apply] at *
  grind

end TopologyByExample.ParallelSquares
