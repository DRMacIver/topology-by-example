/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointDescent

/-!
# Disjoint ordinal tags with empty support

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

open Cardinal hiding univ

/-- Give every row its own supply of labels with empty support. -/
structure Tags where
  /-- The tag for a row and a position. -/
  tag : OmegaOne × ℕ → Index
  /-- The pair can be recovered from the tag. -/
  inj : Injective tag
  /-- The codes are all zero. -/
  empty : ∀ p, supp (tag p).val = ∅

theorem tags : Nonempty Tags := by
  obtain ⟨e⟩ : Nonempty (OmegaOne × ℕ ≃ OmegaOne) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq (aleph0_le_mk _)]
  have mk (p : OmegaOne × ℕ) :
      ∃ d : Index, rank d.val = e p ∧ supp d.val = ∅ := by
    refine admit_at (countable_empty) (by simp) ?_
    exact fun _ _ ↦ ⟨∅, finite_empty, fun _ h _ ↦ h⟩
  choose q hr he using mk
  refine ⟨q, fun i j h ↦ e.injective ?_, he⟩
  exact (hr i).symm.trans ((congrArg (fun d : Index ↦ rank d.val) h).trans (hr j))

namespace Tags

variable (T : Tags)

/-- The first n+1 tags in the row. -/
def segment (a : OmegaOne) (n : ℕ) : Set Label :=
  (fun i ↦ (T.tag (a, i)).val) '' Iic n

theorem finite_segment (a n) : (T.segment a n).Finite := (finite_Iic n).image _

theorem missing (a : OmegaOne) (b : Index) :
    ∃ i : ℕ, (T.tag (a, i)).val ∉ supp b.val := by
  by_contra! h
  let g (i : ℕ) := T.tag (a, i)
  have hi : Injective g := fun _ _ he ↦ congrArg Prod.snd (T.inj he)
  have hs : family.Small (range g) :=
    ⟨b.val, b.property, by rintro _ ⟨i, rfl⟩; exact h i⟩
  apply infinite_range_of_injective hi
  refine (orthogonal_fibre ∅ _ hs).subset fun d hd ↦ ⟨?_, hd⟩
  obtain ⟨i, rfl⟩ := hd
  exact T.empty _

theorem outside (G : Grid) (p a n) : (T.tag p).val ∉ G.dataSet a n := by
  rintro ⟨f, k, _, he⟩
  have h := T.empty p
  rw [he, G.node_supp] at h
  exact (show (G.key n '' stripOf f (Iio k)).Nonempty from
    ⟨_, mem_image_of_mem _ (mem_insert _ _)⟩).ne_empty h

end Tags

end Ranked.Tree

end TopologyByExample.IdealPoint
