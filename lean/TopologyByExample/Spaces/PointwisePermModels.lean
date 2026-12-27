/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDense

/-!
# Three support bounds on a symmetric group

The finitary subgroup, the countably supported subgroup and the full
permutation group are examples of the same family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

variable (I : Type) [Infinite I]

/-- The finitary permutation group. -/
def finitary : Data where
  I := I
  infinite := inferInstance
  perms :=
    { carrier := {f | (moved f).Finite}
      one_mem' := by change (moved _).Finite; simp
      mul_mem' := fun {f g} (hf : (moved f).Finite) (hg : (moved g).Finite) ↦
        (hf.union hg).subset (moved_mul f g)
      inv_mem' := fun {f} (hf : (moved f).Finite) ↦ by
        change (moved f⁻¹).Finite
        rwa [moved_inv] }
  contains := fun _ h ↦ h

/-- The group of countably supported permutations. -/
def restricted : Data where
  I := I
  infinite := inferInstance
  perms :=
    { carrier := {f | (moved f).Countable}
      one_mem' := by change (moved _).Countable; simp
      mul_mem' := fun {f g} (hf : (moved f).Countable) (hg : (moved g).Countable) ↦
        (hf.union hg).mono (moved_mul f g)
      inv_mem' := fun {f} (hf : (moved f).Countable) ↦ by
        change (moved f⁻¹).Countable
        rwa [moved_inv] }
  contains := fun _ h ↦ h.countable

/-- The full symmetric group. -/
def symmetric : Data where
  I := I
  infinite := inferInstance
  perms := ⊤
  contains := fun _ _ ↦ Subgroup.mem_top _

theorem finitary_case : (finitary I).Finitary := fun g ↦
  (show (finitary I).perms from g).property

theorem restricted_case : (restricted I).Supported := fun g ↦
  (show (restricted I).perms from g).property

theorem restricted_contains : (restricted I).ContainsCountable := fun _ h ↦ h

theorem symmetric_case : (symmetric I).Full := fun f ↦ Subgroup.mem_top f

theorem Data.supported_of_countable {d : Data} (h : Countable d.I) :
    d.Supported := fun _ ↦ to_countable _

end TopologyByExample.PointwisePerm
