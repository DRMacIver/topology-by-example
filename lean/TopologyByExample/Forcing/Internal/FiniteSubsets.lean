/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Finite subsets in larger models

The finite subsets of a set of a transitive model are the same in every larger transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The set of finite subsets of `S ∈ M` is the same in `M` and in a larger model. -/
theorem nsvFinSubsetsIn_eq_of_subset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) {S : ZFSet.{u}} (hS : S ∈ M) : nsvFinSubsetsIn N S = nsvFinSubsetsIn M S := by
  ext q
  rw [mem_nsvFinSubsetsIn (hMN hS), mem_nsvFinSubsetsIn hS]
  refine ⟨fun ⟨_, hq, hf⟩ ↦ ?_, fun ⟨h, hq, n, f, hf, h'⟩ ↦ ⟨hMN h, hq, n, f, hMN hf, h'⟩⟩
  obtain ⟨a, ha, haf, he⟩ := CohenSymmetry.realise_finite (CohenSymmetry.finite_out hf)
    fun _ hx ↦ TransitiveModel.trans hS (hq hx)
  obtain rfl : a = q := ZFSet.ext he
  exact ⟨ha, hq, haf⟩

end TopologyByExample.Forcing
