/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondBlocks

/-!
# Countable lists of finite active supports

The countable stages admit cofinal sequences of finite supports. We
will also use the finite subsets of a given set of columns as an index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The finite subsets of an indicated set of tags. -/
abbrev Fins {A : Type} (E : Set A) := { d : Finset A // (↑d : Set A) ⊆ E }

theorem fins_countable {A : Type} {E : Set A} (h : E.Countable) : Countable (Fins E) := by
  classical
  have : Countable E := h.to_subtype
  refine Injective.countable (f := fun d : Fins E ↦ d.val.subtype (· ∈ E)) ?_
  intro a b he
  dsimp only at he
  apply Subtype.ext
  ext x
  constructor
  · intro hx
    have hx' : (⟨x,a.property hx⟩ : E) ∈ a.val.subtype (· ∈ E) := Finset.mem_subtype.mpr hx
    rw [he] at hx'
    exact Finset.mem_subtype.mp hx'
  · intro hx
    have hx' : (⟨x,b.property hx⟩ : E) ∈ b.val.subtype (· ∈ E) := Finset.mem_subtype.mpr hx
    rw [← he] at hx'
    exact Finset.mem_subtype.mp hx'

theorem fins_enum {A : Type} {E : Set A} (h : E.Countable) :
    ∃ e : ℕ → Fins E, Surjective e := by
  have : Countable (Fins E) := fins_countable h
  have : Nonempty (Fins E) := ⟨⟨∅,by simp⟩⟩
  exact exists_surjective_nat _

theorem exhaust {E : Set R} (h : E.Countable) :
    ∃ a : ℕ → Finset R, Monotone a ∧ (∀ i, ↑(a i) ⊆ E) ∧
      ∀ d : Finset R, ↑d ⊆ E → ∃ i, d ⊆ a i := by
  classical
  obtain ⟨e,he⟩ := fins_enum h
  let a (i : ℕ) := (Finset.range (i+1)).biUnion fun j ↦ (e j).val
  refine ⟨a,?_,?_,?_⟩
  · intro i j h
    exact Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.range_mono (Nat.succ_le_succ h))
  · intro i r hr
    obtain ⟨j,_,hj⟩ := Finset.mem_biUnion.mp hr
    exact (e j).property hj
  · intro d hd
    obtain ⟨i,hi⟩ := he ⟨d,hd⟩
    refine ⟨i,fun r hr ↦ Finset.mem_biUnion.mpr ⟨i,Finset.mem_range.mpr (Nat.lt_succ_self i),?_⟩⟩
    rwa [hi]

end TopologyByExample.Alpha.DiamondGroup
