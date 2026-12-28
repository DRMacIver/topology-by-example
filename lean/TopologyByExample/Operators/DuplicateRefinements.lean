/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedRefinements
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.UncountableDuplicate

/-!
# Lifting refinements to two kinds of duplicates

A retraction with isolated complement works for both versions,
irrespective of how many isolated copies are added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace AlexandroffDuplicate

private theorem outside_inner (z : AlexandroffDuplicate X) (h : z ∉ range inner) :
    IsOpen ({z} : Set (AlexandroffDuplicate X)) := by
  induction z using AlexandroffDuplicate.induction with
  | inner x => exact (h (mem_range_self x)).elim
  | outer x => exact isOpen_singleton_outer x

/-- Alexandroff duplicates preserve hereditary paracompactness. -/
theorem hereditaryParacompact (h : HereditarilyParacompactSpace X) :
    HereditarilyParacompactSpace (AlexandroffDuplicate X) :=
  HereditarilyParacompactSpace.of_isolated_retract innerEmbedding continuous_fst
    fst_inner outside_inner h

/-- Alexandroff duplicates preserve and reflect monotone normality. -/
theorem monotoneNormal_iff :
    MonotonicallyNormalSpace (AlexandroffDuplicate X) ↔ MonotonicallyNormalSpace X := by
  refine ⟨fun _ ↦ monotoneNormal_of_embedding innerEmbedding, fun h ↦ ?_⟩
  have : T1Space (AlexandroffDuplicate X) := t1Space_iff.mpr inferInstance
  exact MonotonicallyNormalSpace.of_isolated_retract innerEmbedding continuous_fst
    fst_inner outside_inner h

end AlexandroffDuplicate

namespace UncountableDuplicate

private theorem outside_root (z : Space X) (h : z ∉ range root) :
    IsOpen ({z} : Set (Space X)) := by
  obtain ⟨d, rfl⟩ := (cases_point z).resolve_left
    (by rintro ⟨x, rfl⟩; exact h (mem_range_self _))
  exact (clopen_leaf d).2

/-- A duplicate with uncountable fibres preserves and reflects hereditary paracompactness. -/
theorem hereditaryParacompact_iff :
    HereditarilyParacompactSpace (Space X) ↔ HereditarilyParacompactSpace X :=
  ⟨HereditarilyParacompactSpace.of_embedding embedding.isEmbedding,
    HereditarilyParacompactSpace.of_isolated_retract embedding.isEmbedding continuous_proj
      (fun _ ↦ rfl) outside_root⟩

/-- A duplicate with uncountable fibres preserves and reflects monotone normality. -/
theorem monotoneNormal_iff :
    MonotonicallyNormalSpace (Space X) ↔ MonotonicallyNormalSpace X := by
  refine ⟨fun _ ↦ monotoneNormal_of_embedding embedding.isEmbedding, fun h ↦ ?_⟩
  exact MonotonicallyNormalSpace.of_isolated_retract embedding.isEmbedding continuous_proj
    (fun _ ↦ rfl) outside_root h

end UncountableDuplicate

end TopologyByExample
