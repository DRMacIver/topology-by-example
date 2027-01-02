/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Codes

/-!
# Uniformly Fréchet ideals

We use the selector of §10.3 of Uzcátegui Aylwin, *Ideals on countable
sets: a survey with questions*. On a countable ground set the product
measurable space of the Boolean cube is its Borel space. The selector
condition itself implies equality with the double orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type} {I : Set (Set X)}

/-- The subset represented by a Boolean code. -/
def codeSet (u : X → Bool) : Set X :=
  {x | u x = true}

/-- A measurable map of the entire cube which, off the ideal, selects an
infinite subset in the orthogonal. On countable grounds this is a Borel map. -/
def UniformlyFrechet (I : Set (Set X)) : Prop :=
  ∃ F : (X → Bool) → X → Bool, Measurable F ∧ ∀ u, codeSet u ∉ I →
    codeSet (F u) ⊆ codeSet u ∧ (codeSet (F u)).Infinite ∧ codeSet (F u) ∈ orth I

/-- The existence of a selector already forces the Fréchet ideal property. -/
theorem UniformlyFrechet.bipolar (h : UniformlyFrechet I) : Bipolar I := by
  classical
  obtain ⟨F, _, hf⟩ := h
  refine Subset.antisymm (fun A ha ↦ ?_) (subset_bipolar I)
  by_contra hn
  let u (x : X) := decide (x ∈ A)
  have hu : codeSet u = A := by
    ext x
    exact decide_eq_true_iff
  obtain ⟨hs, hi, hm⟩ := hf u (hu ▸ hn)
  rw [hu] at hs
  exact hi ((ha _ hm).subset (subset_inter hs Subset.rfl))

/-- A measurable map of codes is specified by its measurable membership tests. -/
theorem exists_measurable_code {P : Type} [MeasurableSpace P] {B : P → Set X}
    (hb : ∀ x, Measurable fun u ↦ x ∈ B u) :
    ∃ F : P → X → Bool, Measurable F ∧ ∀ u, codeSet (F u) = B u := by
  classical
  let F (u : P) (x : X) := decide (x ∈ B u)
  have he (u) : codeSet (F u) = B u := by
    ext x
    exact decide_eq_true_iff
  refine ⟨F, Measurable.of_eval fun x ↦ measurable_to_bool ?_, he⟩
  have eq : (fun u ↦ F u x) ⁻¹' {true} = {u | x ∈ B u} := by
    ext u
    change x ∈ codeSet (F u) ↔ x ∈ B u
    rw [he]
  rw [eq]
  exact (hb x).setOf

/-- To build a selector it suffices to give its output as a set, with
measurable membership tests. -/
theorem UniformlyFrechet.of_bits {B : (X → Bool) → Set X}
    (hb : ∀ x, Measurable fun u ↦ x ∈ B u)
    (hs : ∀ u, codeSet u ∉ I → B u ⊆ codeSet u ∧ (B u).Infinite ∧ B u ∈ orth I) :
    UniformlyFrechet I := by
  obtain ⟨F, hf, he⟩ := exists_measurable_code hb
  refine ⟨F, hf, fun u hu ↦ ?_⟩
  rw [he]
  exact hs u hu

/-- The identity selects from every set outside the finite-set ideal. -/
theorem uniformlyFrechet_fin (X : Type) : UniformlyFrechet {A : Set X | A.Finite} :=
  ⟨id, measurable_id, fun _ hu ↦ ⟨Subset.rfl, hu, fun _ ha ↦ Set.Finite.inter_of_right ha _⟩⟩

/-- No correctness obligation arises on the full power set. -/
theorem uniformlyFrechet_univ (X : Type) : UniformlyFrechet (univ : Set (Set X)) :=
  ⟨id, measurable_id, fun _ hu ↦ (hu (mem_univ _)).elim⟩

end TopologyByExample.Alpha.Transversal.Separation
