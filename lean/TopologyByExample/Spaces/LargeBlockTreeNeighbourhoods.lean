/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Theorems.LocalCoverObstructions
import all TopologyByExample.Spaces.LargeBlockTrees

/-!
# Local covering obstructions in the large block trees

The predecessor stars at the identity supply closed transversals
for a disjoint family inside every neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology FreeGroup

namespace TopologyByExample.LargeBlockTrees

variable {A : Type} [Uncountable A]

private theorem markers_closed (n : A → Option A) (hn : ∀ a, n a ≠ some a) :
    IsClosed (range fun a ↦ arm (prev a) (n a)) := by
  let f (a : A) := arm (prev a) (n a)
  have key {a b : A} {g : FreeGroup A} {x y : Option A} (h : a ≠ b)
      (ha : f a = arm g x) (hb : f b = arm g y) : prev a = g := by
    by_contra he
    have hy : coord (prev a) (star (prev b) (n b)) = some a :=
      (away (show prev a ≠ prev b from fun e ↦ h (prev_inj e)) _).trans (other h)
    have hx : coord (prev a) (star (prev a) (n a)) = n a := own _ _
    rw [show star (prev a) (n a) = star g x from vertex.injective ha, away he] at hx
    rw [show star (prev b) (n b) = star g y from vertex.injective hb, away he] at hy
    exact hn a (hx.symm.trans hy)
  refine isOpen_compl_iff.mp (op.mpr fun g ↦ cc_open ?_)
  rw [preimage_compl, compl_compl]
  apply Set.Subsingleton.countable
  rintro x ⟨a, ha⟩ y ⟨b, hb⟩
  by_cases h : a = b
  · subst b
    exact arm_inj _ (ha.symm.trans hb)
  exact (h (prev_inj ((key h ha hb).trans (key (Ne.symm h) hb ha).symm))).elim

/-- Every neighbourhood of the identity contains a closed transversal for the
uncountable family of sides issuing from the predecessor stars. -/
theorem local_obstructions : ¬ LocallyLindelofSpace (Tree A) ∧ ¬ LocallyCCCSpace (Tree A) := by
  apply not_local_of_closed_transversals (vertex 1) side side_open
    (fun _ _ _ ↦ unique_side)
  intro U ho hp
  have hm (a : A) : ∃ z : Option A, arm (prev a) z ∈ U ∧ z ≠ some a := by
    exact meet (op.mp ho (prev a)) (singleton_compl (some a))
      ⟨some a, by simpa [arm, star, prev] using hp⟩ ⟨none, by simp⟩
  choose n hu hn using hm
  refine ⟨_, markers_closed n hn, fun a ↦ ⟨hu a, ?_⟩⟩
  change coord (prev a) (vertex.symm (arm (prev a) (n a))) ≠ some a
  simpa only [arm, Function.comp_apply, Equiv.symm_apply_apply, own] using hn a

end TopologyByExample.LargeBlockTrees
