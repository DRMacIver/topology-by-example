/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.IsolatedArrows

/-!
# Independent swaps and singleton restrictions

Use the seven-element inverse monoid from `IsolatedArrows`.
This time take arbitrary coordinatewise permutations of all pairs,
the empty map, and just the partial maps with singleton domain
and image within one pair. A permutation preserves singleton size,
so these maps are closed under composition and inversion.

Commuting with the partial identity on the left point of each pair
forces every coordinate to be idempotent.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.IsolatedArrows

namespace Piece

/-- Full permutations have two-point domain. -/
def full : Piece → Bool
  | both | flip => true
  | _ => false

theorem full_mul (x y : Piece) : full (x * y) = (full x && full y) := by
  cases x <;> cases y <;> rfl

theorem full_rev (x : Piece) : full (rev x) = full x := by
  cases x <;> rfl

end Piece

open Piece

/-- Either every restriction to a pair is a permutation, or at most one
restriction is nonempty and it is a singleton map. -/
def swaps : Subsemigroup (ℝ → Piece) where
  carrier := {x | (∀ i j, full (x i) = full (x j)) ∧
    ∀ i j, j ≠ i → full (x i) = true ∨ x i = .none ∨ x j = .none}
  mul_mem' := by
    intro x y hx hy
    constructor
    · intro i j
      change full (x i * y i) = full (x j * y j)
      rw [full_mul, full_mul, hx.1 i j, hy.1 i j]
    · intro i j h
      change full (x i * y i) = true ∨ x i * y i = .none ∨ x j * y j = .none
      rcases hx.2 i j h with hxi | hxi | hxj
      · rcases hy.2 i j h with hyi | hyi | hyj
        · left
          rw [full_mul, hxi, hyi]
          rfl
        · exact Or.inr (Or.inl (by rw [hyi, zero_right]))
        · exact Or.inr (Or.inr (by rw [hyj, zero_right]))
      · exact Or.inr (Or.inl (by rw [hxi, zero_left]))
      · exact Or.inr (Or.inr (by rw [hxj, zero_left]))

/-- Permutations of all pairs together with the empty and singleton maps. -/
abbrev T := ↥swaps

private theorem closed_swaps : IsClosed (swaps : Set (ℝ → Piece)) := by
  have h : (swaps : Set (ℝ → Piece)) =
      (⋂ i : ℝ, ⋂ j : ℝ, {x : ℝ → Piece | full (x i) = full (x j)}) ∩
      ⋂ i : ℝ, ⋂ j : ℝ, ⋂ _ : j ≠ i, {x : ℝ → Piece | full (x i) = true} ∪
        ({x | x i = Piece.none} ∪ {x | x j = Piece.none}) := by
    ext x
    simp only [mem_iInter, mem_inter_iff, mem_union, mem_ofPred_eq]
    rfl
  rw [h]
  have hc (i : ℝ) : Continuous (fun x : ℝ → Piece => full (x i)) :=
    (show Continuous full from continuous_of_discreteTopology).comp (continuous_apply i)
  refine IsClosed.inter (isClosed_iInter fun i => isClosed_iInter fun j =>
    isClosed_eq (hc i) (hc j)) ?_
  exact isClosed_iInter fun i => isClosed_iInter fun j => isClosed_iInter fun _ =>
    (isClosed_eq (hc i) continuous_const).union
      ((isClosed_eq (continuous_apply i) continuous_const).union
        (isClosed_eq (continuous_apply j) continuous_const))

private def dual (x : T) : T := by
  refine ⟨fun i => rev (x.val i), ?_, ?_⟩
  · intro i j
    exact (full_rev _).trans ((x.property.1 i j).trans (full_rev _).symm)
  · intro i j h
    rcases x.property.2 i j h with h1 | h2 | h3
    · exact Or.inl ((full_rev _).trans h1)
    · exact Or.inr (Or.inl (congrArg rev h2))
    · exact Or.inr (Or.inr (congrArg rev h3))

/-- The permutation cube together with all singleton restrictions and zero
is a compact inverse semigroup. -/
theorem compactSwaps : IsCompactInverseSemigroup T := by
  have hc : Continuous dual := by
    apply Continuous.subtype_mk
    refine continuous_pi fun i => ?_
    exact (show Continuous rev from continuous_of_discreteTopology).comp
      ((continuous_apply i).comp continuous_subtypeVal)
  refine ⟨isCompact_iff_compactSpace.mp closed_swaps.isCompact, inferInstance,
    continuous_mul, dual, hc, fun x => ⟨?_, ?_, ?_⟩⟩
  · exact Subtype.ext (funext fun i => (Piece.laws (x.val i)).1)
  · exact Subtype.ext (funext fun i => (Piece.laws (x.val i)).2)
  · intro y hxy hyx
    exact Subtype.ext (funext fun i => Piece.unique (x.val i) (y.val i)
      (congrFun (congrArg Subtype.val hxy) i) (congrFun (congrArg Subtype.val hyx) i))

private noncomputable def test (i : ℝ) : T := by
  let y : ℝ → Piece := fun j => if j = i then .left else .none
  have hm (j : ℝ) : full (y j) = false := by unfold y; split <;> rfl
  refine ⟨y, fun j k => (hm j).trans (hm k).symm, fun j k h => Or.inr ?_⟩
  by_cases hji : j = i
  · exact Or.inr (ite_eq_right (show k ≠ i by rwa [← hji]))
  · exact Or.inl (ite_eq_right hji)

/-- The part of T commuting with every idempotent. -/
abbrev C := ↥(maxCliffordSet T)

/-- The centralizer of all idempotents is closed. -/
theorem compact_part : CompactSpace C := by
  have : CompactSpace T := compactSwaps.1
  have h : maxCliffordSet T =
      ⋂ e : T, ⋂ _ : e * e = e, {x : T | x * e = e * x} := by
    ext x
    simp only [mem_iInter, mem_ofPred_eq]
  apply isCompact_iff_compactSpace.mp
  rw [h]
  exact (isClosed_iInter fun e => isClosed_iInter fun _ =>
    isClosed_eq (continuous_mul_const e) (continuous_const_mul e)).isCompact

/-- The singleton left identities detect every nonidentity permutation or arrow. -/
theorem idem_coordinate (x : C) (i : ℝ) : x.val.val i * x.val.val i = x.val.val i := by
  have he : test i * test i = test i := by
    refine Subtype.ext (funext fun j => ?_)
    change (test i).val j * (test i).val j = (test i).val j
    by_cases h : j = i <;> simp [test, h] <;> rfl
  have hc : x.val.val i * (test i).val i = (test i).val i * x.val.val i :=
    congrFun (congrArg Subtype.val (x.property _ he)) i
  have ht : (test i).val i = .left := by simp [test]
  rw [ht] at hc
  exact of_comm_left _ hc

end TopologyByExample.OpenProblems.Resolved.IsolatedArrows
