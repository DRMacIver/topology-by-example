/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgam
public import Mathlib.Topology.Bases

/-!
# Nonseparability of an uncountable metric amalgam

When every piece has a point outside the common complete core, its bulk is
a nonempty open set. Distinct bulks are disjoint, so separability forces the
index family to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.MetricAmalgam

variable {ι K : Type*} {E : ι → Type*}
variable [Nonempty ι] [Nonempty K] [MetricSpace K] [∀ i, MetricSpace (E i)]
variable (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i))

/-- A noncore point in an original piece gives a nonempty bulk in the amalgam. -/
theorem bulk_nonempty (i : ι) (h : ∃ x : E i, x ∉ range (e i)) :
    (range (ofPiece e he i) \ range (core e he)).Nonempty := by
  obtain ⟨x, hx⟩ := h
  refine ⟨ofPiece e he i x, mem_range_self x, ?_⟩
  rintro ⟨k, hk⟩
  rw [core_eq_ofPiece e he i k] at hk
  exact hx ⟨k, (isometry_ofPiece e he i).injective hk⟩

variable [CompleteSpace K]

/-- The open bulks of distinct pieces are disjoint. -/
theorem pairwise_disjoint_bulk : Pairwise (fun i j ↦ Disjoint
    (range (ofPiece e he i) \ range (core e he))
    (range (ofPiece e he j) \ range (core e he))) := by
  intro i j hij
  apply disjoint_left.mpr
  rintro p ⟨⟨x, hx⟩, hp⟩ ⟨⟨y, hy⟩, _⟩
  exact hp (hx ▸ ofPiece_eq_of_ne_mem_core e he hij (hx.trans hy.symm))

/-- A separable amalgam with nonempty bulks has only countably many pieces. -/
theorem countable_index_of_separable [SeparableSpace (Space e he)]
    (hbulk : ∀ i, ∃ x : E i, x ∉ range (e i)) : Countable ι :=
  (pairwise_disjoint_bulk e he).countable_of_isOpen_disjoint (isOpen_bulk e he)
    (fun i ↦ bulk_nonempty e he i (hbulk i))

/-- Uncountably many nonempty bulks force the amalgam to be nonseparable. -/
theorem not_separableSpace (hι : ¬Countable ι)
    (hbulk : ∀ i, ∃ x : E i, x ∉ range (e i)) : ¬SeparableSpace (Space e he) := by
  intro h
  exact hι (countable_index_of_separable e he hbulk)

end TopologyByExample.MetricAmalgam
