/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoOrder
public import TopologyByExample.Theorems.TorontoTypes
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.RightOrderTopologies

/-!
# The five countably infinite Toronto spaces

Separate the T₁ case, the failure of T₀ and the two orientations of the
specialisation order in the remaining case.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X]

/-- A countably infinite Toronto space is discrete, indiscrete, cofinite, or is
the natural numbers with the upper-set or the lower-set topology. -/
theorem countable_iff [Countable X] [Infinite X] :
    TorontoSpace X ↔ DiscreteTopology X ∨ IndiscreteTopology X ∨ HasCofiniteTopology X ∨
      Nonempty (X ≃ₜ WithUpper ℕ) ∨ Nonempty (X ≃ₜ WithUpper ℕᵒᵈ) := by
  constructor
  · intro h
    by_cases hd : DiscreteTopology X
    · exact .inl hd
    by_cases h₀ : T0Space X
    · by_cases h₁ : T1Space X
      · exact .inr (.inr (.inl (cofinite_of_countable hd)))
      exact .inr (.inr (.inr (TorontoOrder.countable h₁)))
    exact .inr (.inl (indiscrete_of_not_t0 h₀ (not_finite_iff_infinite.mpr inferInstance)))
  · rintro (h | h | h | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩)
    · exact of_discrete
    · exact of_indiscrete
    · exact HasCofiniteTopology.toronto
    · exact (invariant e).mpr RightOrderTopologies.nat_toronto
    · exact (invariant e).mpr RightOrderTopologies.reverseNat_toronto

variable [Countable X]

/-- The countably infinite discrete model. -/
theorem discrete_model [DiscreteTopology X] (hi : ¬Finite X) : Nonempty (X ≃ₜ ℕ) := by
  have := not_finite_iff_infinite.mp hi
  obtain ⟨e⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

/-- The countably infinite indiscrete model. -/
theorem indiscrete_model [IndiscreteTopology X] (hi : ¬Finite X) :
    Nonempty (X ≃ₜ WithTopology ℕ ⊤) := by
  have := not_finite_iff_infinite.mp hi
  obtain ⟨e⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨⟨e.trans (WithTopology.equiv ℕ ⊤).symm,
    continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩⟩

/-- The countably infinite cofinite model. -/
theorem cofinite_model [HasCofiniteTopology X] (hi : ¬Finite X) :
    Nonempty (X ≃ₜ _root_.CofiniteTopology ℕ) := by
  have := not_finite_iff_infinite.mp hi
  obtain ⟨e⟩ : Nonempty (X ≃ ℕ) := nonempty_equiv_of_countable
  have := HasCofiniteTopology.canonical (A := ℕ)
  exact ⟨HasCofiniteTopology.homeomorph (e.trans _root_.CofiniteTopology.of)⟩

variable [TorontoSpace X]

/-- Classification by homeomorphism to five explicit countable spaces. -/
theorem models (hi : ¬Finite X) :
    Nonempty (X ≃ₜ ℕ) ∨ Nonempty (X ≃ₜ WithTopology ℕ ⊤) ∨
      Nonempty (X ≃ₜ _root_.CofiniteTopology ℕ) ∨
      Nonempty (X ≃ₜ WithUpper ℕ) ∨ Nonempty (X ≃ₜ WithUpper ℕᵒᵈ) := by
  have := not_finite_iff_infinite.mp hi
  rcases countable_iff.mp (inferInstance : TorontoSpace X) with hd | hu | hc | ho
  · exact .inl (discrete_model hi)
  · exact .inr (.inl (indiscrete_model hi))
  · exact .inr (.inr (.inl (cofinite_model hi)))
  exact .inr (.inr (.inr ho))

variable [T0Space X]

/-- The two countable orders in the non-T₁ case. -/
theorem orders (ht : ¬T1Space X) (hi : ¬Finite X) :
    Nonempty (X ≃ₜ WithUpper ℕ) ∨ Nonempty (X ≃ₜ WithUpper ℕᵒᵈ) := by
  have := not_finite_iff_infinite.mp hi
  exact TorontoOrder.countable ht

/-- The topology of tails is the compact order model. -/
theorem tails [CompactSpace X] (ht : ¬T1Space X) (hi : ¬Finite X) :
    Nonempty (X ≃ₜ WithUpper ℕ) := by
  rcases orders ht hi with he | he
  · exact he
  obtain ⟨e⟩ := he
  rcases IsUpper.compactSpace_iff.mp e.compactSpace with h | ⟨a, ha⟩
  · exact (not_isEmpty_of_nonempty _ h).elim
  obtain ⟨b, hb⟩ := exists_lt (WithUpper.ofUpper a)
  exact (hb.not_ge (ha (WithUpper.toUpper b))).elim

/-- The topology of initial segments is the noncompact order model. -/
theorem segments (ht : ¬T1Space X) (hn : ¬CompactSpace X) :
    Nonempty (X ≃ₜ WithUpper ℕᵒᵈ) := by
  rcases orders ht (fun h ↦ hn inferInstance) with he | he
  · obtain ⟨e⟩ := he
    have : CompactSpace (WithUpper ℕ) := RightOrderTopologies.compactSpace ⟨⊥, isBot_bot⟩
    exact (hn e.symm.compactSpace).elim
  exact he

end TopologyByExample.TorontoSpace
