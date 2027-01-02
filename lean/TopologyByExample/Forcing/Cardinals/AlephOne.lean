/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Successor
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The first uncountable cardinals of a model

The cardinals `ω₁` and `ω₂` computed in a transitive model, a characterization of `ω₁`, and the
continuum hypothesis in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The successor lemma for ω₂ was moved here by Codex (OpenAI's AI model) working under
the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- `ω₁^M`: the first uncountable cardinal inside `M`. -/
def aleph1In (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u} :=
  cardSuccIn M ZFSet.omega

/-- `ω₂^M`: the cardinal successor of `ω₁^M` inside `M`. -/
def aleph2In (M : Set ZFSet.{u}) [TransitiveZF M] : ZFSet.{u} :=
  cardSuccIn M (aleph1In M)

theorem aleph1In_mem : aleph1In M ∈ M := cardSuccIn_mem TransitiveModel.omega_mem

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const aleph1In_mem)

theorem isOrdinal_aleph1In : ZFSet.IsOrdinal (aleph1In M) :=
  isOrdinal_cardSuccIn TransitiveModel.omega_mem

theorem isCardinalIn_aleph1In : IsCardinalIn M (aleph1In M) :=
  isCardinalIn_cardSuccIn TransitiveModel.omega_mem

theorem not_isCountableIn_aleph1In : ¬ IsCountableIn M (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn TransitiveModel.omega_mem

theorem isCountableIn_of_mem_aleph1In {α : ZFSet.{u}} (hα : α ∈ aleph1In M) :
    IsCountableIn M α :=
  hasInjectionIn_of_mem_cardSuccIn TransitiveModel.omega_mem hα

theorem omega_mem_aleph1In : ZFSet.omega.{u} ∈ aleph1In M :=
  mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega

theorem omega_subset_aleph1In : ZFSet.omega.{u} ⊆ aleph1In M :=
  (isOrdinal_aleph1In (M := M)).isTransitive _ omega_mem_aleph1In

theorem isLimitOrdinal_aleph1In : IsLimitOrdinal (aleph1In M) :=
  isLimitOrdinal_of_isCardinalIn aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In

/-- The set `ω₁^M` is closed under ordinal successors. -/
theorem succ_mem_aleph1 {α : ZFSet.{u}} (hα : α ∈ aleph1In M) : insert α α ∈ aleph1In M :=
  isLimitOrdinal_aleph1In.2.2 α hα

/-- Uniqueness characterization of `ω₁^M`: the unique uncountable ordinal in `M` whose every
element is countable in `M`. -/
theorem eq_aleph1In_of_char {κ : ZFSet.{u}} (_hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hunc : ¬ IsCountableIn M κ) (hmem : ∀ α ∈ κ, IsCountableIn M α) :
    κ = aleph1In M := by
  rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd (isOrdinal_aleph1In (M := M)) with hlt | heq | hgt
  · exact (hunc (isCountableIn_of_mem_aleph1In hlt)).elim
  · exact heq
  · exact (not_isCountableIn_aleph1In (hmem _ hgt)).elim

theorem mem_aleph1_trans {α β : ZFSet.{u}} (hα : α ∈ β) (hβ : β ∈ aleph1In M) : α ∈ aleph1In M :=
  isOrdinal_aleph1In.isTransitive.mem_trans hα hβ

/-- Membership is transitive on the countable ordinals. -/
theorem mem_aleph1In_trans {α β γ : ZFSet.{u}} (hγ : γ ∈ aleph1In M) (h1 : α ∈ β) (h2 : β ∈ γ) :
    α ∈ γ := (isOrdinal_aleph1In.mem hγ).isTransitive _ h2 h1

theorem zero_mem_aleph1 : (∅ : ZFSet.{u}) ∈ aleph1In M :=
  omega_subset_aleph1In ZFSet.omega_zero

theorem lt_trichotomy_aleph1 {α β : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    α ∈ β ∨ α = β ∨ β ∈ α :=
  (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)

/-- The first uncountable cardinal grows with the model. -/
theorem aleph1In_subset_of_subset {N N' : Set ZFSet.{u}} [TransitiveZF N] [TransitiveZF N']
    (h' : N ⊆ N') : aleph1In N ⊆ aleph1In N' := by
  intro α hα
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨e, he, hinj⟩ := isCountableIn_of_mem_aleph1In hα
  have hc : IsCountableIn N' α := ⟨e, h' he, hinj⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (isOrdinal_aleph1In (M := N')) with h | h | h
  · exact h
  · exact (not_isCountableIn_aleph1In (h ▸ hc)).elim
  · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
      (h' (TransitiveModel.trans aleph1In_mem hα)) ((ho.mem hα).isTransitive _ h) hc)).elim

theorem aleph2In_mem : aleph2In M ∈ M := cardSuccIn_mem aleph1In_mem

theorem isOrdinal_aleph2In : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_cardSuccIn aleph1In_mem

theorem isCardinalIn_aleph2In : IsCardinalIn M (aleph2In M) := isCardinalIn_cardSuccIn aleph1In_mem

theorem not_hasInjectionIn_aleph2In_aleph1In : ¬ HasInjectionIn M (aleph2In M) (aleph1In M) :=
  not_hasInjectionIn_cardSuccIn aleph1In_mem

theorem aleph1In_mem_aleph2In : aleph1In M ∈ aleph2In M :=
  mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In

theorem isLimitOrdinal_aleph2In : IsLimitOrdinal (aleph2In M) :=
  isLimitOrdinal_of_isCardinalIn aleph2In_mem isCardinalIn_aleph2In
    (fun _ hx => (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In
      (omega_subset_aleph1In hx))

/-- The successor of a stage below the ground ω₂ is still below it. -/
theorem succ_mem_aleph2In {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    insert α α ∈ aleph2In M :=
  isLimitOrdinal_aleph2In.2.2 α hα2

/-- The Continuum Hypothesis inside `M`: `𝒫^M(ω)` injects into `ω₁^M` inside `M`
(equivalently, `ω₁^M` surjects onto `𝒫^M(ω)` inside `M`). -/
def CHIn (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph1In M)

theorem chIn_iff_hasSurjectionIn :
    CHIn M ↔ HasSurjectionIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hPM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hEmptyP : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
  have hw : WellOrderableIn M (aleph1In M) :=
    ⟨_, aleph1In_mem, isOrdinal_aleph1In, hasSurjectionIn_refl aleph1In_mem⟩
  exact ⟨hasSurjectionIn_of_hasInjectionIn hPM aleph1In_mem hEmptyP,
    hw.injection_of_surjection hPM aleph1In_mem⟩

end TopologyByExample.Forcing
