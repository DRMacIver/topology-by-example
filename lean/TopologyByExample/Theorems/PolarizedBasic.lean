/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Polarized partitions of open ω-covers

The polarized partition relation and a splitting condition on finite blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames SelectionPrinciples

/-- Any finite coloring of two ω-covers admits a rectangle of ω-subcovers
using at most two colors. -/
def Polarized (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ), 2 ≤ k → ∀ U, Legal .omega (X := X) U → ∀ V, Legal .omega V →
    ∀ c : Set X → Set X → Fin k,
      ∃ (A B : Set (Set X)) (a b : Fin k), A ⊆ U ∧ Legal .omega A ∧
        B ⊆ V ∧ Legal .omega B ∧ ∀ u ∈ A, ∀ v ∈ B, c u v = a ∨ c u v = b

/-- A sequence of finite families forming an ω-cover can be split into two
ω-covers without breaking up a block. Repeated members are allowed. -/
def Splits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ M : ℕ → Set (Set X), (∀ n, (M n).Finite) → Legal .omega (⋃ n, M n) →
    ∃ I : Set ℕ, Covers .omega (⋃ n ∈ I, M n) ∧ Covers .omega (⋃ n ∈ Iᶜ, M n)

variable {X : Type*} [TopologicalSpace X] {U V : Set (Set X)}

/-- Translate the finite-set condition between the two presentations of ω-covers. -/
theorem legal_iff : Legal .omega U ↔ U ∈ omegaCovers X := by
  constructor
  · intro h
    have hc : IsCover U :=
      ⟨h.1, fun x ↦ by
        obtain ⟨u, hu, hs⟩ := h.2.2.2 {x} (finite_singleton x)
        exact ⟨u, hu, hs (mem_singleton x)⟩, h.2.2.1 (by intro he; cases he)⟩
    exact ⟨⟨hc, h.2.1⟩, hc, fun s ↦ h.2.2.2 _ s.finite_toSet⟩
  · intro h
    refine ⟨h.1.nonempty, h.1.isOpen, fun _ ↦ h.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using h.2.finite_subset hs.toFinset

/-- For ω-covers, the finite-set condition itself implies nonemptiness. -/
theorem legal_of (ho : ∀ u ∈ U, IsOpen u) (hp : univ ∉ U) (hc : Covers .omega U) :
    Legal .omega U := by
  obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
  exact ⟨⟨u, hu⟩, ho, fun _ ↦ hp, hc⟩

/-- Thin an open ω-cover, checking only the finite-set condition. -/
theorem legal_sub (h : Legal .omega U) (hs : V ⊆ U) (hc : Covers .omega V) :
    Legal .omega V :=
  legal_of (fun _ hv ↦ h.2.1 _ (hs hv)) (fun hv ↦ (legal_iff.mp h).1.not_univ (hs hv)) hc

/-- A countable ω-subcover, retaining openness and properness. -/
theorem countable_sub (h : CountableSubcover .omega X) (hu : Legal .omega U) :
    ∃ V ⊆ U, V.Countable ∧ Legal .omega V := by
  obtain ⟨V, hs, hv, hc⟩ := h.out _ hu
  exact ⟨V, hs, hv, legal_sub hu hs hc⟩

/-- The finite-set condition survives deletion of finitely many members. -/
theorem avoid (hu : Legal .omega U) {F : Set X} (hf : F.Finite) (hv : V.Finite) :
    ∃ u ∈ U \ V, F ⊆ u := by
  simpa only [hf.coe_toFinset] using
    (legal_iff.mp hu).2.finite_subset_avoid hf.toFinset hv

/-- Finite selections for every sequence suffice, with no uniformity hypothesis. -/
theorem omega_menger_of (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal .omega (U n)) →
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ (V n).Finite) ∧ Covers .omega (⋃ n, V n)) :
    Wins .omega .fin .sequence X := by
  choose! V hv using h
  refine ⟨V, fun U W n he ↦ ?_, hv⟩
  exact congrArg (fun Z ↦ V Z n) (funext fun i ↦ he i trivial)

end TopologyByExample.PolarizedCovers
