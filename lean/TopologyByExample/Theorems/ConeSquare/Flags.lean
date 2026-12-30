/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Metrizable.Uniformity

/-!
# Cubical cones on order complexes

We use vectors with coordinates in the unit interval whose nonzero
coordinates are indexed by a chain. The origin is the cone point.
Restricting the allowed vertices to a subset gives the corresponding
closed subcone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

variable {α : Type*} [PartialOrder α]

/-- Vectors supported on a chain in the specified set of vertices. -/
def flags (s : Set α) : Set (α → I) :=
  {x | (∀ i, x i ≠ 0 → i ∈ s) ∧ ∀ i j, x i ≠ 0 → x j ≠ 0 → i ≤ j ∨ j ≤ i}

/-- The cubical cone over the whole order complex. -/
abbrev OrderCone (α : Type*) [PartialOrder α] := ↥(flags (univ : Set α))

namespace flags

variable {s : Set α}

omit [PartialOrder α] in
/-- Restricting the support to a set of vertices is a closed condition. -/
theorem closed_support (s : Set α) :
    IsClosed {x : α → I | ∀ i, x i ≠ 0 → i ∈ s} := by
  simp only [ofPred_forall]
  apply isClosed_iInter
  intro i
  by_cases h : i ∈ s
  · simp only [h, implies_true, ofPred_true, isClosed_univ]
  · simp only [h, imp_false, ne_eq, not_not]
    exact isClosed_eq (continuous_apply _) continuous_const

/-- Every subcone is closed in the ambient product. -/
theorem closed (s : Set α) : IsClosed (flags s) := by
  have hc : IsClosed {x : α → I | ∀ i j, x i ≠ 0 → x j ≠ 0 → i ≤ j ∨ j ≤ i} := by
    simp only [ofPred_forall]
    refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_
    by_cases h : i ≤ j ∨ j ≤ i
    · simp only [h, implies_true, ofPred_true, isClosed_univ]
    · have he : {x : α → I | x i ≠ 0 → x j ≠ 0 → i ≤ j ∨ j ≤ i} =
          {x | x i = 0} ∪ {x | x j = 0} := by
        ext x
        simp only [h, mem_ofPred_eq, mem_union, imp_false, ne_eq, not_not, imp_iff_not_or]
      rw [he]
      exact (isClosed_eq (continuous_apply _) continuous_const).union
        (isClosed_eq (continuous_apply _) continuous_const)
  exact (closed_support s).inter hc

/-- Every cubical cone is compact. -/
instance compact (s : Set α) : CompactSpace (flags s) :=
  isCompact_iff_compactSpace.mp (closed s).isCompact

/-- The common origin of the cubes. -/
def origin (s : Set α) : flags s :=
  ⟨fun _ ↦ 0, fun _ h ↦ (h rfl).elim, fun _ _ h ↦ (h rfl).elim⟩

/-- Zeroing a vertex outside the support does not change the vector. -/
theorem off {a : α} (x : flags s) (ha : a ∉ s) : x.val a = 0 :=
  by_contra fun h ↦ ha (x.property.1 _ h)

/-- With no allowed vertices only the origin remains. -/
instance empty : Unique (flags (∅ : Set α)) where
  default := origin ∅
  uniq x := Subtype.ext (funext fun i ↦ off x (notMem_empty i))

/-- A permitted vertex is comparable with every nonzero coordinate on
its attaching subcone. -/
def link (a : α) (s : Set α) : Set (flags s) :=
  {x | ∀ i, x.val i ≠ 0 → a ≤ i ∨ i ≤ a}

/-- The attaching subcone is closed. -/
theorem link_closed (a : α) (s : Set α) : IsClosed (link a s) :=
  (closed_support {i | a ≤ i ∨ i ≤ a}).preimage continuous_subtypeVal

/-- The attaching subcone is itself the cone on the suborder of
comparable vertices. -/
def linkHomeomorph (a : α) (s : Set α) : link a s ≃ₜ flags (s ∩ {i | a ≤ i ∨ i ≤ a}) where
  toFun x := ⟨x.val.val, fun i hi ↦ ⟨x.val.property.1 i hi, x.property i hi⟩,
    x.val.property.2⟩
  invFun x := ⟨⟨x.val, fun i hi ↦ (x.property.1 i hi).1, x.property.2⟩,
    fun i hi ↦ (x.property.1 i hi).2⟩
  left_inv _ := rfl
  right_inv _ := rfl

end flags

end TopologyByExample.ConeSquare
