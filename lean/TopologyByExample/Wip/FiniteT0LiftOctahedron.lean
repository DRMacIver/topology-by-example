/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Cover
public import TopologyByExample.Wip.FiniteT0TrianglePairing
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting an octahedron in an order cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Dual.OrderCover

open OrderHomologyR

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q] {π : P → Q}

/-- Lift the bottom and middle levels below one chosen top vertex.
Either top vertex then lifts above every middle vertex by using the
star of a common bottom vertex. -/
theorem lift_octahedron (h : OrderCover π) (sur : Function.Surjective π)
    (a b c : Bool → Q) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k) :
    ∃ A B C : Bool → P, (∀ i j, A i < B j) ∧ (∀ j k, B j < C k) ∧
      (∀ i, π (A i) = a i) ∧ (∀ j, π (B j) = b j) ∧ (∀ k, π (C k) = c k) := by
  obtain ⟨x, hx⟩ := sur (c false)
  have ax (i) : a i ≤ π x := hx.symm ▸ ((ab i false).trans (bc false false)).le
  have bx (j) : b j ≤ π x := hx.symm ▸ (bc j false).le
  let A i := h.lift x (a i)
  let B j := h.lift x (b j)
  let C k := h.lift (A false) (c k)
  have pa (i) : π (A i) = a i := h.proj_lift (.inr (ax i))
  have pb (j) : π (B j) = b j := h.proj_lift (.inr (bx j))
  have ac (k) : π (A false) ≤ c k := by rw [pa]; exact ((ab false false).trans (bc false k)).le
  have pc (k) : π (C k) = c k := h.proj_lift (.inl (ac k))
  have u (i j) : A i < B j := by
    refine lt_of_le_of_ne (h.lift_le (.inr (ax i)) (.inr (bx j)) (ab i j).le) ?_
    exact fun eq ↦ (ab i j).ne ((pa i).symm.trans ((congrArg π eq).trans (pb j)))
  refine ⟨A, B, C, u, ?_, pa, pb, pc⟩
  intro j k
  have le := h.lift_le (.inl (h.mono (u false j).le)) (.inl (ac k))
    ((pb j).le.trans (bc j k).le)
  rw [h.lift_proj (.inl (u false j).le)] at le
  exact lt_of_le_of_ne le fun eq ↦ (bc j k).ne ((pb j).symm.trans ((congrArg π eq).trans (pc k)))

theorem detect [TopologicalSpace P] [Topology.IsUpperSet P]
    (small : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (a b c : Bool → P) (ab : ∀ i j, a i < b j) (bc : ∀ j k, b j < c k)
    (w : P → P → P → ZMod 3) (hw : ∀ p q r s, p < q → q < r → r < s →
      w q r s - w p r s + w p q s - w p q r = 0)
    (hit : ∀ i j k, w (a i) (b j) (c k) = if i && j && k then 1 else 0) :
    ¬ Subsingleton (SingularHomology ℤ P 2) := by
  let W := Set.range a ∪ Set.range b ∪ Set.range c
  have : Finite W := (((Set.finite_range a).union (Set.finite_range b)).union
    (Set.finite_range c)).to_subtype
  exact octahedron_obstruction small (OrderHomology.inclSub W)
    (fun i ↦ ⟨a i, .inl (.inl (Set.mem_range_self i))⟩)
    (fun j ↦ ⟨b j, .inl (.inr (Set.mem_range_self j))⟩)
    (fun k ↦ ⟨c k, .inr (Set.mem_range_self k)⟩)
    ab bc w hw 1 one_ne_zero hit

assert_standard_axioms lift_octahedron
assert_standard_axioms detect

end TopologyByExample.FinitePoset.Dual.OrderCover
