/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.UniverseProperties.CompactNeighbourhoods
import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable

/-!
# Local restrictions on simultaneous witnesses to K and the failure of N

Pass to the separation quotient and then to a noncompact closed subspace. If in addition L
holds, no point of this subspace has a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open Set TopologicalSpace Topology UniverseProperty

/-- With `K`, a counterexample to `N` can be taken Hausdorff and without compact hereditarily
separable neighbourhoods, hence without compact neighbourhoods if `L` holds. -/
theorem exists_of_K_and_not_N (hk : K) (hn : ¬N) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ PerfectlyNormalSpace Y ∧
      CountablyCompactSpace Y ∧ ¬CompactSpace Y ∧
      (∀ y : Y, ∀ A ∈ 𝓝 y, IsCompact A → ¬HereditarilySeparableSpace A) ∧
      (L → ∀ y : Y, ∀ A ∈ 𝓝 y, ¬IsCompact A) := by
  unfold N at hn
  push Not at hn
  obtain ⟨X, _, _, _, hx⟩ := hn
  have : CountablyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyCompactSpace_iff.mpr inferInstance
  have : T6Space (SeparationQuotient X) := {}
  obtain ⟨F, hf, hc, h⟩ := CompactNeighbourhoods.exists_closed hk
    (fun h ↦ hx (KolmogorovQuotient.compactSpace_iff.mp h))
  refine ⟨F, inferInstance, inferInstance, inferInstance,
    isCountablyCompact_iff_countablyCompactSpace.mp hf.isCountablyCompact,
    fun h ↦ hc (isCompact_iff_compactSpace.mpr h), h, ?_⟩
  intro hl y A hn ha
  exact h y A hn ha (hereditarilySeparableSpace_coe_of_isCompact ha fun C hC ↦
    hl C (isCompact_iff_compactSpace.mp hC) inferInstance inferInstance)

end TopologyByExample.UniverseRules
