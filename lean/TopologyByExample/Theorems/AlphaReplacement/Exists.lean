/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Families
public import TopologyByExample.Theorems.AlphaReplacement.Pi

/-!
# The compact replacement theorem

If the original space has a nontrivial convergent sequence, use
the compact sum of its codes. Otherwise the discrete two-point
space is sufficient. For non-indiscrete spaces this dichotomy gives
replacements valid at every exponent and with every external partner.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.Replacement

open Companion CompactSum

variable {X : Type*} [TopologicalSpace X]

/-- Sets, as opposed to sequences with repetitions, can be written
injectively into a component. -/
theorem sequence_model (h : HasNontrivialConvergentSequence X) :
    HasNontrivialConvergentSequence (Model (codes X)) := by
  obtain ⟨a, x, hi, ht⟩ := h.out
  have : Infinite X := Infinite.of_injective a hi
  obtain ⟨E, p, j, hs, rfl, ⟨c⟩⟩ := cover x _ (countable_range a)
  let b (n : ℕ) : E := ⟨a n, hs (mem_range_self n)⟩
  have hb : Tendsto b atTop (𝓝 p) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ht
  have hw := (c.write_iff _).mpr (converges_range_of_tendsto hb)
  have hi' : Injective (c.write ∘ b) :=
    c.leftInverse.injective.comp fun _ _ he ↦ hi (congrArg Subtype.val he)
  have ht' := converges_iff_injections.mp hw _ hi' fun n ↦ mem_image_of_mem _ (mem_range_self n)
  have he := embedding (K := fun a : codes X ↦ Piece a.val) j
  exact ⟨incl j ∘ c.write ∘ b, incl j (c.write p), he.injective.comp hi',
    he.continuous.continuousAt.tendsto.comp ht'⟩

/-- The sum of all codes gives the comparison whenever there is a sequence. -/
theorem of_sequence (h : HasNontrivialConvergentSequence X) : Replacement X (Model (codes X)) := by
  obtain ⟨a, x, hi, _⟩ := h.out
  have : Infinite X := Infinite.of_injective a hi
  exact ⟨into_model X, from_model x, model_profile X .half, iff_of_true (sequence_model h) h⟩

/-- If there are no injective convergent sequences, a discrete bit works. -/
theorem of_no_sequence [Nonempty X] (h : ¬HasNontrivialConvergentSequence X) :
    Replacement X Bool := by
  refine ⟨Simulates.of_no_sequence h, fun _ _ _ ↦ SimulatesOn.of_first (Classical.arbitrary X)
    (by infer_instance), iff_of_true (one_half firstCountable) (one_half (Alpha.of_no_sequence h)),
    iff_of_false ?_ h⟩
  rintro ⟨a, _, ha, _⟩
  have := Finite.of_injective a ha
  exact _root_.not_finite ℕ

/-- Every nonempty space has a compact Hausdorff replacement, usable
in arbitrary products in the non-indiscrete case. -/
theorem exists_compact (X : Type*) [TopologicalSpace X] [Nonempty X] :
    ∃ (K : Type) (_ : TopologicalSpace K), Nontrivial K ∧ CompactSpace K ∧ T2Space K ∧
      Replacement X K := by
  by_cases h : HasNontrivialConvergentSequence X
  · obtain ⟨a, _, hi, _⟩ := (sequence_model h).out
    exact ⟨Model (codes X), inferInstance, ⟨a 0, a 1, hi.ne Nat.zero_ne_one⟩, inferInstance,
      t2 _, of_sequence h⟩
  exact ⟨Bool, inferInstance, inferInstance, inferInstance, inferInstance, of_no_sequence h⟩

end TopologyByExample.Alpha.Replacement
