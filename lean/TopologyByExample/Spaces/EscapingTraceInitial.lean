/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceEntry
public import Mathlib.Data.Finset.Max

/-!
# Passing to a union of initial segments

Finite tests have a largest index, and the witness to meeting a
designated infinite set remains available in subsequent segments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces

variable {X I : Type} [Nonempty X] {B : I → Set X} {A F S : I → Set ℕ}
  {p : I → Ultrafilter X} {D : Set I}

theorem Aligned.empty : Aligned B A F p ∅ ∅ := by
  refine ⟨Represents.empty.models, ?_, ?_, ?_⟩
  · intro T ht _ L hl _ x m
    exact ⟨m, le_rfl, fun _ hi ↦ (ht hi).elim, fun _ hi ↦ (hl hi).elim⟩
  · exact fun _ hi ↦ hi.elim
  exact fun _ hi ↦ hi.elim

variable [LinearOrder I]

theorem aligned_initial (h : ∀ i ∈ D, Aligned B A F p (Iic i) (Iic i)) :
    Aligned B A F p D D := by
  have aux (T : Set I) (hs : T ⊆ D) (ht : T.Finite) : Aligned B A F p T T := by
    rcases T.eq_empty_or_nonempty with rfl | hn
    · exact Aligned.empty
    have hn' := ht.toFinset_nonempty.mpr hn
    have hi := ht.mem_toFinset.mp (ht.toFinset.max'_mem hn')
    have he : T ⊆ Iic (ht.toFinset.max' hn') :=
      fun j hj ↦ ht.toFinset.le_max' j (ht.mem_toFinset.mpr hj)
    exact (h _ (hs hi)).mono he he
  have pair (i) (hi : i ∈ D) (j) (hj : j ∈ D) : Aligned B A F p {i, j} {i, j} :=
    aux _ (insert_subset hi (singleton_subset_iff.mpr hj)) (finite_singleton j |>.insert i)
  refine ⟨fun T ht ht' ↦ (aux T ht ht').models T Subset.rfl ht', ?_, ?_, ?_⟩
  · intro T ht ht' L hl hl'
    exact (aux (T ∪ L) (union_subset ht hl) (ht'.union hl')).repeats
      T subset_union_left ht' L subset_union_right hl'
  · exact fun i hi j hj ↦ (pair i hi j hj).almost i (by simp) j (by simp)
  exact fun i hi j hj ↦ (pair i hi j hj).decides i (by simp) j (by simp)

theorem full_initial {u : I → Entry X} (hd : ∀ i ∈ D, Iic i ⊆ D)
    (h : ∀ i ∈ D, Full B S u (Iic i)) : Full B S u D := by
  refine ⟨aligned_initial fun i hi ↦ (h i hi).1, fun i hi hs ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := (h i hi).2 i le_rfl hs
  exact ⟨j, hd i hi hj, hj'⟩

end TopologyByExample.EscapingTraces
