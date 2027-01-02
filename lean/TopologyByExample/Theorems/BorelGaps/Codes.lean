/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# Analytic sets of characteristic functions

A nonempty family is analytic in the cube exactly when it is
parametrised by Baire space with clopen tests for membership.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory

variable {X : Type*}

/-- Codes in the cube with the given ground set as the coordinate type. -/
def incidence (I : Set (Set X)) : Set (X → Bool) :=
  {u | {x | u x = true} ∈ I}

/-- For a nonempty analytic family, choose a continuous parametrisation
in a form that lets us use ordinary sets throughout the tree arguments. -/
theorem presented_of_analytic {I : Set (Set X)} (hn : I.Nonempty)
    (ha : AnalyticSet (incidence I)) :
    ∃ f : (ℕ → ℕ) → Set X, range f = I ∧ ∀ x : X, IsClopen {p | x ∈ f p} := by
  classical
  have hc (A : Set X) : {x | decide (x ∈ A) = true} = A := by ext; simp
  obtain ⟨A, ha'⟩ := hn
  have hn' : (incidence I).Nonempty :=
    ⟨fun x ↦ decide (x ∈ A), show {x | decide (x ∈ A) = true} ∈ I from (hc A).symm ▸ ha'⟩
  obtain ⟨P, t, hp, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  have : Nonempty P := range_nonempty_iff_nonempty.mp (he.symm ▸ hn')
  obtain ⟨v, hv, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective P
  refine ⟨fun p ↦ {x | g (v p) x = true}, ?_, fun x ↦ ?_⟩
  · ext B
    constructor
    · rintro ⟨p, rfl⟩
      exact show g (v p) ∈ incidence I from he ▸ mem_range_self _
    have h : (fun x ↦ decide (x ∈ B)) ∈ incidence I ↔ B ∈ I := by
      exact iff_of_eq (congrArg (· ∈ I) (hc B))
    intro hb
    obtain ⟨q, hq⟩ := he.symm.subset (h.mpr hb)
    obtain ⟨p, rfl⟩ := hs q
    exact ⟨p, show {x | g (v p) x = true} = B by rw [hq, hc]⟩
  have h := (continuous_apply x).comp (hg.comp hv)
  exact ⟨(isClosed_discrete {true}).preimage h, (isOpen_discrete {true}).preimage h⟩

/-- Clopen coordinate tests suffice for analyticity. -/
theorem analytic_of_presented {I : Set (Set X)}
    (ha : ∃ f : (ℕ → ℕ) → Set X, range f = I ∧ ∀ x : X, IsClopen {p | x ∈ f p}) :
    AnalyticSet (incidence I) := by
  classical
  obtain ⟨f, rfl, hf⟩ := ha
  let g (p : ℕ → ℕ) (x : X) := decide (x ∈ f p)
  have hg : Continuous g := by
    apply continuous_pi
    intro x
    rw [continuous_bool_rng true]
    simpa [g, Set.preimage, Set.ext_iff] using hf x
  have he : range g = incidence (range f) := by
    ext u
    constructor
    · rintro ⟨p, rfl⟩
      exact ⟨p, by ext; simp [g]⟩
    rintro ⟨p, hp⟩
    exact ⟨p, by funext x; simp [g, hp]⟩
  exact he ▸ analyticSet_range_of_polishSpace hg

end TopologyByExample.Alpha.Transversal.Separation
