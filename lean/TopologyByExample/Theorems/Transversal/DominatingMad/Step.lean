/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Extend
public import TopologyByExample.Theorems.Transversal.Sparse.Step
import all TopologyByExample.Spaces.LeafBundle013

/-!
# One stage of the construction under the dominating number bound

A request on a set adds a generator if needed. A request on an array
records disjoint cells and adds no generator. The empty set stands in
for a generator when none needs to be added.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open TopologyByExample.Alpha.Matrix
open CardinalCharacteristics
open Cardinal hiding univ
open Sparse (Request Step generators)

variable {I : Type}

/-- The initial grid rows and all generators chosen so far. -/
def family (f : I → Step) := range (generators f)

/-- The new member is almost disjoint from its predecessors and preserves
earlier obstructions. An array can be treated immediately if every old
member meets each sufficiently late row in a finite set. -/
def Works (old : I → Step) (d : Request) (z : Step) : Prop :=
  (∀ B ∈ family old, (z.member ∩ B).Finite) ∧
  Preserves (family old) (fun i ↦ (old i).cells) z.member ∧
  match d with
  | .inl Y => Y.Infinite → (∀ B ∈ family old, (Y ∩ B).Finite) → (Y ∩ z.member).Infinite
  | .inr s => (∀ n, (s n).Infinite) →
      (∀ B ∈ family old, ∀ᶠ n in atTop, (s n ∩ B).Finite) →
      z.member = ∅ ∧ (∀ n, z.cells n ⊆ s n ∧ (z.cells n).Infinite) ∧
      Protected (family old) z.cells

private def record (A : Set D) : Step :=
  ⟨A, fun _ ↦ ∅, fun _ _ _ ↦ disjoint_empty _,
    Sparse.few_of_disjoint (Eventually.of_forall fun _ ↦ empty_disjoint _)⟩

/-- Meet one request in the presence of fewer than 𝔡 predecessors. -/
theorem choose_step (hi : #I < dominatingNumber) (old : I → Step) (d : Request) :
    ∃ z, Works old d z := by
  have hd := aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber
  have hf : #(family old) < dominatingNumber := by
    refine mk_range_le.trans_lt ?_
    simp only [mk_sum, lift_id, mk_nat]
    exact add_lt_of_lt hd.le hd hi
  have he : ∀ B ∈ family old, (∅ ∩ B : Set D).Finite :=
    fun _ _ ↦ finite_empty.inter_of_left _
  have hp := preserves_empty (family old) (fun i ↦ (old i).cells)
  cases d with
  | inl Y =>
    by_cases h : Y.Infinite ∧ ∀ B ∈ family old, (Y ∩ B).Finite
    · obtain ⟨Z, hs, hz, hw⟩ := extend hi hf (fun i ↦ (old i).cells)
        (fun i ↦ (old i).disjoint) h.1 h.2
      exact ⟨record Z, fun B hb ↦ (h.2 B hb).subset (inter_subset_inter hs Subset.rfl), hw,
        fun _ _ ↦ hz.mono (subset_inter hs Subset.rfl)⟩
    exact ⟨record ∅, he, hp, fun hy h' ↦ (h ⟨hy, h'⟩).elim⟩
  | inr s =>
    by_cases h : (∀ n, (s n).Infinite) ∧
        ∀ B ∈ family old, ∀ᶠ n in atTop, (s n ∩ B).Finite
    · obtain ⟨t, ht, hs, hc⟩ := thin hf h.1 h.2
      exact ⟨⟨∅, t, ht, Sparse.few_of_disjoint (Eventually.of_forall fun _ ↦ disjoint_empty _)⟩,
        he, hp, fun _ _ ↦ ⟨rfl, hs, hc⟩⟩
    exact ⟨record ∅, he, hp, fun hs h' ↦ (h ⟨hs, h'⟩).elim⟩

end TopologyByExample.Alpha.Transversal.DominatingMad
