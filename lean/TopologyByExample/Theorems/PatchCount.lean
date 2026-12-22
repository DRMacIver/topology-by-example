/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import TopologyByExample.Theorems.PairCover
public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.ThreeTips
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Cardinalities of extensions of configuration spaces

A countable subset is empty or the range of a sequence. Thus adjoining one
point for each countable subset preserves the upper bound of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

variable {X E : Type}

private theorem sequence_bound (hX : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, mk_nat, lift_aleph0]
  exact (power_le_power_right hX).trans_eq continuum_power_aleph0

private theorem option_bound (hX : #X ≤ 𝔠) : #(Option X) ≤ 𝔠 := by
  rw [mk_option]
  exact add_le_of_le aleph0_le_continuum hX (one_le_aleph0.trans aleph0_le_continuum)

private theorem sum_bound (hX : #X ≤ 𝔠) (hE : #E ≤ 𝔠) : #(X ⊕ E) ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le aleph0_le_continuum hX hE

/-- There are at most continuum many ordered pairs of distinct points of the Hilbert cube. -/
theorem HilbertPairs.total_cardinality : #HilbertPairs.Total ≤ 𝔠 := by
  have hc : #HilbertPairs.Cube ≤ 𝔠 := sequence_bound mk_unitInterval.le
  refine (mk_subtype_le _).trans ?_
  rw [mk_prod, lift_id]
  exact mul_le_of_le aleph0_le_continuum hc hc

/-- The same bound holds for unordered pairs. -/
theorem HilbertPairs.cardinality : #HilbertPairs.Space ≤ 𝔠 :=
  mk_quotient_le.trans HilbertPairs.total_cardinality

/-- The number of indices for the added points is bounded by the continuum. -/
theorem Anchor.index_cardinality (hX : #X ≤ 𝔠) : #(Anchor.Index X) ≤ 𝔠 := by
  let F : Option (ℕ → X) → Anchor.Index X
    | none => ⟨∅, Set.countable_empty⟩
    | some f => ⟨Set.range f, Set.countable_range f⟩
  suffices Function.Surjective F from
    (mk_le_of_surjective this).trans (option_bound (sequence_bound hX))
  rintro ⟨D, hD⟩
  rcases D.eq_empty_or_nonempty with rfl | h
  · exact ⟨none, rfl⟩
  · obtain ⟨f, rfl⟩ := hD.exists_eq_range h
    exact ⟨some f, rfl⟩

/-- The anchored extension preserves cardinality at most the continuum. -/
theorem Anchor.cardinality (o : X) (hX : #X ≤ 𝔠) : #(Anchor.Space o) ≤ 𝔠 :=
  sum_bound hX (Anchor.index_cardinality hX)

/-- Adding three points preserves cardinality at most the continuum. -/
theorem ThreeTips.cardinality (f : X → ℝ) (hX : #X ≤ 𝔠) : #(ThreeTips.Space f) ≤ 𝔠 :=
  sum_bound hX (mk_le_aleph0.trans aleph0_le_continuum)

/-- The patch cone has at most continuum many points if both input spaces do. -/
theorem PatchCone.cardinality [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))
    (hX : #X ≤ 𝔠) (hE : #E ≤ 𝔠) : #(PatchCone.Space f) ≤ 𝔠 :=
  option_bound (sum_bound hX hE)

end TopologyByExample
