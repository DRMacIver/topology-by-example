/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite

/-!
# Removing a branch captured by a prescribed alphabet

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- The branches of the family that lie over the indicated alphabet. -/
def confined (B : Set (ℕ → I)) (S : Set I) := {x ∈ B | range x ⊆ S}

variable {S : Set I}

theorem recorded (x : Row (chains B)) (h : ¬(x.val ∩ over S).Finite) :
    ∃ a ∈ confined B S, x.val = path a := by
  rcases restrict_chains x.mem S with ⟨t, _, ht⟩ | ⟨a, ha, he, hm⟩
  · exact (h ((initial_finite t).subset fun i hi ↦ (ht i hi.2).mp hi.1)).elim
  exact ⟨a, ⟨ha, he⟩, hm⟩

theorem remainder (xs : List (Row (chains B))) (h : ¬(add xs ∩ over S).Finite) :
    ∃ a ∈ confined B S, ∃ ys : List (Row (chains B)), ys.length < xs.length ∧
      add xs = path a ∆ add ys := by
  induction xs with
  | nil => exact (h (finite_empty.inter_of_left _)).elim
  | cons x xs ih =>
    by_cases hf : (x.val ∩ over S).Finite
    · have hn : ¬(add xs ∩ over S).Finite := by
        intro ht
        apply h
        apply (hf.union ht).subset
        rintro i ⟨hi, hi'⟩
        exact (symmDiff_subset_union hi).imp (fun ht ↦ ⟨ht, hi'⟩) (fun ht ↦ ⟨ht, hi'⟩)
      obtain ⟨a, ha, ys, hl, he⟩ := ih hn
      refine ⟨a, ha, x :: ys, Nat.succ_lt_succ hl, ?_⟩
      rw [add, add, he, symmDiff_left_comm]
    obtain ⟨a, ha, he⟩ := recorded x hf
    exact ⟨a, ha, xs, Nat.lt_succ_self _, by rw [add, he]⟩

/-- Translation by a branch supported over the chosen alphabet. -/
def translate (a : confined B S) (z : Space B) : Space B :=
  step (⟨path a.val, Or.inr (mem_image_of_mem path a.property.1)⟩, z)

theorem continuous_translate (a : confined B S) : Continuous (translate a) :=
  continuous_step.comp (continuous_const.prodMk continuous_id)

end TopologyByExample.ThinBranch
