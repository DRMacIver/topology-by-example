/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
import Mathlib.Data.Set.Finite.Lattice

/-!
# The orthogonal of a direct sum

A member of the orthogonal meets only finitely many columns.
Picking one point of each occupied column proves this even when
the index set is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type*} {X : ι → Type*} {I : ∀ i, Set (Set (X i))}

/-- In a direct sum the restriction to each column belongs to its own family. -/
def directSum (I : ∀ i, Set (Set (X i))) : Set (Set (Σ i, X i)) :=
  {A | ∀ i, Sigma.mk i ⁻¹' A ∈ I i}

private theorem column_injective (i : ι) : Injective (Sigma.mk i : X i → Σ j, X j) :=
  fun _ _ h ↦ eq_of_heq (Sigma.mk.inj h).2

/-- A set from one component belongs to the direct sum when the other
components contain the empty set. -/
theorem column_mem (hi : ∀ i, Bipolar (I i)) {i : ι} {A : Set (X i)} (ha : A ∈ I i) :
    Sigma.mk i '' A ∈ directSum I := by
  intro j
  by_cases he : j = i
  · subst j
    rwa [preimage_image_eq _ (column_injective i)]
  apply (hi j).finite_mem
  refine finite_empty.subset ?_
  rintro _ ⟨_, _, h⟩
  exact (he (congrArg Sigma.fst h.symm)).elim

/-- An orthogonal set from one column belongs to the orthogonal of the sum. -/
theorem column_mem_orth {i : ι} {B : Set (X i)} (hb : B ∈ orth (I i)) :
    Sigma.mk i '' B ∈ orth (directSum I) := by
  intro A ha
  rw [← image_inter_preimage]
  exact (hb _ (ha i)).image _

/-- Members of the orthogonal of the sum have finite support. -/
theorem finite_support (hi : ∀ i, Bipolar (I i)) {B : Set (Σ i, X i)}
    (hb : B ∈ orth (directSum I)) : (Sigma.fst '' B).Finite := by
  let K := Sigma.fst '' B
  choose f hf he using fun i : K ↦ show ∃ z ∈ B, z.fst = i.val from i.property
  have ha : range f ∈ directSum I := by
    intro i
    apply (hi i).finite_mem
    apply Set.Subsingleton.finite
    rintro x ⟨a, ha⟩ y ⟨b, hb⟩
    have h : a = b := Subtype.ext ((he a).symm.trans
      ((congrArg Sigma.fst ha).trans ((congrArg Sigma.fst hb).symm.trans (he b))))
    subst b
    exact eq_of_heq (Sigma.mk.inj (ha.symm.trans hb)).2
  exact ((hb _ ha).image Sigma.fst).subset fun i him ↦
    ⟨f ⟨i, him⟩, ⟨hf _, mem_range_self _⟩, he _⟩

/-- The orthogonal consists exactly of the finitely supported sets with
each column in the corresponding orthogonal. -/
theorem mem_orth_directSum_iff (hi : ∀ i, Bipolar (I i)) {B : Set (Σ i, X i)} :
    B ∈ orth (directSum I) ↔ (Sigma.fst '' B).Finite ∧
      ∀ i, Sigma.mk i ⁻¹' B ∈ orth (I i) := by
  constructor
  · refine fun hb ↦ ⟨finite_support hi hb, fun i A ha ↦ ?_⟩
    apply (finite_image_iff (column_injective i).injOn).mp
    rw [image_preimage_inter]
    exact hb _ (column_mem hi ha)
  rintro ⟨hf, hb⟩ A ha
  refine (hf.biUnion fun i _ ↦ (hb i _ (ha i)).image (Sigma.mk i)).subset ?_
  rintro ⟨i, x⟩ hx
  exact mem_iUnion₂.mpr ⟨i, mem_image_of_mem Sigma.fst hx.1, x, hx, rfl⟩

/-- Testing on a single column at a time proves bipolarity of the sum. -/
theorem bipolar_directSum (hi : ∀ i, Bipolar (I i)) : Bipolar (directSum I) := by
  refine Subset.antisymm (fun A ha i ↦ ?_) (subset_bipolar _)
  rw [← show orth (orth (I i)) = I i from hi i]
  intro B hb
  apply (finite_image_iff (column_injective i).injOn).mp
  rw [image_preimage_inter]
  exact ha _ (column_mem_orth hb)

end TopologyByExample.Alpha.Transversal.Separation
