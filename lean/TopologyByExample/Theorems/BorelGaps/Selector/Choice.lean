/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Selector.Basic
import Mathlib.Order.WellFounded

/-!
# Measurable changes of coordinates and least choices

Fix a ranking by distinct natural numbers. Being first among all
successful tests can be checked by countably many Borel conditions.
This also works when there are no successful tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y : Type} {I : Set (Set X)}

/-- Precomposition restricts or relabels coordinates measurably. -/
theorem measurable_code_precomp (g : Y → X) : Measurable fun u : X → Bool ↦ u ∘ g :=
  Measurable.of_eval fun _ ↦ measurable_pi_apply _

/-- A bijection transports the selector by permuting input and output bits. -/
theorem UniformlyFrechet.transport (h : UniformlyFrechet I) (e : Y ≃ X) :
    UniformlyFrechet (transport e I) := by
  obtain ⟨F, hf, hs⟩ := h
  refine ⟨fun u ↦ F (u ∘ e.symm) ∘ e,
    (measurable_code_precomp e).comp (hf.comp (measurable_code_precomp e.symm)), ?_⟩
  intro u hu
  have he : e '' codeSet u = codeSet (u ∘ e.symm) := e.image_eq_preimage_symm _
  obtain ⟨ha, hi, hm⟩ := hs (u ∘ e.symm) (he ▸ (show e '' codeSet u ∉ I from hu))
  let A := codeSet (F (u ∘ e.symm))
  change e ⁻¹' A ⊆ codeSet u ∧ (e ⁻¹' A).Infinite ∧ e ⁻¹' A ∈ orth (Separation.transport e I)
  have ht : e '' (e ⁻¹' A) = A := image_preimage_eq _ e.surjective
  rw [orth_transport]
  refine ⟨?_, .of_image e (by rwa [ht]), ?_⟩
  · rw [← he] at ha
    exact (image_subset_image_iff e.injective).mp (ht.subset.trans ha)
  change e '' (e ⁻¹' A) ∈ orth I
  rwa [ht]

/-- A measurable family of subsets of a countable set has a measurable
choice of at most one point, with a point chosen whenever possible. -/
theorem exists_measurable_first [Countable X] {P : Type} [MeasurableSpace P]
    {s : P → Set X} (hs : ∀ x, Measurable fun u ↦ x ∈ s u) :
    ∃ t : P → Set X, (∀ x, Measurable fun u ↦ x ∈ t u) ∧
      ∀ u, t u ⊆ s u ∧ (t u).Subsingleton ∧ ((s u).Nonempty → (t u).Nonempty) := by
  obtain ⟨r, hr⟩ := exists_injective_nat X
  let t (u : P) := {x ∈ s u | ∀ y ∈ s u, r x ≤ r y}
  refine ⟨t, fun x ↦ (hs x).and (.forall fun y ↦ (hs y).imp measurable_const),
    fun u ↦ ⟨fun _ hx ↦ hx.1, ?_, ?_⟩⟩
  · intro x hx y hy
    exact hr (le_antisymm (hx.2 y hy.1) (hy.2 x hx.1))
  intro h
  exact ⟨argminOn r (s u) h, argminOn_mem r _ h, fun _ hy ↦ argminOn_le r (s u) hy⟩

end TopologyByExample.Alpha.Transversal.Separation
