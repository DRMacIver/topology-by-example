/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Pool
public import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Sizes at proper cuts and at the full length

The guide bound implies the entire graph of a condition is countable.
Much of the calculation is independent of the iteration order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

open CapturePatterns
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- The graph of a condition is countable, since a coordinate determines its entry. -/
theorem Valid.graph_countable (hp : C.Valid i p) : IsCountableIn V p := by
  have he := entries_mem (V := V) wide
  refine SouslinPair.countable_of_relation hp.mem (dom_mem hp.mem) hp.countable
    (R := fun z j ↦ ∃ a ∈ entries V wide, z = ZFSet.pair j a) (by zfdef) ?_ ?_
  · intro z hz
    obtain ⟨j, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
    exact ⟨_, mem_dom.mpr ⟨a, hz⟩, a, ha, rfl⟩
  rintro _ hz _ hz' j _ ⟨a, -, rfl⟩ ⟨b, -, rfl⟩
  rw [hp.fn.2 j a b hz hz']

/-- Under CH the size of a cut is bounded by any uncountable finite-index aleph
bounding the size of the index ordinal. -/
theorem size_pool (C : Plan V wide) (n : ℕ) (hCH : CHIn V) (hi : i ∈ V)
    (hs : HasInjectionIn V i (alephNatIn V (n + 1))) :
    HasInjectionIn V (C.pool i) (alephNatIn V (n + 1)) := by
  have he := entries_mem (V := V) wide
  have h₁ : aleph1In V ⊆ alephNatIn V (n + 1) := by
    cases n with
    | zero => exact fun _ h ↦ h
    | succ n =>
      exact (isOrdinal_alephNatIn (M := V) (n + 1 + 1)).isTransitive _
        (alephNatIn_mem_of_lt (by omega : 1 < n + 1 + 1))
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have h₂ := hasInjectionIn_trans he aleph1In_mem hκ (size_entries wide)
    (hasInjectionIn_of_subset aleph1In_mem h₁)
  have h₃ := size_product (n + 1) hi he hs h₂
  have h₄ := prod_mem hi he
  refine hasInjectionIn_trans (C.pool_mem hi) (ctbl_mem h₄) hκ
    (hasInjectionIn_of_subset (C.pool_mem hi) ?_) (size_countable_subsets n hCH h₄ h₃)
  intro p hp
  have hv := mem_pool.mp hp
  refine (mem_ctbl h₄).mpr ⟨hv.mem, ?_, hv.graph_countable⟩
  intro z hz
  obtain ⟨j, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hv.sub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hv.bound (mem_dom.mpr ⟨a, hz⟩), ha⟩

/-- A proper initial segment of length below `ω₂` has size at most `ℵ₁`. -/
theorem size_stage (C : Plan V wide) (hCH : CHIn V) (hi : i ∈ aleph2In V) :
    HasInjectionIn V (C.pool i) (aleph1In V) :=
  C.size_pool 0 hCH (trans aleph2In_mem hi) (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)

/-- The full iteration up to `ω₂` has size at most `ℵ₂`. -/
theorem size_full (C : Plan V wide) (hCH : CHIn V) :
    HasInjectionIn V (C.pool (aleph2In V)) (aleph2In V) :=
  C.size_pool 1 hCH aleph2In_mem (hasInjectionIn_of_subset aleph2In_mem fun _ h ↦ h)

end Plan

end TopologyByExample.Forcing.CaptureIteration
