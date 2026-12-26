/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.TreeNorm
public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanRadical
import Mathlib.Algebra.Group.TypeTags.Hom

/-!
# A reflexively trivial countable abelian group

At every vertex there is a contractive homomorphism from the Boolean
grid group sending its marker to that vertex generator. Consequently
every vertex generator is in the kernel of every reflexive action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Multiplicative

namespace TopologyByExample.Banach.BooleanGrid.Tree

/-- Placing a grid at a vertex does not increase weighted word length. -/
theorem norm_place_le (t : Node) (x : Carrier) : ‖place t x‖ ≤ ‖x‖ := by
  refine weightedLength.lower value cost
    (weightedLength.le_one term (fun a ↦ (price_pos a).le) (place t x)) ?_
  rintro l rfl
  rw [map_list_sum, List.map_map]
  have h := weightedLength.le_cost term (fun a ↦ (price_pos a).le) (l.map (Prod.mk t))
  rw [List.map_map, List.map_map] at h
  exact h

/-- The copy of each grid gives a continuous homomorphism. -/
theorem continuous_place (t : Node) : Continuous (place t) :=
  AddMonoidHomClass.continuous_of_bound (place t) 1 fun x ↦
    (norm_place_le t x).trans_eq (one_mul _).symm

/-- Every vertex generator can be approximated simultaneously with zero
by two permuted words. -/
theorem hasPermutedWords_vertex (t : Node) : HasPermutedWords (ofAdd (vertex t)) 1 := by
  have h := hasPermutedWords_marker.map (AddMonoidHom.toMultiplicative (place t))
    (continuous_place t)
  rw [map_one] at h
  change HasPermutedWords (ofAdd (place t marker)) 1 at h
  rwa [place_marker] at h

/-- The root generator is nonzero. -/
theorem vertex_ne_zero (t : Node) : vertex t ≠ 0 := by
  change Finsupp.single t (1 : ZMod 2) ≠ 0
  simp

/-- It suffices to check an additive property on the vertex generators. -/
theorem induction_vertex (P : GroupSpace → Prop) (h₀ : P 0)
    (ha : ∀ x y, P x → P y → P (x + y)) (hv : ∀ t, P (vertex t)) : ∀ x, P x := by
  change ∀ x : Node →₀ ZMod 2, P x
  intro x
  induction x using Finsupp.induction_linear with
  | zero => exact h₀
  | add x y hx hy => exact ha x y hx hy
  | single t a =>
    rcases (show ∀ a : ZMod 2, a = 0 ∨ a = 1 by decide) a with rfl | rfl
    · rw [Finsupp.single_zero]
      exact h₀
    · exact hv t

/-- The entire tree group acts trivially in every strongly continuous
linear isometric representation on a reflexive real space. -/
theorem trivial {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (hV : IsReflexive V)
    (π : StrongLinearAction (Multiplicative GroupSpace) V)
    (g : Multiplicative GroupSpace) (v : V) : π.act g v = v := by
  refine induction_vertex (fun x ↦ π.act (ofAdd x) v = v) (π.one_act v) ?_ ?_ g.toAdd
  · intro x y hx hy
    rw [ofAdd_add, π.mul_act, hy, hx]
  · intro t
    rw [(hasPermutedWords_vertex t).act_eq hV π, π.one_act]

end TopologyByExample.Banach.BooleanGrid.Tree
