/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Writing
public import TopologyByExample.Theorems.AlphaReplacement.Sums
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The compact sum of all codes of a space

Use one compactified Ψ-space per almost disjoint family that occurs
as a code at a point of a countably infinite subspace. Regardless
of the original universe this sum is small. Every countable matrix
in an infinite space fits into one of these subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Replacement

open Companion CompactSum

/-- The possible component indices form a set independent of the input space. -/
abbrev Family := {A : Set (Set ℕ) // IsAlmostDisjointFamily A}

/-- The component for one family. -/
abbrev Piece (a : Family) := OnePoint (PsiSpace a.val)

/-- Each component is Hausdorff. -/
theorem hausdorff (a : Family) : T2Space (Piece a) := by
  have := PsiSpace.t2Space a.property.finite_inter
  infer_instance

/-- The compact sum for an arbitrary selection of indices. -/
abbrev Model (V : Set Family) := SumSpace (fun a : V ↦ Piece a.val)

/-- Select precisely the codes occurring in the space. -/
def codes (X : Type*) [TopologicalSpace X] : Set Family :=
  {a | ∃ (E : Set X) (p : E), Nonempty (Code p a.val)}

variable {X : Type*} [TopologicalSpace X] {V : Set Family}

/-- The compact sum is Hausdorff. -/
theorem t2 (V : Set Family) : T2Space (Model V) := by
  have : ∀ a : V, T2Space (Piece a.val) := fun a ↦ hausdorff _
  infer_instance

/-- Read every chosen point on any given countable support. -/
theorem cover [Infinite X] (x : X) (D : Set X) (hd : D.Countable) :
    ∃ (E : Set X) (p : E) (a : codes X), D ⊆ E ∧ p.val = x ∧ Nonempty (Code p a.val.val) := by
  let b := Infinite.natEmbedding X
  let E := insert x (D ∪ range b)
  let p : E := ⟨x, mem_insert _ _⟩
  have : Countable E := (hd.union (countable_range b)).insert _
  have : Infinite E := ((infinite_range_of_injective b.injective).mono
    (show range b ⊆ E from subset_union_right.trans (subset_insert _ _))).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ E) := nonempty_equiv_of_countable
  obtain ⟨A, ha, he⟩ := Psi.encode p e
  have hh : Nonempty (Code p A) := ⟨⟨e, ha, he⟩⟩
  exact ⟨E, p, ⟨⟨A, ha⟩, E, p, hh⟩, subset_union_left.trans (subset_insert _ _), rfl, hh⟩

/-- The forward sequence comparison uses just one component per support. -/
theorem into_model (X : Type*) [TopologicalSpace X] [Infinite X] :
    Simulates X (Model (codes X)) := by
  intro x D hd
  obtain ⟨E, p, a, hs, rfl, ⟨c⟩⟩ := cover x D hd
  exact (SimulatesOn.of_code hs c).embed
    (embedding (K := fun a : codes X ↦ Piece a.val) a).isEmbedding

/-- Every component has a comparison back to the original space. -/
theorem from_model (x : X) : Simulates (Model (codes X)) (X × (ℕ → Bool)) := by
  have : ∀ a : codes X, T2Space (Piece a.val) := fun a ↦ hausdorff _
  apply CompactSum.back x
  intro a
  obtain ⟨E, p, ⟨c⟩⟩ := a.property
  exact c.back_embed IsEmbedding.subtypeVal

/-- Each α-property holds globally exactly when it holds on all components. -/
theorem model_profile (X : Type*) [TopologicalSpace X] [Infinite X] (k : Kind) :
    Space k (Model (codes X)) ↔ Space k X := by
  have : ∀ a : codes X, T2Space (Piece a.val) := fun a ↦ hausdorff _
  rw [CompactSum.space_iff]
  constructor
  · intro h
    constructor
    intro x s hs hd
    obtain ⟨E, p, a, hm, rfl, ⟨c⟩⟩ := cover x _ (countable_iUnion fun n ↦ (hs n).1)
    have hh := (c.profile k).mp (h a)
    exact hh.on_subset IsEmbedding.subtypeVal rfl
      (D := ⋃ n, s n) (fun y hy ↦ ⟨⟨y, hm hy⟩, rfl⟩) s hs (fun n ↦ subset_iUnion s n) hd
  intro h a
  obtain ⟨E, p, ⟨c⟩⟩ := a.property
  exact (c.profile k).mpr ((show Space k E from of_embedding IsEmbedding.subtypeVal).out p)

end TopologyByExample.Alpha.Replacement
