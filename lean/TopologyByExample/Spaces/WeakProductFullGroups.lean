/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductDirectSum
public import TopologyByExample.Spaces.WeakProductSplitting

/-!
# A group structure when as many indices as possible are active

The product decomposition gives two weak products of groups. On the
binary coordinates use addition modulo two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I G : Type} {L : Set I}

/-- Exclusive disjunction with neutral element false. -/
@[instance_reducible] def binaryGroup : Group Bool where
  mul := Bool.xor
  one := false
  inv := id
  one_mul := by intro x; cases x <;> rfl
  mul_one := by intro x; cases x <;> rfl
  mul_assoc := by intro x y z; cases x <;> cases y <;> cases z <;> rfl
  inv_mul_cancel := by intro x; cases x <;> rfl

variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem Blocks.groupable (d : Blocks L) : AdmitsTopologicalGroupStructure (Mixed G L) := by
  let : Group Bool := binaryGroup
  have : IsTopologicalGroup Bool := inferInstance
  let e := (d.split (G := G)).trans
    ((shift (baseBit L)).prodCongr (shift (fun _ : I × ℕ ↦ (1 : G))))
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mpr
    ⟨inferInstance, inferInstance⟩

theorem full_group [Infinite I] (h : #L = #I) :
    AdmitsTopologicalGroupStructure (Mixed G L) :=
  (blocks h).some.groupable

end Switch

end TopologyByExample.WeakProduct
