/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FineRefinement
import Mathlib.Tactic.Linarith

/-!
# The number of positive coordinates after subdivision

The support in a subdivision is a chain of nonempty
subsets of the original support. Its length is at most
the size of that support. Iterate while retaining this
pointwise estimate as well as the uniform mesh bound.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

theorem support_subdivision (x : Poly (Faces P)) :
    (support x).card ≤ (support (Realization.subdivision P x)).card := by
  let f := fun A : Faces P ↦ (vset A).card
  have hi : Set.InjOn f (support x : Set (Faces P)) := by
    intro A ha B hb he
    rcases support_face x A ha B hb with h | h
    · exact h.eq_or_lt.resolve_right fun e ↦ (card_strict e).ne he
    · exact (h.eq_or_lt.resolve_right fun e ↦ (card_strict e).ne he.symm).symm
  have hs : (support x).image f ⊆ Finset.Icc 1 (support (Realization.subdivision P x)).card := by
    intro i hi
    obtain ⟨A, ha, rfl⟩ := Finset.mem_image.mp hi
    exact Finset.mem_Icc.mpr ⟨Finset.card_pos.mpr (vset_nonempty _),
      Finset.card_le_card (show vset A ⊆ support (Realization.subdivision P x) from
        fun _ h ↦ mem_subdiv.mpr ⟨A, ha, h⟩)⟩
  have hc := Finset.card_le_card hs
  rwa [Finset.card_image_of_injOn hi, Nat.card_Icc, Nat.add_sub_cancel] at hc

namespace Refinement

/-- The inverse homeomorphism never enlarges the support. -/
def Thin (D : Refinement Q P) : Prop :=
  ∀ x, (support x).card ≤ (support (D.homeo x)).card

theorem iterate_thin {n : ℕ} (hn : 0 < n) (h : Rank P n) (k : ℕ) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (D : Refinement Q P),
      Rank Q n ∧ Mesh D.homeo (rate n ^ k * 2) ∧ D.Thin := by
  induction k with
  | zero =>
    refine ⟨P, inferInstance, inferInstance, same P, h, ?_, fun _ ↦ le_rfl⟩
    rw [pow_zero, one_mul]
    exact Mesh.two _
  | succ k ih =>
    obtain ⟨Q, _, _, D, hr, hd, ht⟩ := ih
    refine ⟨Faces Q, inferInstance, inferInstance, (once Q).trans D, hr.faces, ?_,
      fun x ↦ (support_subdivision x).trans (ht _)⟩
    rw [pow_succ', mul_assoc]
    exact hd.subdivide D.bary (mul_nonneg (pow_nonneg (rate_nonneg hn) _) (by norm_num)) hr

theorem fine_thin (P : Type) [PartialOrder P] [Fintype P] [Nonempty P]
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (Q : Type) (_ : PartialOrder Q) (_ : Fintype Q) (D : Refinement Q P), D.Thin ∧
      ∀ p : Q, ∀ x ∈ star p, ∀ y ∈ star p, gap (D.homeo x) (D.homeo y) < ε := by
  have hn : 0 < Fintype.card P := Fintype.card_pos
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (show 0 < ε / 4 by linarith) (rate_lt hn)
  obtain ⟨Q, _, _, D, _, hd, ht⟩ := iterate_thin hn (rank_card P) k
  refine ⟨Q, inferInstance, inferInstance, D, ht, ?_⟩
  intro p x hx y hy
  exact (hd.same_star D.bary hx hy).trans_lt (by linarith)

end Refinement

end Poly

end TopologyByExample.CellLike
