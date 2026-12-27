/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPPi
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Common cardinal and local properties

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open Sapirovskii

variable {A : Type} [Nonempty A] {q : Mode}

theorem small_card (h : #A ≤ 2 ^ 𝔠) : #(Space A q) = 2 ^ 𝔠 := by
  rw [space_card]
  apply le_antisymm _ (two_power_le A)
  have h2 : (2 : Cardinal.{0}) ≤ 2 ^ 𝔠 :=
    self_le_power _ (one_le_aleph0.trans aleph0_le_continuum)
  apply (power_le_power_right (max_le h2 h)).trans
  rw [← power_mul, mul_eq_self aleph0_le_continuum]

theorem large_card (h : 2 ^ 𝔠 < #A) : ¬ #(Space A q) ≤ 2 ^ 𝔠 :=
  (h.trans_le ((tag_le _).trans_eq (space_card A q).symm)).not_ge

theorem unit_small : #Unit ≤ 2 ^ 𝔠 := by
  rw [mk_unit]
  exact (one_le_aleph0.trans aleph0_le_continuum).trans (Cardinal.cantor _).le

theorem large_density : ¬Cardinals.density (Space A q) ≤ 𝔠 :=
  ((continuum_lt A).trans_eq (density_eq A q).symm).not_ge

theorem large_weight : ¬WeightAtMostContinuum (Space A q) := by
  intro h
  exact ((continuum_lt A).trans_eq (weight_eq A q).symm).not_ge
    ((Cardinals.weight_le_iff aleph0_le_continuum).mpr h.out)

theorem large_pi : ¬CountablePiCharacter (Space A q) := by
  intro h
  obtain ⟨_, hb, hc⟩ := h.out (Classical.arbitrary _)
  exact (continuum_lt A).not_ge ((pi_lb hb).trans (countable_le hc))

theorem crowded : ¬HasIsolatedPoint (Space A q) := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  have hb : IsLocalPiBase x {{x}} := by
    refine ⟨?_, fun U _ hu ↦ ⟨{x}, rfl, singleton_subset_iff.mpr hu⟩⟩
    rintro _ (rfl : _ = _)
    exact ⟨hx, singleton_nonempty _⟩
  exact (continuum_lt A).not_ge ((pi_lb hb).trans (countable_le (countable_singleton _)))

end TopologyByExample.RankedP
