/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Catalog

/-!
# Any name for a subset of a small domain uses only a bounded prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Countable sets inject into the first uncountable ordinal. -/
theorem small_countable (hX : X ∈ V) (hc : IsCountableIn V X) :
    HasInjectionIn V X (aleph1In V) :=
  hasInjectionIn_trans hX omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A small family of conditions at full length is bounded in a proper prefix. -/
theorem pool_bound (C : Plan V) (hκ : C.κ = aleph2In V)
    (hX : X ∈ V) (hsub : X ⊆ C.pool C.κ) (hcnt : HasInjectionIn V X (aleph1In V)) :
    ∃ i ∈ C.κ, ∀ j ∈ C.κ, i ⊆ j → X ⊆ C.pool j := by
  have hc : HasInjectionIn V (support X) (aleph1In V) :=
    hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hX hcnt
      fun _ h ↦ small_countable (dom_mem (trans hX h)) (mem_pool.mp (hsub h)).countable
  have hs : support X ⊆ C.κ := by
    intro k hk
    obtain ⟨p, hp, hk⟩ := mem_support.mp hk
    exact (mem_pool.mp (hsub hp)).bound hk
  obtain ⟨i, hi, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (support_mem hX)
    (hκ ▸ hs) hc
  refine ⟨i, hκ.symm ▸ hi, fun j _ hij p hp ↦ mem_pool.mpr ?_⟩
  have hv := mem_pool.mp (hsub hp)
  exact { hv with bound := fun _ h ↦ hij (hb (mem_support.mpr ⟨p, hp, h⟩)) }

/-- One bound suffices for all the countable sets listed in a code. -/
theorem catalog_bound (C : Plan V) (hκ : C.κ = aleph2In V)
    (hT : T ∈ V) (hcnt : HasInjectionIn V T (aleph1In V)) (ha : a ∈ C.catalog T) :
    ∃ i ∈ C.κ, ∀ j ∈ C.κ, i ⊆ j → ∀ t ∈ T, apply a t ⊆ C.pool j := by
  have hp := C.pool_mem C.sys.coords
  obtain ⟨ha, hf⟩ := (mem_funsIn hT (ctbl_mem hp)).mp ha
  have he {A} (hA : A ∈ ran a) := (mem_ctbl hp).mp
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hA).choose_spec)).2
  have hc := hasInjectionIn_trans (ran_mem ha) hT aleph1In_mem
    (hasInjectionIn_ran_of_func hT ha hf) hcnt
  have h := hasInjectionIn_sUnion_of_aleph1 (ran_mem ha) hc
    (fun _ h ↦ small_countable (he h).1 (he h).2.2)
  have hs : ZFSet.sUnion (ran a) ⊆ C.pool C.κ := by
    intro p hp
    obtain ⟨A, hA, hp⟩ := ZFSet.mem_sUnion.mp hp
    exact (he hA).2.1 hp
  obtain ⟨i, hi, hb⟩ := C.pool_bound hκ (sUnion_mem (ran_mem ha)) hs h
  refine ⟨i, hi, fun j hj hij t ht p hp ↦ hb j hj hij (ZFSet.mem_sUnion.mpr ?_)⟩
  exact ⟨_, mem_ran.mpr ⟨t, pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ ht)⟩, hp⟩

/-- Decoding in the full filter and in a sufficiently large prefix gives the same set. -/
theorem decoded_project (C : Plan V) {G : Set ZFSet.{u}}
    (h : ∀ t ∈ T, apply a t ⊆ C.pool j) :
    decoded T a (C.project j G) = decoded T a G := by
  ext t
  rw [mem_decoded, mem_decoded]
  exact and_congr_right fun ht ↦ ⟨fun ⟨p, hp, ha⟩ ↦ ⟨p, hp.2, ha⟩,
    fun ⟨p, hp, ha⟩ ↦ ⟨p, ⟨h _ ht ha, hp⟩, ha⟩⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
