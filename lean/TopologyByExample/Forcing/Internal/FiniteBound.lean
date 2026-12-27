/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega

/-!
# Finite sets of ordinals

A finite subset of a limit ordinal is bounded in it. In particular a finite set of natural numbers
is bounded.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Finite subsets of a limit ordinal are bounded. -/
theorem exists_bound_finite {δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h0 : ∅ ∈ δ)
    (hl : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) {T : Set ZFSet.{u}} (hT : T.Finite) (hTδ : ∀ y ∈ T, y ∈ δ) :
    ∃ ξ ∈ δ, ∀ y ∈ T, y ∈ ξ := by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact ⟨∅, h0, by simp⟩
  | @insert y T _ _ ih =>
    obtain ⟨ξ, hξ, h⟩ := ih fun y hy ↦ hTδ y (.inr hy)
    obtain ⟨β, hβ, hyβ⟩ := hl y (hTδ y (.inl rfl))
    rcases (hδ.mem hξ).mem_trichotomous (hδ.mem hβ) with h' | h' | h'
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦
        (hδ.mem hβ).isTransitive.mem_trans (h z hz) h'⟩
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦ h' ▸ h z hz⟩
    · exact ⟨ξ, hξ, fun z hz ↦ hz.elim (fun h ↦ h ▸
        (hδ.mem hξ).isTransitive.mem_trans hyβ h') (h z)⟩

/-- A finite set of natural numbers is bounded. -/
theorem exists_omega_bound_finite {T : Set ZFSet.{u}} (hT : T.Finite)
    (h : ∀ x ∈ T, x ∈ ZFSet.omega) : ∃ m ∈ ZFSet.omega, ∀ x ∈ T, x ∈ m :=
  exists_bound_finite isOrdinal_omega ZFSet.omega_zero
    (fun _ hγ ↦ ⟨_, ZFSet.omega_succ hγ, ZFSet.mem_insert _ _⟩) hT h

end TopologyByExample.Forcing
