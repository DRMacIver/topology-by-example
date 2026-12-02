/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorAvoidance
public import Mathlib.Topology.Compactness.SigmaCompact

/-!
# Bounding-scale spaces are not sigma compact

Concentration on the countable finite-support core forces every compact
subset of the scale space to be countable. Since its cardinality is b, the
space cannot be sigma compact. It also contains no nonempty perfect subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact subset of the bounding-scale space is countable. -/
theorem countable_compact_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {K : Set (ℕ → Bool)} (hK : IsCompact K)
    (hKA : K ⊆ withFiniteSupport f) : K.Countable :=
  countable_compact_of_concentrated (concentrated_withFiniteSupport f hf hi hu)
    countable_finiteSupport boundingNumber_le_continuum hK hKA

/-- The uncountable scale space is not sigma compact. -/
theorem not_sigmaCompactSpace_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) : ¬SigmaCompactSpace (withFiniteSupport f) := by
  intro h
  obtain ⟨K, hK, hcover⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr h
  have hc : (withFiniteSupport f).Countable := by
    rw [← hcover]
    exact Set.countable_iUnion fun n ↦ countable_compact_scale f hf hi hu (hK n)
      (hcover ▸ subset_iUnion K n)
  have hle := le_aleph0_iff_set_countable.mpr hc
  rw [cardinal_withFiniteSupport f hf hi] at hle
  exact not_le_of_gt aleph0_lt_boundingNumber hle

attribute [local instance] PiNat.metricSpace in
/-- The scale space contains no nonempty perfect subset of Cantor space. -/
theorem no_perfect_subset_scale (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) {P : Set (ℕ → Bool)} (hP : Perfect P)
    (hPA : P ⊆ withFiniteSupport f) : P = ∅ := by
  by_contra hp
  obtain ⟨e, heP, _, hei⟩ := hP.exists_nat_bool_injection (Set.ne_empty_iff_nonempty.mp hp)
  have hc := countable_compact_scale f hf hi hu hP.isClosed.isCompact hPA
  have hpre : e ⁻¹' P = Set.univ := Set.eq_univ_of_forall
    (fun x : ℕ → Bool ↦ heP (mem_range_self x))
  have hcount := hc.preimage hei
  rw [hpre, countable_univ_iff] at hcount
  exact not_countable_cantor hcount

end TopologyByExample.ScaleSets
