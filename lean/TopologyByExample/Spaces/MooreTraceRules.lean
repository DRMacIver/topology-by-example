/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTracePatterns

/-!
# Relations between integer traces

Nonempty sets have infinite traces. Inclusion, disjointness
and finite coverings transfer outside a finite set of integers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Filter

variable {X I : Type} {B : I → Set X} {A : I → Set ℕ}

namespace Represents

variable (h : Represents B A univ)
include h

theorem infinite (i : I) (hi : (B i).Nonempty) (m : ℕ) :
    ∃ n ≥ m, n ∈ A i := by
  obtain ⟨x, hx⟩ := hi
  obtain ⟨n, hn, ht⟩ := h.repeats {i} (subset_univ _) (finite_singleton _) x m
  exact ⟨n, hn, (ht i rfl).mpr hx⟩

theorem inclusion {i j : I} (hij : B i ⊆ B j) :
    ∀ᶠ n in atTop, n ∈ A i → n ∈ A j := by
  filter_upwards [h.models {i, j} (subset_univ _) ((finite_singleton j).insert i)] with n hn
  obtain ⟨x, hx⟩ := hn
  exact fun hi ↦ (hx j (Or.inr rfl)).mpr (hij ((hx i (Or.inl rfl)).mp hi))

theorem apart {i j : I} (hij : Disjoint (B i) (B j)) :
    ∀ᶠ n in atTop, n ∈ A i → n ∉ A j := by
  filter_upwards [h.models {i, j} (subset_univ _) ((finite_singleton j).insert i)] with n hn
  obtain ⟨x, hx⟩ := hn
  exact fun hi hj ↦ disjoint_left.mp hij ((hx i (Or.inl rfl)).mp hi)
    ((hx j (Or.inr rfl)).mp hj)

theorem finite_cover {T : Set I} (ht : T.Finite) (i : I) (hs : B i ⊆ ⋃ j ∈ T, B j) :
    ∀ᶠ n in atTop, n ∈ A i → ∃ j ∈ T, n ∈ A j := by
  filter_upwards [h.models (insert i T) (subset_univ _) (ht.insert i)] with n hn
  obtain ⟨x, hx⟩ := hn
  intro hi
  obtain ⟨j, hj, hp⟩ := mem_iUnion₂.mp (hs ((hx i (Or.inl rfl)).mp hi))
  exact ⟨j, hj, (hx j (Or.inr hj)).mpr hp⟩

theorem exhaustion {T : Set I} (ht : T.Finite) (hs : (⋃ j ∈ T, B j) = univ) :
    ∀ᶠ n in atTop, ∃ j ∈ T, n ∈ A j := by
  filter_upwards [h.models T (subset_univ _) ht] with n hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨j, hj, hp⟩ := mem_iUnion₂.mp (show x ∈ ⋃ j ∈ T, B j by rw [hs]; exact mem_univ x)
  exact ⟨j, hj, (hx j hj).mpr hp⟩

end Represents

/-- A family of traces preserving disjointness and finite covers
modulo finite sets, infinite on every nonempty member. -/
structure Traces (B : I → Set X) (A : I → Set ℕ) : Prop where
  /-- A nonempty member has arbitrarily late representatives. -/
  infinite : ∀ i, (B i).Nonempty → ∀ m, ∃ n ≥ m, n ∈ A i
  /-- Traces of disjoint sets have only finitely many points in common. -/
  apart : ∀ {i j}, Disjoint (B i) (B j) → ∀ᶠ n in atTop, n ∈ A i → n ∉ A j
  /-- Finite covers of a member still cover its trace modulo a finite set. -/
  finite_cover : ∀ {T : Set I}, T.Finite → ∀ i, B i ⊆ ⋃ j ∈ T, B j →
    ∀ᶠ n in atTop, n ∈ A i → ∃ j ∈ T, n ∈ A j

theorem Represents.traces (h : Represents B A univ) : Traces B A :=
  ⟨h.infinite, h.apart, h.finite_cover⟩

theorem Traces.inclusion (h : Traces B A) {i j : I} (hij : B i ⊆ B j) :
    ∀ᶠ n in atTop, n ∈ A i → n ∈ A j := by
  have hs : B i ⊆ ⋃ a ∈ ({j} : Set I), B a := by simpa using hij
  filter_upwards [h.finite_cover (finite_singleton j) i hs] with n hn
  intro hi
  obtain ⟨_, rfl, hj⟩ := hn hi
  exact hj

end TopologyByExample.MooreTraces
