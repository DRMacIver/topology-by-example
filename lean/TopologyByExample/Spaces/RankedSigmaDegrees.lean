/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaPowers
public import TopologyByExample.Spaces.RankedSigmaExtent
public import TopologyByExample.Spaces.RankedPUltra
public import TopologyByExample.Theorems.SparseTwin058

/-!
# The exact Lindelöf degree and finite powers under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

open OpenProblems

theorem degree (A : Type) [Nonempty A] : topLindelofDegree (Space A) = 𝔠 := by
  refine le_antisymm (coverBound_iff.mp (support_bound A)) ?_
  obtain ⟨D, hc, hd, h⟩ := large_discrete A .pieces
  exact h.trans ((coverBound_iff.mpr le_rfl).discrete hc hd)

theorem power_degree (A J : Type) [Nonempty A] [Nonempty J] [Countable J] :
    topLindelofDegree (J → Space A) = 𝔠 := by
  refine le_antisymm (coverBound_iff.mp (ordinary_bound A J)) ?_
  rw [← degree A]
  exact power_lb

/-- The bound on covers by Gδ sets applies to every countable power. -/
theorem powers (A : Type) [Nonempty A] :
    (∀ (J : Type) [Countable J] {ι : Type} (U : ι → Set (J → Space A)),
      (∀ i, IsGδ (U i)) → (∀ x, ∃ i, x ∈ U i) →
      ∃ C : Set ι, #C ≤ 𝔠 ∧ ∀ x, ∃ i ∈ C, x ∈ U i) ∧
    (∀ (J : Type) [Nonempty J] [Countable J], topLindelofDegree (J → Space A) = 𝔠) ∧
      ∀ (J : Type) [Nonempty J], ¬VanDouwenDSpace (J → Space A) :=
  ⟨fun J _ ↦ delta_bound A J, fun J _ _ ↦ power_degree A J, fun J _ ↦ powers_not_d A J⟩

/-- Ultraparacompact P-spaces of degree ℵ₁ under the continuum hypothesis. -/
theorem finite_under_ch (hc : (𝔠 : Cardinal.{0}) = ℵ₁) (A J : Type)
    [Nonempty A] [Nonempty J] [Finite J] :
    T35Space (J → Space A) ∧ PSpace (J → Space A) ∧
    UltraparacompactSpace (J → Space A) ∧
    topLindelofDegree (J → Space A) = ℵ₁ ∧ ¬VanDouwenDSpace (J → Space A) := by
  have : T35Space (Space A) := tychonoff
  have e := (power_degree A J).trans hc
  exact ⟨inferInstance, inferInstance, ultra_of_degree e.le, e, powers_not_d A J⟩

end TopologyByExample.RankedSigma
