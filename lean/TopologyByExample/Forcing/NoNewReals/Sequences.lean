/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Criterion
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Reals and sequences when no countable sets are added

A sequence of elements of a ground-model set is itself a countable set
of ground-model elements. The same applies to subsets of the natural
numbers.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- No new subsets of the natural numbers. -/
theorem NoNew.reals (h : NoNew P) (hG : IsGeneric P G) :
    powersetIn (M.extend P hG).carrier ZFSet.omega = powersetIn M.carrier ZFSet.omega := by
  ext x
  rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
  refine ⟨fun ⟨hx, hs⟩ ↦ ⟨h G hG _ omega_mem x hx hs ?_, hs⟩,
    fun ⟨hx, hs⟩ ↦ ⟨subset_genericExtension P hG.one_mem hx, hs⟩⟩
  exact isCountableIn_of_subset hx omega_mem hs isCountableIn_omega

/-- No new sequences from a set in the ground model. -/
theorem NoNew.sequence_mem (h : NoNew P) (hG : IsGeneric P G) {Z f : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hf : f ∈ (M.extend P hG).carrier) (hff : ZFSet.IsFunc ZFSet.omega Z f) :
    f ∈ M.carrier := by
  refine h G hG _ (prod_mem omega_mem hZ) f hf hff.1
    (isCountableIn_of_subset hf (prod_mem omega_mem (ran_mem hf)) ?_
      (isCountableIn_prod omega_mem (ran_mem hf) isCountableIn_omega
        (isCountableIn_ran_of_isFunc_omega hf hff)))
  intro z hz
  obtain ⟨k, hk, y, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hz⟩⟩

end TopologyByExample.Forcing.NoNewReals
