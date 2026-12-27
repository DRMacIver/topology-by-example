/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The bounding number under the continuum hypothesis

In a transitive model of the continuum hypothesis `𝔟 = ℵ₁`, since the set of all functions from `ω`
to `ω` is unbounded.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `CH` implies `𝔟 = ℵ₁` (because `ω^ω` itself has size `ℵ₁` and is unbounded). -/
theorem chIn_implies_boundingNumberEqAleph1In (hCH : CHIn M) : BoundingNumberEqAleph1In M := by
  have hw := omega_mem (M := M)
  refine ⟨omegaFunsIn M, omegaFunsIn_mem, hasInjectionIn_funsIn_omega_omega_of_ch hCH, subset_rfl,
    fun g hg ↦ ?_⟩
  obtain ⟨hgM, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hw hw
    (P := fun n m ↦ m = insert (apply g n) (apply g n)) (by zfdef)
    fun n hn ↦ ⟨_, ZFSet.omega_succ (apply_mem_codomain hgf hn), rfl⟩
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun ⟨N, hN, h⟩ ↦ ZFSet.mem_irrefl (apply g N) ?_⟩
  exact h N hN subset_rfl (hfs N hN ▸ ZFSet.mem_insert _ _)

end TopologyByExample.Forcing
