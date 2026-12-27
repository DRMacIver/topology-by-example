/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinFiniteRows
public import TopologyByExample.Spaces.LeptinImpulses

/-!
# Finite coordinate approximations to arbitrary characters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J : Type}

/-- Truncation to finite sets of cells gives compact-open convergence. -/
theorem approximation_tendsto (χ : Dual I J) (θ : Finset (J × I) → Dual I J)
    (h : ∀ F x, θ F x = χ (mask F x)) : Tendsto θ atTop (𝓝 χ) := by
  classical
  obtain ⟨R, hr⟩ := finite_rows χ
  apply (ContinuousMonoidHom.isInducing_toContinuousMap _ _).tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U _ hu
  let T := ⋃ j ∈ R, (Prod.mk j) '' (⋃ x ∈ K, (x j).val)
  have ht : T.Finite := R.finite_toSet.biUnion fun j _ ↦ (compact_columns hk j).image _
  filter_upwards [eventually_ge_atTop ht.toFinset] with F hF x hx
  change θ F x ∈ U
  rw [h]
  suffices he : χ (mask F x) = χ x from he ▸ hu hx
  apply hr
  intro j hj
  apply Row.ext
  apply inter_eq_self_of_subset_left
  intro i hi
  exact hF (ht.mem_toFinset.mpr (mem_iUnion₂.mpr
    ⟨j, hj, i, mem_iUnion₂.mpr ⟨x, hx, hi⟩, rfl⟩))

/-- Every bidual element is determined by the coordinate signs. -/
theorem bidual_ext {Φ Ψ : Bidual I J} (he : ∀ j i, Φ (sign j i) = Ψ (sign j i)) :
    Φ = Ψ := by
  apply ContinuousMonoidHom.ext
  intro χ
  choose θ heq hθ using fun F : Finset (J × I) ↦ finite_approximation he χ F.finite_toSet
  have ht := approximation_tendsto χ θ hθ
  exact tendsto_nhds_unique_of_forall ((Φ.continuous.tendsto χ).comp ht)
    ((Ψ.continuous.tendsto χ).comp ht) heq

end TopologyByExample.Leptin
