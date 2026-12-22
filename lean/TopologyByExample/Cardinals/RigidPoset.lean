/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Spaces.RigidPoset
public import TopologyByExample.Theorems.TriageBatch4Theorems
import all TopologyByExample.Spaces.RigidPoset

/-!
# Cardinal functions of the rigid nine-point order

The top points of the three chains are dense and form an antichain, and the two minimal points
are the only closed points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample.RigidPoset

open DecoratedSuspension Cardinals.Unfloored

private def rel : Chains ⊕ Unit ⊕ Option (Fin 1) → Chains ⊕ Unit ⊕ Option (Fin 1) → Bool
  | .inl x, .inl y => below y x
  | .inl _, .inr _ => true
  | .inr _, .inl _ => false
  | .inr (.inl _), .inr (.inl _) => true
  | .inr (.inr _), .inr (.inr none) => true
  | .inr (.inr (some _)), .inr (.inr (some _)) => true
  | _, _ => false

private def table : Table (Chains ⊕ Unit ⊕ Option (Fin 1)) Space where
  point := (Equiv.sumCongr (Equiv.refl _) ((Equiv.sumCongr (Equiv.refl _)
    (VPoset.equivOption 1).symm).trans (PosetSum.equivSum _ _).symm)).trans
      (OrdinalSumLeft.equivSum _ _).symm
  rel := rel
  spec i j := by
    rcases i with x | p <;> rcases j with y | q
    · exact (OrdinalSumLeft.openEmbedding.isInducing.specializes_iff).trans
        (specializes_iff x y)
    · exact iff_of_true (OrdinalSumLeft.base_specializes_top _ _) rfl
    · exact iff_of_false (OrdinalSumLeft.not_top_specializes_base _ _) (by simp [rel])
    · refine (OrdinalSumLeft.top_specializes_top_iff _ _).trans ?_
      rcases p with p | _ | p <;> rcases q with q | _ | q
      · exact iff_of_true le_rfl rfl
      · exact iff_of_false id (by simp [rel])
      · exact iff_of_false id (by simp [rel])
      · exact iff_of_false id (by simp [rel])
      · exact iff_of_true le_rfl rfl
      · exact iff_of_false id (by simp [rel])
      · exact iff_of_false id (by simp [rel])
      · exact iff_of_true trivial rfl
      · exact iff_of_true (Subsingleton.elim p q ▸ le_rfl) rfl

/-- The size and weight are nine, the density and spread are three, and the Lindelöf degree and
extent are two. -/
theorem finiteProfile : Profile Space 9 9 3 2 3 2 := by
  have : T0Space Space := rigid_t0Space
  exact table.profile_t0
    ![.inl (.inl (0 : Fin 1)), .inl (.inr (.inl (1 : Fin 2))), .inl (.inr (.inr (2 : Fin 3)))]
    ![.inr (.inl ()), .inr (.inr none)]
    ![.inl (.inl (0 : Fin 1)), .inl (.inr (.inl (1 : Fin 2))), .inl (.inr (.inr (2 : Fin 3)))]
    (fun
      | .inl (.inl _) => 0
      | .inl (.inr (.inl _)) => 1
      | .inl (.inr (.inr _)) => 2
      | .inr (.inl _) => 0
      | .inr (.inr _) => 1)
    (by decide +kernel)

/-- The space has nine points. -/
theorem size : Cardinal.mk Space = 9 := by simpa using finiteProfile.size

end TopologyByExample.RigidPoset
