/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Sums

/-!
# Families generated from the finite-set ideals

We use the closure operations of Guevara and Uzcátegui, *Fréchet Borel
ideals with Borel orthogonal*, §§2–3. We allow any countable ground type,
including a finite one. Bipolarity and separation are proved together.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Transversal.Separation

universe u

/-- The least class containing finite-set ideals on countable sets and
closed under orthogonals, countable direct sums and bijections. -/
inductive Generated : {X : Type u} → Set (Set X) → Prop where
  /-- The finite-set ideal. -/
  | fin (X : Type u) [Countable X] : Generated {A : Set X | A.Finite}
  /-- Take the finite-intersection orthogonal. -/
  | dual {X : Type u} {I : Set (Set X)} (h : Generated I) : Generated (orth I)
  /-- Form the sum on a countable disjoint union. -/
  | sum {ι : Type} [Countable ι] {X : ι → Type u} {I : ∀ i, Set (Set (X i))}
      (h : ∀ i, Generated (I i)) : Generated (directSum I)
  /-- Change the ground set along any bijection. -/
  | iso {X Y : Type u} {I : Set (Set X)} (e : Y ≃ X) (h : Generated I) :
      Generated (transport e I)

variable {X : Type*} {I : Set (Set X)}

/-- Every generated ideal is bipolar and countably separated from its orthogonal. -/
theorem Generated.bipolar_and_separated (h : Generated I) :
    Bipolar I ∧ CountablySeparated I (orth I) := by
  induction h with
  | fin X => exact ⟨bipolar_fin X, separated_fin _⟩
  | @dual X J _ ih =>
    refine ⟨bipolar_orth _, ?_⟩
    rw [show orth (orth J) = J from ih.1]
    exact ih.2.symm
  | sum _ ih =>
    exact ⟨bipolar_directSum fun i ↦ (ih i).1,
      separated_directSum (fun i ↦ (ih i).1) fun i ↦ (ih i).2⟩
  | @iso X Y J e _ ih =>
    constructor
    · unfold Bipolar
      rw [orth_transport, orth_transport, show orth (orth J) = J from ih.1]
    rw [orth_transport]
    exact ih.2.transport e

/-- Every generated ideal is bipolar. -/
theorem Generated.bipolar (h : Generated I) : Bipolar I :=
  h.bipolar_and_separated.1

/-- Every generated ideal has countably many separators from its orthogonal. -/
theorem Generated.separated (h : Generated I) : CountablySeparated I (orth I) :=
  h.bipolar_and_separated.2

/-- For a bipolar family the same sufficient condition can be tested on either side. -/
theorem Bipolar.separated (h : Bipolar I) (hg : Generated I ∨ Generated (orth I)) :
    CountablySeparated I (orth I) := by
  rcases hg with hg | hg
  · exact hg.separated
  have hs := hg.separated.symm
  rwa [show orth (orth I) = I from h] at hs

end TopologyByExample.Alpha.Transversal.Separation
