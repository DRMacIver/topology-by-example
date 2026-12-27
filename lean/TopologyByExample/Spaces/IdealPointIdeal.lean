/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Order

/-!
# Ideals of countable subsets as spaces of characteristic functions

Lindelöfness in the binary cube reduces a family of finite avoidance
tests to countably many coordinates. This observation will permit
simultaneous changes of the target space and the number of factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

/-- An ideal on a discrete set containing every singleton, with all its
members countable. We allow the whole set to belong to the ideal. -/
structure System (D : Type) where
  /-- The members of the ideal. -/
  Small : Set D → Prop
  /-- The empty set belongs to the ideal. -/
  empty : Small ∅
  /-- Each point can be omitted. -/
  single : ∀ d, Small {d}
  /-- Passing to a subset preserves membership. -/
  mono : ∀ {A B}, A ⊆ B → Small B → Small A
  /-- The union of two members belongs to the ideal. -/
  union : ∀ {A B}, Small A → Small B → Small (A ∪ B)
  /-- The ideal consists of countable sets. -/
  countable : ∀ {A}, Small A → A.Countable

namespace System

variable {D : Type} (I : System D)

/-- Give the ideal the topology inherited from the binary cube. -/
def bits : Set (D → Bool) := {x | I.Small {d | x d = true}}

/-- Each member of the ideal can be recovered from a point of the cube subspace. -/
theorem realize {A : Set D} (ha : I.Small A) :
    ∃ x ∈ I.bits, {d | x d = true} = A := by
  classical
  have he : {d | decide (d ∈ A) = true} = A := by ext; simp
  refine ⟨fun d ↦ decide (d ∈ A), ?_, he⟩
  change I.Small {d | decide (d ∈ A) = true}
  rwa [he]

private theorem isOpen_avoid {F : Set D} (hf : F.Finite) :
    IsOpen {x : D → Bool | Disjoint F {d | x d = true}} := by
  have he : {x : D → Bool | Disjoint F {d | x d = true}} =
      ⋂ d ∈ F, {x : D → Bool | x d ≠ true} := by
    ext x
    simp [disjoint_left]
  rw [he]
  exact hf.isOpen_biInter fun d _ ↦
    (isOpen_discrete {b : Bool | b ≠ true}).preimage (continuous_apply (A := fun _ : D ↦ Bool) d)

/-- For each family of finite sets, choose a countable set of coordinates.
If some finite set misses these coordinates, those finite sets that lie
entirely inside still suffice to miss each member of the ideal in turn. -/
theorem avoidance (hl : LindelofSpace I.bits) (F : Set (Set D))
    (hf : ∀ T ∈ F, T.Finite) :
    ∃ C : Set D, C.Countable ∧
      ∀ T ∈ F, Disjoint T C → ∀ A, I.Small A → ∃ S ∈ F, S ⊆ C ∧ Disjoint S A := by
  by_cases h : ∀ A, I.Small A → ∃ T ∈ F, Disjoint T A
  · let U (t : F) := {x : D → Bool | Disjoint t.val {d | x d = true}}
    have hc : I.bits ⊆ ⋃ t, U t := by
      intro x hx
      obtain ⟨T, ht, hd⟩ := h _ hx
      exact mem_iUnion.mpr ⟨⟨T, ht⟩, hd⟩
    have hb := isLindelof_iff_lindelofSpace.mpr hl
    obtain ⟨G, hg, hu⟩ := hb.elim_countable_subcover U
      (fun t ↦ isOpen_avoid (hf _ t.property)) hc
    refine ⟨_, hg.biUnion fun t _ ↦ (hf _ t.property).countable, fun _ _ _ A ha ↦ ?_⟩
    obtain ⟨x, hx, he⟩ := I.realize ha
    obtain ⟨t, ht, hd⟩ := mem_iUnion₂.mp (hu hx)
    exact ⟨_, t.property, fun _ h ↦ mem_biUnion ht h, he ▸ hd⟩
  push Not at h
  obtain ⟨A, ha, h⟩ := h
  exact ⟨A, I.countable ha, fun T ht hd ↦ (h T ht hd).elim⟩

end System

end TopologyByExample.IdealPoint
