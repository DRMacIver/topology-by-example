/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Tactic.DeriveFintype

/-!
# A compact inverse semigroup of partial identities and isolated arrows

Take all partial identities on a disjoint union of two-point sets.
Within each pair add the two singleton partial maps between distinct
points and the swap on that pair. Their products with maps supported
on other pairs vanish.

In each coordinate the seven maps are the empty map, the identity, the
two singleton identities, the two arrows and the swap. We use the multiplication
table of this finite inverse monoid. The full semigroup is a closed
subsemigroup of its product indexed by the real numbers.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.IsolatedArrows

/-- The symmetric inverse monoid on a two-point set. -/
inductive Piece
  | none | both | left | right | forward | backward | flip
  deriving DecidableEq, Fintype

namespace Piece

/-- Composition of partial bijections of a pair. -/
def compose : Piece → Piece → Piece
  | none, _ | _, none => none
  | both, a | a, both => a
  | left, left | forward, backward => left
  | right, right | backward, forward => right
  | left, forward | forward, right => forward
  | right, backward | backward, left => backward
  | flip, flip => both
  | left, flip | flip, right => forward
  | right, flip | flip, left => backward
  | forward, flip | flip, backward => left
  | backward, flip | flip, forward => right
  | _, _ => none

instance : Semigroup Piece where
  mul := compose
  mul_assoc := by
    intro x y z
    cases x <;> cases y <;> cases z <;> rfl

instance : TopologicalSpace Piece := ⊥
instance : DiscreteTopology Piece := ⟨rfl⟩
instance : ContinuousMul Piece := ⟨continuous_of_discreteTopology⟩

/-- The inverse partial bijection. -/
def rev : Piece → Piece
  | forward => backward
  | backward => forward
  | x => x

theorem zero_left (x : Piece) : none * x = none := by cases x <;> rfl
theorem zero_right (x : Piece) : x * none = none := by cases x <;> rfl

theorem laws (x : Piece) : x * rev x * x = x ∧ rev x * x * rev x = rev x := by
  cases x <;> exact ⟨rfl, rfl⟩

theorem unique (x y : Piece) : x * y * x = x → y * x * y = y → y = rev x := by
  cases x <;> cases y <;> decide

theorem rev_idem (x : Piece) : x * x = x → rev x * rev x = rev x := by
  cases x <;> decide

theorem idem_mul (x y : Piece) : x * x = x → y * y = y → x * y * (x * y) = x * y := by
  cases x <;> cases y <;> decide

theorem idem_comm (x y : Piece) : x * x = x → y * y = y → x * y = y * x := by
  cases x <;> cases y <;> decide

theorem of_comm_left (x : Piece) : x * left = left * x → x * x = x := by
  cases x <;> decide

end Piece

/-- Nonidentity arrows can occur only on a single pair, with empty
maps everywhere else. -/
def arrows : Subsemigroup (ℝ → Piece) where
  carrier := {x | ∀ i j, j ≠ i → x i * x i = x i ∨ x j = Piece.none}
  mul_mem' := by
    intro x y hx hy i j h
    change x i * y i * (x i * y i) = x i * y i ∨ x j * y j = Piece.none
    rcases hx i j h with hxi | hxj
    · rcases hy i j h with hyi | hyj
      · exact Or.inl (Piece.idem_mul _ _ hxi hyi)
      · exact Or.inr (by rw [hyj, Piece.zero_right])
    · exact Or.inr (by rw [hxj, Piece.zero_left])

/-- Partial identities and maps supported on a single pair. -/
abbrev S := ↥arrows

private theorem closed_arrows : IsClosed (arrows : Set (ℝ → Piece)) := by
  have h : (arrows : Set (ℝ → Piece)) =
      ⋂ i : ℝ, ⋂ j : ℝ, ⋂ _ : j ≠ i,
        {x : ℝ → Piece | x i * x i = x i} ∪ {x | x j = Piece.none} := by
    ext x
    simp only [mem_iInter, mem_union, mem_ofPred_eq]
    rfl
  rw [h]
  exact isClosed_iInter fun i => isClosed_iInter fun j => isClosed_iInter fun _ =>
    (isClosed_eq ((continuous_apply i).mul (continuous_apply i)) (continuous_apply i)).union
      (isClosed_eq (continuous_apply j) continuous_const)

/-- Invert the partial bijection in each coordinate. -/
def reverse (x : S) : S := by
  refine ⟨fun i => Piece.rev (x.val i), fun i j h => ?_⟩
  rcases x.property i j h with hi | hj
  · exact Or.inl (Piece.rev_idem _ hi)
  · exact Or.inr (congrArg Piece.rev hj)

/-- Product topology and coordinatewise reversal give a compact inverse semigroup. -/
theorem compactInverse : IsCompactInverseSemigroup S := by
  have hc : Continuous reverse := by
    apply Continuous.subtype_mk
    refine continuous_pi fun i => ?_
    exact (show Continuous Piece.rev from continuous_of_discreteTopology).comp
      ((continuous_apply i).comp continuous_subtypeVal)
  refine ⟨isCompact_iff_compactSpace.mp closed_arrows.isCompact, inferInstance,
    continuous_mul, reverse, hc, fun x => ⟨?_, ?_, ?_⟩⟩
  · exact Subtype.ext (funext fun i => (Piece.laws (x.val i)).1)
  · exact Subtype.ext (funext fun i => (Piece.laws (x.val i)).2)
  · intro y hxy hyx
    exact Subtype.ext (funext fun i => Piece.unique (x.val i) (y.val i)
      (congrFun (congrArg Subtype.val hxy) i) (congrFun (congrArg Subtype.val hyx) i))

end TopologyByExample.OpenProblems.Resolved.IsolatedArrows
