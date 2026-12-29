/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Miss

/-!
# The generic ladder system has no simultaneous separator

The test produces one condition and a single height at which the
candidate function is too small infinitely often. Every binary cut
still has its own separating function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}} {B d b π F g : ZFSet.{u}}
variable {G : Set ZFSet.{u}} {h : Run M D B}

theorem Decoded.no_separator (hD : Decoded M.carrier d b π F D)
    (hg : Guide M.carrier d b π) (hG : IsGeneric h.order G)
    (hm : g ∈ (M.extend _ hG).carrier)
    (hf : ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega g) : ¬ D.SeparatesAll g := by
  have hw := aleph1In_mem (M := M.carrier)
  have hu := smallIn_of_isCountableIn (omega_mem (M := M.carrier)) isCountableIn_omega
  obtain ⟨a, L, hr, p, hp, hd⟩ := h.values hG hw (hasInjectionIn_refl hw) omega_mem hu hm hf
  have ht := ((mem_powersetIn (prod_mem requestsIn_mem h.order.P_mem)).mp
    (h.ask_test hr.mem)).1
  obtain ⟨q, hq, e, he, hm⟩ := hG.meets_of_refinements (h.valid.misses_def hr.mem)
    fun r hr' ↦ by
      obtain ⟨s, hs, hps, hrs⟩ := h.combine hG hp hr'
      obtain ⟨θ, K, -, hk, hδ, t, ht, hst, hg'⟩ := hD.good_extension hg h (hG.subset hs)
        [h.ask L] (by simp [ht])
      exact ⟨t, ht, h.le.mpr ⟨ht, hG.subset hr', fun _ hx ↦ hst (hrs hx)⟩,
        hg'.misses ht hδ hr.mem (hk _ (by simp)) ((hd.mono hps).mono hst)⟩
  intro hsep
  obtain ⟨n, hn, hl⟩ := hsep _ he
  obtain ⟨i, hi, hni, ha⟩ := hm _ hn
  have hx := isOrdinal_aleph1In.subset_of_mem (h.valid.sub he) (h.valid.tip_lt he hi)
  have hval := hr.value hG hf hq hx (h.valid.cut_nat he hi) ha
  have hl' := hl _ hi hni
  rw [hval] at hl'
  exact ZFSet.mem_irrefl _ hl'

theorem Decoded.witness (hD : Decoded M.carrier d b π F D)
    (hg : Guide M.carrier d b π) (hG : IsGeneric h.order G) :
    WitnessIn (M.extend _ hG).carrier := by
  refine ⟨D, h.last_valid hG, ?_⟩
  rw [h.aleph1 hG]
  exact ⟨fun _ ha _ ↦ h.valid.separate h.book h.ch hG ha,
    fun ⟨_, hm, hf, hs⟩ ↦ hD.no_separator hg hG hm hf hs⟩

end TopologyByExample.Forcing.VariableLadders
