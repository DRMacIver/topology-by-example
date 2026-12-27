/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin023
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Data.Finset.Preimage

/-!
# Keisler goodness of ultrafilters

Goodness on an index set gives refinements by finite intersections.
It passes to smaller index sets and yields a multiplicative refinement
including the empty argument, even for nonmonotone requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {X I J : Type}

/-- A Keisler refinement for each family indexed by finite subsets of `I`.
This is goodness at the successor of the cardinality of `I`. -/
def Good (p : Ultrafilter X) (I : Type) : Prop :=
  ∀ B : Finset I → Set X, (∀ s, B s ∈ p) →
    ∃ D : I → Set X, (∀ a, D a ∈ p) ∧
      ∀ s : Finset I, s.Nonempty → finiteIntersection D s ⊆ B s

variable {p : Ultrafilter X}

theorem finiteIntersection_map (e : I ↪ J) (D : J → Set X) (s : Finset I) :
    finiteIntersection (D ∘ e) s ⊆ finiteIntersection D (s.map e) := by
  intro x hx
  apply mem_iInter₂.mpr
  intro b hb
  obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hb
  exact mem_iInter₂.mp hx a ha

/-- Goodness passes to any smaller family of indices. -/
theorem Good.of_embedding (h : Good p J) (e : I ↪ J) : Good p I := by
  intro B hb
  obtain ⟨D, hd, he⟩ := h (fun s ↦ B (s.preimage e e.injective.injOn)) fun _ ↦ hb _
  refine ⟨D ∘ e, fun a ↦ hd _, fun s hs ↦ (finiteIntersection_map e D s).trans ?_⟩
  simpa only [Finset.preimage_map] using he (s.map e) hs.map

/-- The multiplicative formulation of Keisler goodness. -/
theorem Good.multiplicative [DecidableEq I] (h : Good p I)
    (B : Finset I → Set X) (hb : ∀ s, B s ∈ p) :
    ∃ V : Finset I → Set X, (∀ s, V s ∈ p) ∧ (∀ s, V s ⊆ B s) ∧
      ∀ s t, V (s ∪ t) = V s ∩ V t := by
  obtain ⟨D, hd, he⟩ := h B hb
  refine ⟨fun s ↦ B ∅ ∩ finiteIntersection D s, fun s ↦ ?_, fun s ↦ ?_, fun s t ↦ ?_⟩
  · exact inter_mem (f := (p : Filter X)) (hb ∅) ((biInter_finset_mem s).mpr fun i _ ↦ hd i)
  · rcases s.eq_empty_or_nonempty with rfl | hs
    · exact inter_subset_left
    · exact inter_subset_right.trans (he _ hs)
  · ext x
    constructor
    · rintro ⟨hx, hm⟩
      exact ⟨⟨hx, mem_iInter₂.mpr fun a ha ↦ mem_iInter₂.mp hm _ (Finset.mem_union_left _ ha)⟩,
        ⟨hx, mem_iInter₂.mpr fun a ha ↦ mem_iInter₂.mp hm _ (Finset.mem_union_right _ ha)⟩⟩
    · rintro ⟨⟨hx, hs⟩, _, ht⟩
      refine ⟨hx, mem_iInter₂.mpr fun a ha ↦ ?_⟩
      exact (Finset.mem_union.mp ha).elim (mem_iInter₂.mp hs _) (mem_iInter₂.mp ht _)

end TopologyByExample.WeakPPoints
