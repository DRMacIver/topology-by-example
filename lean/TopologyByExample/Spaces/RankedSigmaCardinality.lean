/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaLocal
public import TopologyByExample.Spaces.RankedPProfiles

/-!
# Cardinality and local invariants for the four support rules

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

open Sapirovskii

variable {A : Type} [Nonempty A] {q : Rule}

theorem size_small (h : #A ≤ 2 ^ 𝔠) : #(Model A q) = 2 ^ 𝔠 := by
  rw [model_size]
  apply le_antisymm _ (two_power_le A)
  have h2 : (2 : Cardinal.{0}) ≤ 2 ^ 𝔠 :=
    self_le_power _ (one_le_aleph0.trans aleph0_le_continuum)
  apply (power_le_power_right (max_le h2 h)).trans
  rw [← power_mul, mul_eq_self aleph0_le_continuum]

theorem size_large (h : 2 ^ 𝔠 < #A) : ¬ #(Model A q) ≤ 2 ^ 𝔠 :=
  (h.trans_le ((tag_le _).trans_eq (model_size A q).symm)).not_ge

theorem density_large : ¬Cardinals.density (Model A q) ≤ 𝔠 :=
  ((continuum_lt A).trans_eq (density A q).symm).not_ge

theorem weight_large : ¬WeightAtMostContinuum (Model A q) := by
  intro h
  exact ((continuum_lt A).trans_eq (weight A q).symm).not_ge
    ((Cardinals.weight_le_iff aleph0_le_continuum).mpr h.out)

theorem pi_large : ¬CountablePiCharacter (Model A q) := by
  intro h
  have := inhabited A q
  obtain ⟨_, hb, hc⟩ := h.out (Classical.arbitrary _)
  exact (continuum_lt A).not_ge ((pi_lower hb).trans (countable_le hc))

theorem no_isolated : ¬HasIsolatedPoint (Model A q) := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have hb : IsLocalPiBase x {{x}} := by
    refine ⟨?_, fun U _ hu ↦ ⟨{x}, rfl, singleton_subset_iff.mpr hu⟩⟩
    rintro _ (rfl : _ = _)
    exact ⟨hx, singleton_nonempty _⟩
  exact (continuum_lt A).not_ge ((pi_lower hb).trans (countable_le (countable_singleton _)))

theorem profile_eq (A : Type) [Nonempty A] (q : Rule) :
    #(Model A q) = size A ∧ Cardinals.density (Model A q) = size A ∧
      Cardinals.weight (Model A q) = size A ∧
      ∀ x : Model A q, Cardinals.localPiCharacter _ x = size A :=
  ⟨model_size A q, density A q, weight A q, local_pi_eq⟩

end TopologyByExample.RankedSigma
