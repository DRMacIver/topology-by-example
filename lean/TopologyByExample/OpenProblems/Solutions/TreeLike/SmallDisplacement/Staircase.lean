/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.StairPieces
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverGluing

/-!
# Staircases have tree covers

For a Hausdorff space `T` with tree covers, a finite set `C ⊆ T` and a point `c`, the staircase
`stair c C n ⊆ T ^ (n + 1)` (tuples equal to `c` before some index and lying in `C` after it) has
tree covers (`hasTreeCovers_stair`).

The proof is by induction on `n`. The staircase in `T ^ 1` is the whole space, a copy of `T`. The
staircase in `T ^ (n + 2)` is the union of a copy of `T` (the tuples equal to `c` except in the
last coordinate) and, for each `c' ∈ C`, a copy of the staircase in `T ^ (n + 1)` (the tuples
with last coordinate `c'` whose initial part lies in that staircase). All these pieces are
closed, the first meets each of the others in a single point, and the others are pairwise
disjoint. Adding the pieces one at a time, each new piece meets the union so far in exactly one
point, so the one-point gluing lemma applies at every stage. The argument is elementary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike.SmallDisplacement

/-- For a Hausdorff space `T` with tree covers, a finite `C ⊆ T` and a point `c`, every staircase
`stair c C n` has tree covers. -/
theorem hasTreeCovers_stair {T : Type*} [TopologicalSpace T] [T2Space T] (hT : HasTreeCovers T)
    {C : Set T} (hC : C.Finite) (c : T) (n : ℕ) : HasTreeCovers (stair c C n) := by
  classical
  induction n with
  | zero =>
    exact hasTreeCovers_of_homeomorph
      ((Homeomorph.funUnique (Fin 1) T).symm.trans
        ((Homeomorph.Set.univ _).symm.trans (Homeomorph.setCongr (stair_zero c C).symm))) hT
  | succ n ih =>
    have hCc : IsClosed C := hC.isClosed
    have key : ∀ s : Finset T, IsClosed (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∧
        HasTreeCovers ↥(stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        have h0 : stairTop c n ∪ ⋃ c' ∈ (∅ : Finset T), stairPiece c C n c' = stairTop c n := by
          simp
        rw [h0]
        exact ⟨isClosed_stairTop c n,
          hasTreeCovers_of_homeomorph (stairTopHomeomorph c n).symm hT⟩
      | insert a s ha ihs =>
        have heq : stairTop c n ∪ ⋃ c' ∈ insert a s, stairPiece c C n c' =
            (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∪ stairPiece c C n a := by
          rw [Finset.set_biUnion_insert, union_comm (stairPiece c C n a), union_assoc]
        have hint : (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∩ stairPiece c C n a =
            {Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) a} := by
          rw [union_inter_distrib_right, iUnion₂_inter, stairTop_inter_stairPiece]
          have : ⋃ c' ∈ s, stairPiece c C n c' ∩ stairPiece c C n a = ∅ := by
            simp only [iUnion_eq_empty]
            refine fun c' hc' ↦ stairPiece_inter_stairPiece c C n ?_
            rintro rfl
            exact ha hc'
          rw [this, union_empty]
        have hQ := isClosed_stairPiece c hCc n a
        rw [heq]
        exact ⟨ihs.1.union hQ, hasTreeCovers_union ihs.1 hQ hint ihs.2
          (hasTreeCovers_of_homeomorph (stairPieceHomeomorph c C n a).symm ih)⟩
    have hS : stair c C (n + 1) = stairTop c n ∪ ⋃ c' ∈ hC.toFinset, stairPiece c C n c' := by
      rw [stair_succ]
      simp
    rw [hS]
    exact (key _).2

end TopologyByExample.TreeLike.SmallDisplacement
