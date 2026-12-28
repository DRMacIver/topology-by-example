/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NovakPartition.Matching

/-!
# Filling the remaining two-point orbits

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NovakPartition

open Set Filter Topology
open NovakAccumulation NovakInvolution NovakSpace Cardinals.Standard

/-- On unassigned pairs use parity to distinguish the two partners. -/
def evenSide (p : Ultrafilter ℕ) : Prop := {n : ℕ | n % 2 = 0} ∈ p

theorem evenSide_extension (p : Ultrafilter ℕ) : evenSide (extension p) ↔ ¬evenSide p := by
  let E := {n : ℕ | n % 2 = 0}
  have h : swap ⁻¹' E = Eᶜ := Set.ext fun n ↦ swap_even n
  change swap ⁻¹' E ∈ p ↔ E ∉ p
  rw [h, Ultrafilter.compl_mem_iff_notMem]

/-- Complete a partial choice on the nonprincipal orbits. -/
def complete (R : Set (Ultrafilter ℕ)) : Set (Ultrafilter ℕ) :=
  R ∪ {p | p ∉ principals ∧ extension p ∉ R ∧ evenSide p}

variable {R : Set (Ultrafilter ℕ)}

theorem complete_free (h : Disjoint R principals) :
    ∀ p ∈ complete R, p ∉ principals := by
  rintro p (hp | hp)
  · exact disjoint_left.mp h hp
  · exact hp.1

theorem complete_disjoint (h : Disjoint R (extension '' R)) :
    ∀ p ∈ complete R, ∀ q ∈ complete R, p ≠ extension q := by
  rintro _ hp q hq rfl
  rcases hp with hp | ⟨-, hn, he⟩ <;> rcases hq with hq | ⟨-, hs, ht⟩
  · exact disjoint_left.mp h hp ⟨q, hq, rfl⟩
  · exact hs hp
  · exact hn ((extension_involutive q).symm ▸ hq)
  · exact (evenSide_extension q).mp he ht

theorem complete_union (h : Disjoint R principals) :
    complete R ∪ extension '' complete R = principalsᶜ := by
  ext p
  constructor
  · rintro (hp | ⟨q, hq, rfl⟩)
    · exact complete_free h p hp
    · exact extension_notMem_principals (complete_free h q hq)
  intro hp
  by_cases h₁ : p ∈ complete R
  · exact Or.inl h₁
  refine Or.inr ⟨extension p, ?_, extension_involutive p⟩
  by_cases h₂ : extension p ∈ R
  · exact Or.inl h₂
  exact Or.inr ⟨extension_notMem_principals hp, by
    rw [extension_involutive]
    exact fun he ↦ h₁ (Or.inl he),
    (evenSide_extension p).mpr fun he ↦ h₁ (Or.inr ⟨hp, h₂, he⟩)⟩

end TopologyByExample.NovakPartition
