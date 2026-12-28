/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UrysohnsLemma

/-!
# Splitting the parameter interval between two open regions

Take the closed supports of the two weights inside the respective
open sets. This leaves a positive margin for the interpolation of
nearby embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Continuous weights and closed supports subordinate to a cover by
two open sets. -/
theorem two_region_weights {U V : Set I} (hu : IsOpen U) (hv : IsOpen V)
    (h : ∀ s, s ∈ U ∪ V) :
    ∃ (S T : Set I) (α : I → I), IsClosed S ∧ IsClosed T ∧ S ⊆ U ∧ T ⊆ V ∧
      Continuous α ∧ (∀ s ∉ S, α s = 0) ∧ ∀ s ∉ T, α s = 1 := by
  obtain ⟨A, ha, hsa, hau⟩ := normal_exists_closure_subset hv.isClosed_compl hu
    (fun s hs ↦ (h s).resolve_right hs)
  obtain ⟨B, hb, hsb, hba⟩ := normal_exists_closure_subset hv.isClosed_compl ha hsa
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed ha.isClosed_compl
    isClosed_closure (disjoint_left.mpr fun _ hx hx' ↦ hx (hba hx'))
  refine ⟨closure A, Bᶜ, fun s ↦ ⟨β s, hr s⟩, isClosed_closure, hb.isClosed_compl, hau,
    ?_, β.continuous.subtype_mk _, fun _ hx ↦ Subtype.ext (h₀ fun h ↦ hx (subset_closure h)),
    fun _ hx ↦ Subtype.ext (h₁ (subset_closure (not_not.mp hx)))⟩
  exact fun _ hx ↦ not_not.mp fun h ↦ hx (hsb h)

end TopologyByExample.FixedPointIndex
