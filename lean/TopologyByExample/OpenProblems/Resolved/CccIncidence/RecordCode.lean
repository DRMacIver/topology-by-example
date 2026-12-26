/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Records
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sentence

/-!
# A uniform formula for the space records

We replace quantifiers over external values by the domain and range
bounds in the stated function conditions. This makes the records
uniform across all transitive models of the iteration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open StageChoice TreePoset

/-- Use a uniform formula as a formula over one model. -/
theorem definable_of_uniform {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → Prop} (hp : Uniform P) : DefinablePred V (P V) := by
  obtain ⟨φ, h⟩ := hp
  refine ⟨φ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex, show interleave ρ (fun _ ↦ ∅) ∘ (fun i ↦ 2 * i) = ρ from
    funext (interleave_even _ _)]
  exact (h V ρ hρ).symm

namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- Selection with explicit bounds on all function values. -/
def Selects (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, IsLimitOrdinal δ → ∀ A ∈ powersetIn V δ,
    (∀ ε ∈ δ, ∃ β ∈ A, ε ∈ β) → ∀ f ∈ V, ZFSet.IsFunc A (aleph1In V) f → Escapes V δ A f →
    ∃ B ∈ powersetIn V δ, (∀ ε ∈ δ, ∃ β ∈ B, ε ∈ β) ∧ B ⊆ A ∧
    ∃ w ∈ aleph1In V, ∃ c ∈ V, ZFSet.IsFunc B D c ∧
      (∀ β ∈ B, ∀ x ∈ aleph1In V, ZFSet.pair β x ∈ f → ∀ U ∈ D, ZFSet.pair β U ∈ c → x ∈ U) ∧
      ∀ U ∈ D, w ∈ U → ∃ ε ∈ δ, ∀ β ∈ B, ε ∈ β → ∀ W ∈ D, ZFSet.pair β W ∈ c → W ⊆ U

/-- The extra bounds follow from the stated function conditions. -/
theorem selects_iff : Selects V D ↔ Selection V D := by
  constructor
  · intro h δ hd hl A ha f hf hff he
    obtain ⟨ha', ht⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨B, hb, hb', hs, w, hw, c, hc, hcf, hi, hu⟩ := h _ hd hl _ ha' ht _ hf hff he
    refine ⟨B, ZFSet.mem_sep.mpr ⟨hb, hb'⟩, hs, w, hw, c, hc, hcf, ?_, ?_⟩
    · exact fun _ h _ hx _ hy ↦ hi _ h _ (ZFSet.pair_mem_prod.mp (hff.1 hx)).2 hx _
        (ZFSet.pair_mem_prod.mp (hcf.1 hy)).2 hy
    intro U hU hwU
    obtain ⟨ε, hε, ht⟩ := hu _ hU hwU
    exact ⟨_, hε, fun _ hβ h _ hW ↦ ht _ hβ h _ (ZFSet.pair_mem_prod.mp (hcf.1 hW)).2 hW⟩
  intro h δ hd hl A ha ht f hf hff he
  obtain ⟨B, hb, hs, w, hw, c, hc, hcf, hi, hu⟩ := h _ hd hl _
    (ZFSet.mem_sep.mpr ⟨ha, ht⟩) _ hf hff he
  obtain ⟨hb, hb'⟩ := ZFSet.mem_sep.mp hb
  refine ⟨B, hb, hb', hs, w, hw, c, hc, hcf, fun _ h _ _ hx _ _ ↦ hi _ h _ hx _, ?_⟩
  intro U hU hwU
  obtain ⟨ε, hε, ht⟩ := hu _ hU hwU
  exact ⟨_, hε, fun _ hβ h _ _ ↦ ht _ hβ h _⟩

/-- Uniformity of sequential compactness with convergent basic sets. -/
theorem uniform_selection (i : ℕ) : Uniform.{u} fun V _ ρ ↦ Selection V (ρ i) := by
  have hs : Uniform.{u} fun V _ ρ ↦ Selects V (ρ i) := by
    unfold Selects Escapes
    udef [IncidenceTable.limit_term]
  exact hs.of_iff fun _ _ _ _ ↦ selects_iff

/-- A single formula recognizes the codes for admissible spaces. -/
theorem uniform_record (i : ℕ) : Uniform.{u} fun V _ ρ ↦ Record V (ρ i) := by
  have h₁ : Uniform.{u} fun V _ ρ ↦ Cores (aleph1In V) (ρ 2) (ρ 1) := by
    unfold Cores Tiny Miss
    udef
  have h₂ : Uniform.{u} fun V _ ρ ↦ Decides V (ρ 2) (ρ 1) := by
    unfold Decides Tiny Miss
    udef
  have h₃ : Uniform.{u} fun V _ ρ ↦ Converges (aleph1In V) (ρ 4) (ρ 3) (ρ 1) (ρ 0) := by
    unfold Converges
    udef
  unfold Record Good Refines bases filters choices sequences sections
  udef [h₁, h₂, h₃, uniform_selection 2]

end BasicSpace

end TopologyByExample.Forcing.ENS
